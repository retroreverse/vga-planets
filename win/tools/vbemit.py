#!/usr/bin/env python3
"""vbemit.py EXE OUTDIR [names.json] : turn vbdec output into VB 3.0 source (code part of .FRM / .BAS)."""
import sys,os,re,json,collections; H=os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0,H)
import vbdec,vbx3; W=vbx3.W; TN=vbdec.TN; SUF=vbdec.SUF
PRE={1:'i',2:'l',3:'f',4:'d',5:'c',7:'s',0:'v',None:'q'}
B36='abcdefghijklmnopqrstuvwxyz0123456789'
def auto(pre,n,L):
    """unique identifier for number n with exactly L characters (L None: free)"""
    d=''
    while n or not d: d=B36[n%36]+d; n//=36
    if L is None: return pre+d
    if len(pre)+len(d)<=L: return pre+'x'*0+d.rjust(L-len(pre),'0') if L-len(pre)-len(d)>=0 else pre+d
    return (pre[:max(1,L-len(d))]+d)[:L]
class Emit:
    def __init__(s,path,names={}):
        s.fno={}; s.mdecl={}; s.ritems={}; s.dend={}; s.D=D=vbdec.run(path); s.e=D.e; s.r=D.e.r2; s.user=names; s.warn=[]
        s.types(); s.blocks(); s.infer(); s.procnames(); s.varnames()
    # ---- user defined types in the global block
    def types(s):
        r=s.r; g=s.D.gb; w=lambda p:W(r,g+p) if 0<=g+p<len(r)-1 else -1; s.T=[]; s.Tf={}
        p=w(4) if w(4)<0x7fff else 0; seen=set()
        while p and p not in seen and g+p<len(r)-8:
            seen.add(p); nm,nx,sz,ff=[w(p+2*i) for i in range(4)]; F=[]; q=ff
            while q and g+q<len(r)-8:
                a=[w(q+2*i) for i in range(4)]; arr=None
                f=dict(p=q,name=a[0],type=a[2],off=a[3],len=w(q-2) if a[2]==8 else None,arr=None); F.append(f); s.Tf[q]=(p,f)
                if a[1]&1: f['arr']=(w(q+20),w(q+22)) if w(q+12)==0x5001 else ('?',w(q+8))   # count 0 5001 -lb*size size flag count lb follows the record
                q=a[1]&~1
                if len(F)>300: break
            s.T.append(dict(p=p,name=nm,size=sz,F=F)); p=nx
    # ---- parameters and return variables from the frame offsets: args are by reference (4 bytes each, last at bp+6); the return variable is the first local
    def blocks(s):
        D=s.D; s.pv={}; s.ret={}; s.mvars=collections.defaultdict(list)
        T={x['p'] for x in s.T}
        for v in D.vl:
            if v.scope=='L' and not v.votes and not v.fixed and v.key[2]>8:   # a user defined type local is preceded by its type word
                m=D.e.procs[v.key[1]].w[10]; x=W(s.r,D.base[m]+v.key[2]-2)
                if x in T: v.udt=x
            if v.scope=='M': s.mvars[v.key[1]].append(v)
            if v.scope in 'LP':
                p=D.e.procs[v.key[1]]; n=p.w[7]>>9; o=v.off
                if o>=6 and not o&1:
                    j=n-1-(o-6)//4
                    if (o-6)%4 or j<0: s.warn.append(f'param {p.o:x} off {o:x} of {n}')
                    else: s.pv[(p.o,j)]=v; v.param=j
                elif p.w[6]&0xff==2:
                    t=p.w[6]>>8
                    if o=={1:-0x18,2:-0x1a,3:-0x1a,4:-0x1e,5:-0x1e,6:-0x26,0:-0x26,7:1}.get(t): s.ret[p.o]=v.key[2]; v.votes.clear(); v.votes[0 if t in(0,6) else t]+=1
    # ---- type inference over call arguments
    def infer(s):
        D=s.D; s.pvar=dict(s.pv)
        for m,ps in D.mprocs.items():
            for p in ps:
                for j in range(p.w[7]>>9):
                    if (p.o,j) not in s.pvar: v=vbdec.Var(('L',p.o,-j),'L'); v.id=len(D.vl); D.vl.append(v); v.off=0; v.param=j; v.unused=True; s.pvar[(p.o,j)]=v
        for it in range(6):
            ch=0
            for ref,L in D.calls.items():
                for caller,args in L:
                    for j,(t,y,v,f) in enumerate(args):
                        pv=s.pvar.get((ref&~1 if ref not in s.e.procs else ref,j))
                        if pv is None: continue
                        ty=s.vtype(v) if v is not None and f else y
                        if v is not None and (f=='a' or f=='arr'):
                            a,b=s.vtype(v,1),s.vtype(pv,1)
                            if a is None and b is not None: v.votes[b]+=1; ch+=1
                            if b is None and a is not None: pv.votes[a]+=1; ch+=1
                            if f=='arr': pv.arr=pv.arr or v.arr or 1
                            for g in('udt','obj','fixed'):
                                if getattr(v,g) and not getattr(pv,g): setattr(pv,g,getattr(v,g)); ch+=1
                                if getattr(pv,g) and not getattr(v,g) and g!='fixed': setattr(v,g,getattr(pv,g)); ch+=1
                        elif v is None and y in SUF and s.vtype(pv,1) is None: pv.votes[y]+=1; ch+=1
                        elif y=='o' and not pv.obj: pv.obj='Control' ; ch+=1
            if not ch: break
    def vtype(s,v,raw=0):
        if v is None: return None
        if v.sufs:
            q=[k for k in v.sufs if k in SUF]
            if q: return q[0]
        if v.votes: return max(v.votes.items(),key=lambda t:(t[1],t[0]))[0]
        return None if raw else None
    def bad(s):
        for v in s.D.vl:
            if len([k for k in v.votes if v.votes[k]])>1: yield v
    # ---- names
    def procnames(s):
        D=s.D; s.pn={}; offs=set(); s.nm={}
        for p in s.e.procs.values(): offs.add(p.name)
        for m in s.e.mods: offs.add(m.w[2])
        for ti,n in enumerate(s.e.tabs):
            import struct
            x=s.e.S[n]
            for t,a in getattr(s.e,'skip',[]):
                if t==ti and a+56<=len(x):
                    w=struct.unpack_from('<28H',x,a)
                    if w[7]&0xff==0xc and w[10]==w[11]: offs.add(w[2])
        for t in s.T:
            offs.add(t['name'])
            for f in t['F']: offs.add(f['name'])
        for o,x in s.user.get('X',{}).items(): s.pn[int(o,16)]=re.sub(r'\W.*','',x.split('|')[1].split()[1])
        s.offs=O=sorted(offs); nxt=dict(zip(O,O[1:]))
        s.nlen={o:nxt[o]-o-4 if o in nxt else None for o in O}
        for p in s.e.procs.values():
            if p.o in D.events:
                c,j=D.events[p.o]; en=c['m']['events'][j][0]; s.pn[p.o]=s.evname(p.o); s.nm[p.name]=s.pn[p.o]
        # word 13 links the public procedures of all .BAS modules in one list; runs of it are in alphabetical order across the modules
        nx={o:p.w[13] for o,p in s.e.procs.items()}; nx.update({o:x['w'][13] for o,x in D.ext.items()}); ow={o:p.w[10] for o,p in s.e.procs.items()}
        for seg in s.user.get('segs',[]):
            o=int(seg[0],16); end=int(seg[1],16); C=[]
            while o!=end: C+=[int(b,16) for a,b in seg[2:] if int(a,16)==o]+[o]; o=nx[o]   # (a, b): b stood in front of a while the module was loaded
            for i,o in enumerate(C):
                if o in s.pn: continue
                L=min(s.nlen.get(s.e.procs[o].name) or 12,40); hi=[(j,s.pn[q].lower()) for j,q in enumerate(C) if j>i and q in s.pn][:1]
                s.pn[o]=s.between(s.pn[C[i-1]].lower() if i else '',hi[0][1] if hi else None,L,(hi[0][0] if hi else len(C))-i-1); s.nm[s.e.procs[o].name]=s.pn[o]; s.used.add(s.pn[o].lower())
        # procedures of the forms: equal name offsets are equal names, and every module's list is in alphabetical order
        fx={}; suc=collections.defaultdict(set); pre=collections.defaultdict(set)
        for p in s.e.procs.values():
            if p.o in s.pn: fx[p.name]=s.pn[p.o]
            elif s.user.get('%x'%p.o): fx[p.name]=s.user['%x'%p.o]
        for m,ps in D.mprocs.items():
            if any(p.o in s.pn and p.o not in D.events for p in ps): continue
            q=[p.name for p in ps]
            for x,y in zip(q,q[1:]):
                if x in fx and y in fx:
                    if fx[x].lower().replace('_',' ')>fx[y].lower().replace('_',' '): s.warn.append(f'module {m:x}: {fx[x]} before {fx[y]}')
                    continue
                suc[x].add(y); pre[y].add(x)
        import functools; key=lambda x:x.lower().replace('_',' ')
        s.__dict__.setdefault('used',set()).update(x.lower() for x in fx.values())
        @functools.lru_cache(None)
        def up(x):   # (first fixed name behind x, number of free names up to it)
            if x in fx0: return [(key(fx0[x]),fx0[x],0)]
            if not suc[x]: return [('~',None,1)]
            r=[(k,f,n+1) for y in suc[x] for k,f,n in up(y)]; best={}
            for k,f,n in r: best[f]=max(best.get(f,0),n)
            return [(key(f) if f else '~',f,n) for f,n in best.items()]
        fx0=dict(fx); free=[x for x in set(suc)|set(pre) if x not in fx]; free+=[p.name for p in s.e.procs.values() if p.name not in fx and p.name not in free]
        done=set(fx); todo=set(free)
        while todo:
            for x in sorted(todo):
                if all(y in done for y in pre[x]): break
            else: raise SystemExit('names: cyclic order')
            lo=max([fx[y] for y in pre[x]],key=key,default=''); U=up(x); hi=min(U,key=lambda u:u[0])[1]; left=max([n for k,f,n in U if f==hi],default=1)-1
            fx[x]=s.between(lo,hi,min(s.nlen.get(x) or 12,40),left); done.add(x); todo.discard(x)
        for p in s.e.procs.values():
            if p.o not in s.pn: s.pn[p.o]=fx[p.name]; s.nm[p.name]=fx[p.name]
    def evname(s,o):
        c,j=s.D.events[o]; return (('MDIForm' if c['cls']=='MDIForm' else 'Form') if c['cls'] in('Form','MDIForm') else c['name'])+'_'+c['m']['events'][j][0]
    KW=set('abs and any append as asc atn base beep binary byval call case chain chdir chdrive chr circle clear close cls command commit compare const cos ctype curdir currency cvdate data date day debug declare defcur defdbl defint deflng defsng defstr defvar dim dir do double else elseif empty end endif environ eof eqv erase erl err error exit exp explicit false field fields fileattr filecopy fix for format free freefile function get getattr global go gosub goto hex hour if imp in input instr int integer is isdate isempty isnull kill lbound lcase left len let lib like line load local loc lock lof log long loop lset ltrim me mid minute mkdir mod month msgbox name new next not nothing null oct off on open option optional or output path point preserve print private pset put qbcolor random randomize read redim refresh rem reset restore resume return rgb right rmdir rnd rset rtrim run scale second seek select sendkeys set setattr sgn shared shell sin single space spc sqr static step stop str string sub system tab tan text then time timer to trim true type typeof ubound ucase unload unlock until val variant view wait weekday wend while width with write xor year show hide move zorder top height index tag'.split())
    def between(s,lo,hi,L,left):
        """an identifier of L letters that sorts after lo and before hi (VB compiles a module's procedures in alphabetical order)"""
        import itertools
        used=s.__dict__.setdefault('used',set()); A='abcdefghijklmnopqrstuvwxyz'
        sk=lambda x:x.lower().replace('_',' ')
        def ok(x): return sk(x)>sk(lo) and (hi is None or sk(x)<sk(hi)) and x.lower() not in used and x.lower() not in s.KW
        # numeric tail for readability
        k=lambda n:(n+'0'*L)[:L]
        num=lambda x,L:int(''.join('%02d'%(ALP.index(c)) for c in x),10)
        ALP='0123456789abcdefghijklmnopqrstuvwxyz'   # no underscore: VB sorts it in front of the digits
        def val(x):
            v=0
            for c in (x.lower()+'0'*L)[:L]: v=v*36+ALP.index(c.replace('_','0'))
            return v
        def st(v):
            t=''
            for _ in range(L): t=ALP[v%36]+t; v//=36
            return t
        a=val(lo)+1 if lo else val('p'+'0'*(L-1)) if hi is None or hi>'p' else val('a'+'0'*(L-1)); b=val(hi)-1 if hi else val('z'*L); 
        a=max(a,val('a'+'0'*(L-1)))
        w=(b-a)//(left+2); 
        for q in range(40):
            v=a+w*(q+1)//(1 if q==0 else 2)
            # round to a short prefix + zero filling where possible
            for z in range(L-1,-1,-1):
                r=(v//36**z)*36**z; x=st(r)
                if r>=a and r<=b and x[0].isalpha() and ok(x): used.add(x.lower()); return x
        raise SystemExit(f'no name between {lo} and {hi} len {L}')
    def varnames(s):
        D=s.D; cnt=collections.Counter()
        for v in D.vl:
            t=s.vtype(v); a=PRE[t] if not v.udt and not v.obj else 'u' if v.udt else 'o'
            if v.scope=='G' and '%x'%v.key[1] in s.user.get('consts',{}): v.name=s.user['consts']['%x'%v.key[1]]
            elif v.scope=='G': v.name=s.user.get('G%x'%v.key[1]) or f'g{a}{v.key[1]:X}'
            elif v.scope=='M' and '%x:%x'%v.key[1:] in s.user.get('K',{}): v.name=s.user['K']['%x:%x'%v.key[1:]]
            elif v.scope=='M': v.name=s.user.get('M%x:%x'%v.key[1:]) or f'm{a}{v.key[2]:X}'
            else:
                if s.ret.get(v.key[1])==v.key[2]: v.name=None; continue
                k=(v.key[1],a); cnt[k]+=1; v.name=s.user.get('L%x:%x'%(v.key[1],v.key[2]) if not hasattr(v,'param') else 'P%x:%d'%(v.key[1],v.param)) or ('p' if hasattr(v,'param') else '')+a+str(cnt[k])
        W0=dict(s.user.get('W',{})); d=W0.pop('850',0)
        if d>0:   # the global variables are identifiers of the module that declares them and of every module that uses them
            small={int(x,16) for x in s.user.get('small',[])}
            g=sorted({v.id:v for v in D.vl if v.scope=='G' and v.name and re.match(r'g.[0-9A-F]+$',v.name) and not small&set(v.ops)}.values(),key=lambda v:v.key[1]); q,r=divmod(d,len(g))
            for i,v in enumerate(g): v.name=v.name[:2]+'GameData'[:q+(i<r)]+v.name[2:]
        for m,d in W0.items(): s.widths(int(m,16),d)
    STEM={'i':'iValue','l':'lValue','s':'sText','f':'fValue','d':'dValue','q':'qBuf','u':'uRec','v':'vItem','p':'pArg','m':'mVar','o':'oCtl','c':'cVal'}
    def widths(s,m,delta):
        """word 17 of a module record is 15d + the sum of (length+4) over all identifiers of the module: give its local and module level names lengths that add up"""
        D=s.D; G=collections.OrderedDict()
        for v in D.vl:
            if not v.name or v.scope not in 'LPM': continue
            if v.scope=='M':
                if v.key[1]!=m or '%x:%x'%v.key[1:] in s.user.get('K',{}): continue
            else:
                if D.e.procs[v.key[1]].w[10]!=m or hasattr(v,'param') and v.key[1] in D.events: continue
                if v.arr and v.key[2]>0 and W(s.r,D.base[m]+v.key[2]+4)&0xff00==0xc600: G.setdefault(v.name,[]).append(None); continue   # ReDim: the column is stored
            G.setdefault(v.name,[]).append(v)
        G={n:l for n,l in G.items() if None not in l}
        for op,n in s.user.get('un%x'%m,{}).items(): G.setdefault(n,[]).append(op)
        T=[l for p in D.mprocs.get(m,[]) for l in s.text(p,pad=False)]+[x.split('|')[1] for x in s.user.get('X',{}).values() if int(x.split('|')[0],16)==m]
        T=[re.sub(r'"[^"]*"','',l) for l in T]; gl={v.name.lower() for v in D.vl if v.name and v.scope=='G'}|{x.lower() for x in s.user.get('consts',{}).values()}|{x.lower() for x in s.pn.values()}
        taken={x.lower() for l in T for x in re.findall(r'[A-Za-z]\w*',l)}|s.KW|{'a','z'}|gl|{v.name.lower() for v in D.vl if v.name and v.scope=='M' and v.key[1]==m}
        names=list(G); new={}; ALP='abcdefghijklmnopqrstuvwxyz0123456789'
        if delta>0:
            q,r=divmod(delta,max(len(names),1)); tg={n:len(n)+q+(i<r) for i,n in enumerate(names)}
            over=0
            for n in names:   # 40 letters at most
                if tg[n]>40: over+=tg[n]-40; tg[n]=40
            if over or not names: s.warn.append(f'module {m:x}: {over or delta} letters too many for {len(names)} names')
            for n in names:
                if tg[n]==len(n): continue
                k=re.search(r'[0-9A-F]*$',n)[0]; st=s.STEM.get(n[0],n[0]+'Name'); t=tg[n]-len(k); y=0
                while True:
                    x=((st if n[0]!='p' and n[0]!='m' else st+n[1:2].upper())[:t]).ljust(t,'0')+k if t>=1 else n
                    if y: x=x[:max(1,t-1)]+ALP[y-1]+x[max(2,t):]
                    if x.lower() not in taken and x[0].isalpha(): break
                    y+=1
                new[n]=x; taken.add(x.lower())
        elif delta<0:
            need=-delta; short=[a+b for b in ALP for a in ALP[:26]]; one=[a for a in 'xyabcdefghijklmnopqrstuvwz']
            for goal,pool in((2,short),(1,one)):
                for n in sorted(names,key=lambda n:-len(new.get(n,n))):
                    c=len(new.get(n,n)); t=max(goal,c-need)
                    if need<=0 or c<=goal: continue
                    x=next((z for z in ((n[0] if n[0] in 'ilsf' else 'k')+a+b for a in ALP for b in ALP) if z not in taken),None) if t==3 else (n[:t-1]+n[-1] if t>3 else next((z for z in pool if z not in taken),None))
                    if x is None or x.lower() in taken: continue
                    new[n]=x; taken.add(x.lower()); need-=c-len(x)
            if need: s.warn.append(f'module {m:x}: still {need} letters too long')
        for n,x in new.items():
            for v in G[n]:
                if isinstance(v,vbdec.Var): v.name=x
                else: s.user['M%x:%s'%(m,v)]=x
    def sub(s,t):
        D=s.D
        def f(m):
            q=m[1]; i=re.match(r'\d+',q)[0]; v=D.vl[int(i)]; nm=v.name
            if nm is None: nm=s.pn[v.key[1]]
            return nm+q[len(i):]
        t=re.sub('\x01(.*?)\x02',f,t)
        t=re.sub('\x03(.*?)\x04',lambda m:s.fn(s.Tf[int(m[1],16)][1]),t)
        t=re.sub('\x05([0-9a-f]+)(.?)\x06',lambda m:s.pn.get(int(m[1],16)&~1,s.pn.get(int(m[1],16),'?%s'%m[1]))+m[2],t); return t
    def decl(s,v,kw='Dim',param=False):
        t=s.vtype(v); a=v.name+('()' if v.arr and (param or 1) else '')
        if v.udt: y=s.un(v.udt)
        elif v.obj: y=v.obj
        elif v.fixed and not param: y=f'String * {v.fixed}'
        elif t is None and param and getattr(v,'unused',0): y='Integer'   # one word: not a Variant
        elif t is None: y='Variant' ; s.warn.append(f'untyped {v.name} {v.key}')
        else: y=TN[t]
        return f'{a} As {y}'
    # ---- declarations: every module lists the globals it declares, in order, at the head of its symbol segment
    def regions(s,m):
        """symbol segment entries -> (declaration entries, {proc: entries})"""
        import vbblk
        D=s.D; L=vbblk.walk(s,m); ps=D.mprocs.get(m,[]); fnl=[p.name for p in ps]
        def owner(t):
            if t[1] in('loc','glob','marr','mvar') and t[3] is not None: return t[3].ops.get(m,{}).get(t[0])
            if t[1]=='obj': return D.descown.get((m,t[0]+2))
            if t[1]=='proc': return D.refown.get((m,t[0]))
        own=[owner(t) for t in L]; fid={p.o for p in ps if p.w[6]&255==2}
        # module level variables are referenced by the first procedure that uses them, so ownership only counts for local entries
        loc=[(i,o) for i,(t,o) in enumerate(zip(L,own)) if t[1]=='loc']
        R={p.o:[] for p in ps}; decl=[]; cur=None; i=0
        first=s.first(L,own,ps,m)
        for i,t in enumerate(L):
            while first and i>=first[0][0]: cur=first.pop(0)[1]
            (decl if cur is None else R[cur]).append(t)
        return decl,R
    def first(s,L,own,ps,m):
        """index of the first entry of every procedure"""
        D=s.D; F=[]; idx={p.o:k for k,p in enumerate(ps)}; prev=0
        for p in ps:
            c=[i for i,(t,o) in enumerate(zip(L,own)) if o==p.o and (t[1] in('loc','obj','proc') or t[1]=='glob' or t[1] in('mvar','marr') and i>prev and any(own[k]==p.o or own[k] is None and L[k][1]=='?' for k in(i-1,)))]
            dl=getattr(s,'dend',{}).get(m,0)
            c=[i for i in c if L[i][0]>=dl]
            if not c: continue
            i=min(c)
            while i>prev and L[i-1][1]=='type': i-=1
            n=p.w[7]>>9; z=n-sum(1 for t in L[i:] if t[1]=='loc' and t[3].key[1]==p.o and hasattr(t[3],'param'))
            while z>0 and i>prev and L[i-1][1]=='?' and L[i-1][3]==0: i-=1; z-=1
            F.append((i,p.o)); prev=i
        return F
    SZ={1:2,2:4,3:4,4:8,5:8,0:16,7:0}
    def items(s,m):
        """-> (module level declarations, {proc: [statics, constants and unused locals]}) from the order of the symbol segment"""
        import vbblk
        D=s.D; ps=D.mprocs.get(m,[]); ix={p.o:i for i,p in enumerate(ps)}; form=m in D.modform or m in D.formmods; M=D.mod[m]
        L=[]; start=s.dend.get(m,6)
        nx=sum(1 for x in D.ext.values() if x['w'][10]==m)
        for t in vbblk.walk(s,m):
            if t[1] in('formhdr','flag') or not form and t[0]<start: continue
            k=t[1]; own=None
            if k=='loc': own=ix.get(t[3].key[1])
            elif k in('glob','marr','mvar') and t[3] is not None: own=ix.get(t[3].ops.get(m,{}).get(t[0]))
            elif k=='obj': own=ix.get(D.descown.get((m,t[0]+2)))
            elif k=='proc': own=ix.get(D.refown.get((m,t[0])))
            L.append((t,own))
        nd=M.w[27]-1-(M.w[24]==4)-nx if M.w[27] else 0; decl=[]; R={p.o:[] for p in ps}
        i=0
        if form:   # functions and Declares come first
            nf=sum(1 for x in D.ext.values() if x['w'][10]==m and x['w'][6]&255==2)+sum(1 for p in ps if p.w[6]&255==2); i=nf
        mu={}   # module variables that more than one procedure uses were declared at module level
        for p in ps:
            for x in set(re.findall(r'\x01(\d+)',''.join(q for _,_,l in D.res[p.o][0] for q in l if isinstance(q,str)))): mu.setdefault(D.vl[int(x)].key if D.vl[int(x)].scope=='M' else None,set()).add(p.o)
        need=max([k for k,(t,_) in enumerate(L) if t[1] in('mvar','marr') and t[3] is not None and len(mu.get(t[3].key,()))>1 and '%x:%x'%(m,t[0]) not in s.user.get('K',{})]+[-1])
        while i<len(L) and (len(decl)<nd or i<=need) and L[i][0][1] in('mvar','marr','marr?','?','type'):
            if L[i][0][1]=='?' and L[i][0][3] and i+1<len(L) and L[i+1][0][1] in('marr','marr?'): i+=1; continue
            if L[i][0][1]=='type': i+=1; continue
            decl.append(L[i][0]); i+=1
            if L[i-1][0][1]=='?' and s.user.get('U%x:%x'%(m,L[i-1][0][0]))=='Long': i+=1
            v=L[i-1][0][3]
            if L[i-1][0][1]=='mvar' and v is not None and s.vtype(v) is None and not v.fixed:   # user defined type variable
                T=W(s.r,D.base[m]+L[i-1][0][0]-2); u=[x for x in s.T if x['p']==T]
                if u:
                    v.udt=T; e=L[i-1][0][0]+u[0]['size']
                    while i<len(L) and L[i][0][0]<e: i+=1
        own=[o for _,o in L]; seq=L[i:]; cur=-1; pend=[]; ex={}; lead={}
        def close(k,nxt):
            """distribute the unreferenced words before an entry of procedure k"""
            nonlocal pend
            if nxt is not None and nxt[1] in('loc','glob','marr','marr?') and pend and pend[-1][3]:   # length word of a fixed string
                pend=pend[:-1]
            pend=[q for q in pend if q[1]!='type']
            if cur>=0 and k!=cur and ex.get(cur,99)<ps[cur].w[7]>>9: pend=pend[(ps[cur].w[7]>>9)-ex[cur]:]; ex[cur]=ps[cur].w[7]>>9   # unused last parameters
            if k is not None and k!=cur: ex[k]=0
            if k is not None:
                n=ps[k].w[7]>>9; ispar=nxt is not None and nxt[1]=='loc' and nxt[3].key[1]==ps[k].o and hasattr(nxt[3],'param')
                z=(nxt[3].param if ispar else n)-ex[k]; ex[k]=nxt[3].param+1 if ispar else n
                if z>0:
                    if z>len(pend): s.warn.append(f'{s.pn[ps[k].o]}: {z} unused parameters, {len(pend)} words')
                    pend=pend[:-z]
            sk=sum(ps[j].w[7]>>9 for j in range(cur+1,k if k is not None and k>cur else len(ps) if k is None else 0) if j not in ex)   # parameters of procedures without any other entry
            for j in range(cur+1,k if k is not None and k>cur else len(ps) if k is None else 0): ex.setdefault(j,ps[j].w[7]>>9)
            if sk:
                if sk>len(pend): s.warn.append(f'skipped procedures before {k}: {sk} parameters, {len(pend)} words')
                pend=pend[:-sk]
            if cur>=0 and k is not None and k!=cur and pend and s.leading(ps[k]): lead.setdefault(ps[k].o,[]).extend((q[0],'unused',q[3]) for q in pend); pend=[]
            if cur>=0 and k is not None and k!=cur and pend: s.amb.append((ps[cur].o,ps[k].o,[q[0] for q in pend]))
            if cur>=0: R[ps[cur].o]+=[(q[0],'unused',q[3]) for q in pend]
            elif pend: s.warn.append('unowned words %s'%pend)
            pend=[]
        for t,o in seq:
            if t[1] in('?','type'): pend.append(t if len(t)>3 else t+(0,)); continue
            if o is None: o=cur
            close(o,t); cur=max(cur,o)
            if t[1]=='mvar' and '%x:%x'%(m,t[0]) in s.user.get('K',{}): continue   # value of a Global Const
            if t[1] in('mvar','marr','marr?'): R[ps[cur].o].append((t[0],t[1],t))
            elif t[1]=='loc' and not hasattr(t[3],'param'): R[ps[cur].o].append((t[0],'loc',t[3]))
        close(None,None)
        for o,l in lead.items(): R[o]=l+R[o]
        for o,l in R.items(): s.unused(m,o,l)
        return decl,R
    def leading(s,p):
        """does the frame of p start with a variable no statement uses?"""
        L=sorted([v for v in s.D.vl if v.scope in 'LP' and v.key[1]==p.o and not hasattr(v,'param') and v.off is not None],key=lambda v:v.key[2]); rv=s.ret.get(p.o); low=-0x16; slot=-1
        L=[v for v in L if not v.fixed or 1]
        for v in L:
            f=v.off-65536 if v.off>32767 else v.off
            if f>0 and f&1:
                if rv==v.key[2]: slot=f; continue
                if slot is not None and f-slot>2: return 7
                slot=None
            elif f<0:
                z=s.lsize(v); z+=z&1
                if rv==v.key[2]: low=f; continue
                if low is not None and low-(f+z)>0: return low-(f+z)
                low=None
            if low is None and slot is None: break
        return 0
    def lsize(s,v):
        if v.udt: return [x for x in s.T if x['p']==v.udt][0]['size']
        if v.fixed: return v.fixed
        return s.SZ.get(s.vtype(v),16)
    def unused(s,m,o,l):
        """types of unused locals from the gaps they leave in the frame"""
        low=-0x16; slot=-1; run=[]; i=0; fs=0
        while i<len(l)-1:   # length word + unused offset: fixed string
            if l[i][1]==l[i+1][1]=='unused' and l[i][2] and not l[i+1][2] and l[i+1][0]==l[i][0]+2: l[i:i+2]=[(l[i+1][0],'unused',('fs',l[i][2]))]
            i+=1
        for i,(op,k,v) in enumerate(l):
            if k=='unused' and isinstance(v,tuple): fs+=v[1]+(v[1]&1); continue
            if k=='unused': run.append(i); continue
            if k!='loc' or v.off is None: continue
            f=v.off-65536 if v.off>32767 else v.off
            if f>0 and f&1:
                g=(f-slot)//2-1
                for j in run[:g]: l[j]=(l[j][0],'unused',7)
                slot=f; run=[j for j in run if l[j][2]==0] if g else run; continue
            z=s.lsize(v); z+=z&1; g=low-(f+z)-fs; low=f; fs=0
            if run:
                n=len(run); ty={0:'s',2:1,4:2,8:4,16:'v'}.get(g//n) if n and g%n==0 else None
                for j in run: l[j]=(l[j][0],'unused',ty or ('gap',g,n))
                if ty is None: s.warn.append(f'unused locals in {s.pn[o]}: gap {g} for {n}')
                run=[]
        for j in run: l[j]=(l[j][0],'unused',1)
    def gblock(s):
        """declared globals: {offset: declaration text}; offsets come from the modules' lists"""
        D=s.D; r=s.r; g=D.gb; w=lambda o:W(r,g+o); import vbblk; s.gmod={}; s.gdecl={}; s.gfix={}; T={t['p'] for t in s.T}
        G={v.key[1]:v for v in D.vl if v.scope=='G'}; end=min([o for o in range(6,D.size[0x88]-12,2) if w(o)&0xff80==0x8000 and w(o)&0xff in(0x33,0x3d,0x34,0x32,0x3c) and w(o+2)==w(o+4)==0]+[D.size[0x88]-8])
        for m in D.e.mods:
            if m.o==0x88 or m.o not in D.base or m.o in D.modform: continue
            b=D.base[m.o]; q=6; n=D.size[m.o]; fn={p.o for p in D.e.procs.values()}|set(D.ext); last=0; lst=[]
            nf=sum(1 for p in D.mprocs.get(m.o,[]) if p.w[6]&255==2)+sum(1 for x in D.ext.values() if x['w'][10]==m.o and x['w'][6]&255==2)
            q+=2*nf
            while q<n:
                x=W(r,b+q)
                if 0<x<last and x not in T and q+2<n and last<W(r,b+q+2)<end and w(W(r,b+q+2)-2)==x: q+=2; s.gfix[W(r,b+q)]=x; x=W(r,b+q)   # length word of a fixed string
                if x in T and q+2<n and w(W(r,b+q+2)-2)==x and W(r,b+q+2)>last: q+=2; x=W(r,b+q)
                if not(last<x<end) or x&1 or x in T: break
                if D.lowop.get(m.o,1<<16)<=q: break
                lst.append(x); last=x; q+=2
                if W(r,b+q)&0xff00==0x4000 and W(r,b+q+2)&0xff00==0xc000: q+=4
            s.gmod[m.o]=lst; s.dend=getattr(s,'dend',{}); s.dend[m.o]=q
        allg=sorted(x for l in s.gmod.values() for x in l); s.gend=end
        for o,nx in zip(allg,allg[1:]+[end]):
            v=G.get(o) 
            if v is None: v=vbdec.Var(('G',o),'G'); v.id=len(D.vl); D.vl.append(v); v.off=0; v.unref=True
            d=vbblk.arrdesc(r,g+o+2); u=w(o-2) if w(o-2) in T else None; v.gsize=nx-o; v.const=None
            if d: 
                v.arr=d['n']; k=d['t']&0xff; v.dims=[(lb if lb<32768 else lb-65536,c) for c,lb in d['D']][::-1]
                if u: v.udt=u
                elif k==8: v.fixed=d['el']
                elif not v.votes: v.votes[k]+=1
            elif u and nx-o>=[t for t in s.T if t['p']==u][0]['size']: v.udt=u
            elif o in s.gfix: v.fixed=s.gfix[o]
            if not d and not u and v.fixed is None:
                if nx<end and (w(nx-2) in T or nx-o==4 and w(nx-2) and (vbblk.arrdesc(r,g+nx+2) or {}).get('t',0)&255==8): nx-=2; v.gsize-=2
                val=int.from_bytes(r[g+o:g+min(nx,o+8)],'little'); sz=2 if s.vtype(v,1)==1 or nx-o==2 else 4
                v.const=val&((1<<8*sz)-1) or None
                if s.vtype(v,1) is None: v.votes[1 if sz==2 else 2 if nx-o<8 else 4]+=1
            s.gdecl[o]=v
    def dims(s,v): return '('+', '.join((f'{lb} To ' if lb else '')+str(lb+c-1) for lb,c in v.dims)+')'
    def tyname(s,v):
        t=s.vtype(v)
        if v.udt: return s.un(v.udt)
        if v.fixed: return f'String * {v.fixed}'
        return TN[t] if t is not None else 'Variant'
    def un(s,p): return s.user.get('T%x'%p) or auto('T',p,s.nlen.get([t for t in s.T if t['p']==p][0]['name']))
    def typedecl(s,t):
        L=['Type '+s.un(t['p'])]
        for f in t['F']:
            y=TN.get(f['type']) if f['type']!=8 else f"String * {f['len']}"
            a=f['arr']; L.append(f"    {s.fn(f)}{'' if not a else '(%s%d)'%('%d To '%a[1] if a[1] else '',a[0]+a[1]-1)} As {y}")
        return L+['End Type']
    def fn(s,f): return s.user.get('f%x'%f['p']) or s.user.get('N%x'%f['name']) or s.nm.get(f['name']) or auto('f',s.fno.setdefault(f['name'],len(s.fno)),min(s.nlen.get(f['name']) or 9,40))
    def moddecl(s,m):
        """declaration section of a .BAS module"""
        L=s.user.get('opt%x'%m,s.user.get('opt','DefInt A-Z')).split('|') if s.D.mod[m].w[24]==4 else []; o=s.gmod.get(m,[]); allo=sorted(s.gdecl); T=[t for t in s.T if t['p'] not in s.tdone]; 
        X=[(int(k,16),x.split('|')[1]) for k,x in s.user.get('X',{}).items() if int(x.split('|')[0],16)==m]; X.sort(key=lambda q:s.D.ext[q[0]]['w'][12]); K=s.user.get('consts',{})
        X=['Declare '+x for _,x in X]
        if m!=0x850: L+=X; X=[]
        for x in o:
            for t in list(T):
                if t['p']<x and '%x'%x not in K:
                    L+=s.typedecl(t); s.tdone.add(t['p']); T.remove(t)
                    if s.un(t['p'])=='POINTAPI': L.append(X.pop(0))
            v=s.gdecl[x]
            if '%x'%x in K: q=W(s.r,s.D.gb+x); L.append(f"Global Const {K['%x'%x]} = {s.user.get('=',{}).get(K['%x'%x],q-65536 if q>32767 else q)}"); continue
            if v.const is not None: L.append(f'Global Const {v.name} = &H{v.const:X}'+('&' if s.vtype(v)==2 else ''))
            else: L.append(f'Global {v.name}{s.dims(v) if v.arr else ""} As {s.tyname(v)}')
        L+=X
        if m in s.mdecl:
            for q in s.mdecl[m]: L.append(s.mdef(m,q,'Dim'))
        return L
    def mdef(s,m,q,kw):
        """text of a module level variable, a static variable or a constant"""
        op,k=q[0],q[1]
        if k=='unused':
            ty=q[2]; y=s.user.get('U%x:%x'%(m,op)) or isinstance(ty,tuple) and ty[0]=='fs' and f'String * {ty[1]}'
            if y: return f'Dim {s.user.get("M%x:%x"%(m,op),"u%X"%op)} As {y}'
            if ty=='s': return f'Static {s.user.get("M%x:%x"%(m,op),"u%X"%op)} As Integer'   # takes a word but no place in the frame
            ty={'v':0}.get(ty,ty) if not isinstance(ty,tuple) else 1
            return f'Dim {s.user.get("M%x:%x"%(m,op),"u%X"%op)} As {TN[ty]}'
        t=q[2] if len(q)==3 and isinstance(q[2],tuple) else q
        if k=='?': return f'{kw} {s.user.get("M%x:%x"%(m,op),"mu%X"%op)} As {s.user.get("U%x:%x"%(m,op),"Integer")}'
        d=t[4] if k in('marr','marr?') else None; v=t[3]; nm=v.name if v is not None else s.user.get('M%x:%x'%(m,op),'mu%X'%op)
        if d:
            dm='('+', '.join((f'{lb} To ' if lb else '')+str(lb+c-1) for c,lb in d['D'][::-1])+')'; ty=d['t']&255
            return f'{kw} {nm}{dm} As '+(f'String * {d["el"]}' if ty==8 else TN[ty])
        b=s.D.base[m]+op; ty=s.vtype(v); val=int.from_bytes(s.r[b:b+t[2]],'little')
        if v.udt: return f'{kw} {nm} As {s.un(v.udt)}'
        if v.fixed: return f'{kw} {nm} As String * {v.fixed}'
        if val and ty in(1,2):
            z=16 if ty==1 else 32; val-=(val>>(z-1))<<z; return f'Const {nm} = {val}'
        if val: s.warn.append(f'constant {nm} type {ty} value {val:x}')
        return f'{kw} {nm} As {TN[ty] if ty is not None else "Variant"}'
    # ---- procedures
    SIG={'KeyDown':'KeyCode As Integer, Shift As Integer','KeyUp':'KeyCode As Integer, Shift As Integer','KeyPress':'KeyAscii As Integer','MouseDown':'Button As Integer, Shift As Integer, X As Single, Y As Single','MouseMove':'Button As Integer, Shift As Integer, X As Single, Y As Single','MouseUp':'Button As Integer, Shift As Integer, X As Single, Y As Single','DragDrop':'Source As Control, X As Single, Y As Single','DragOver':'Source As Control, X As Single, Y As Single, State As Integer','Unload':'Cancel As Integer','QueryUnload':'Cancel As Integer, UnloadMode As Integer','LinkOpen':'Cancel As Integer','LinkError':'LinkErr As Integer','LinkExecute':'CmdStr As String, Cancel As Integer'}
    def sig(s,p):
        c,j=s.D.events[p.o]; en,sg=c['m']['events'][j]; sg=(s.SIG.get(en) if sg is None else sg) or s.SIG.get(en) or ''
        a=[x.strip() for x in sg.split(',') if x.strip()]
        if c.get('index') is not None: a.insert(0,'Index As Integer')
        n=p.w[7]>>9
        if len(a)!=n: s.warn.append(f'event {s.pn[p.o]} signature {a} but {n} args')
        for k in range(min(n,len(a))): s.pvar[(p.o,k)].name=a[k].split()[0]
        return ', '.join(a)
    def text(s,p,pad=True):
        D=s.D; out,tgt=D.res[p.o]; L=[]; m=p.w[10]; defint=s.D.mod[m].w[24]==4 and s.user.get('opt%x'%m,s.user.get('opt','DefInt A-Z'))[:6]=='DefInt'; deflong=s.D.mod[m].w[24]==4 and s.user.get('opt%x'%m)=='DefLng A-Z'
        fn=p.w[6]&0xff==2; rt=p.w[6]>>8; st='Static ' if 0 else ''
        a=s.sig(p) if p.o in s.D.events else ', '.join(s.decl(s.pvar[(p.o,j)],param=True) for j in range(p.w[7]>>9))
        L.append(f'{"Function" if fn else "Sub"} {s.pn[p.o]}{SUF.get(rt,"") if fn else ""} ({a})')
        def need(v):
            t=s.vtype(v); dt=1 if defint else 2 if deflong else 0
            return v.name and not hasattr(v,'param') and (v.sufs.get(0) and (t!=dt or v.udt or v.obj) or v.arr and W(s.r,D.base[m]+v.key[2]+4)&0xff00!=0xc600 or v.fixed)
        allv=sorted([v for v in s.D.vl if v.scope in 'LP' and v.key[1]==p.o and not hasattr(v,'param') and v.name],key=lambda v:-v.key[2]); late=set(); lo=1<<30
        lv={v.key[2]:v for v in allv}
        for k in sorted({o for (q,o),x in D.use.items() if q==m and x[0]==p.o}|set(lv),reverse=True):   # a symbol older than one that is used in an earlier statement must have been declared
            v=lv.get(k); u=D.use.get((m,k),(0,1<<29))
            if u[0] not in(0,p.o): continue
            u=u[-1]
            if u>lo and v is not None: late.add(v)
            if v is None and u==1<<29: continue
            lo=min(lo,u)
        dims=sorted([v for v in s.D.vl if v.scope in 'LP' and v.key[1]==p.o and (v in late or need(v))],key=lambda v:v.key[2]); seen=set(); top=1
        dims=[(v.key[2],'Dim '+s.decl(v)) for v in dims]+[(q[0],s.mdef(m,q,'Static')) for q in s.ritems.get(p.o,[]) if q[1]!='loc']; dims.sort()
        ent=sorted((o,x) for (m,o),x in s.D.use.items() if m==p.w[10] and x[0]==p.o)
        for ind,ad,line in out: 
            t=''; ops={o for o,x in ent if x[1]==ad}
            for q in line:
                if 0: pass
                if isinstance(q,tuple) and q[0]=='pfx': t+=(' ' if t and not t.endswith(' ') else '')+q[1]+' '; continue
                if isinstance(q,tuple) and q[0]=='cm': t=t.rstrip()+' '*q[1]+"' error handler"; continue
                if isinstance(q,tuple): t+=(str(q[2]) if q[2]!=0xffff else f'L_{q[1]:x}:' if not t.endswith('L_%x:'%q[1]) else '')+' '; continue
                if q==':': t=t.rstrip()+(': ' if not t.rstrip().endswith(':') else ' '); continue
                t+=q
            if ops:
                last=None
                while dims and (dims[0][0]<=max(ops) or last is not None and dims[0][0]-last<=4 and not any(last<o<dims[0][0] for o in lv)):
                    last=dims[0][0]; L.append('    '+dims.pop(0)[1]); 
                    if top==len(L)-1: top=len(L)
            L.append(' '*ind+re.sub(r'\bL_([0-9a-f]+)\b',lambda x:s.user.get('A%x:%s'%(p.o,x[1]),x[0]),s.sub(t)).rstrip())
        for v in dims: L.insert(-1,'    '+v[1])
        while len(L)>p.lines:
            kw=lambda x:x.split()[0] if x.startswith('    ') and x.split()[:1] and x.split()[0] in('Dim','Static','Const') else None
            j=[i for i in range(1,len(L)-1) if kw(L[i]) and kw(L[i+1])==kw(L[i])]
            if not j: break
            L[j[0]]+=', '+L.pop(j[0]+1).strip().split(' ',1)[1]; top=min(top,len(L)-1)
        k=p.lines-len(L)
        if pad and k>0:
            c=["    ' "+x for x in s.user.get('C%x'%p.o,["no action"] if len(L)==2 else [])][:k]; L[top:top]=c+['']*(k-len(c))
        elif k<0: s.warn.append(f'{s.pn[p.o]}: {len(L)} lines, original has {p.lines}')
        return L
    # ---- form files
    def form(s,k,fname):
        """-> (text lines, FRX bytes)"""
        r=s.D.formtree[k]; frx=bytearray(); L=['VERSION 2.00']
        q=lambda v:'"'+v.replace('"','""')+'"'
        def blob(b,raw=0):
            o=len(frx); frx.extend(b if raw else len(b).to_bytes(4,'little')+b); return f'{fname}.FRX:{o:04X}'
        def w(c,ind,sc=1):
            zs=dict((n,v) for _,n,v in c['pre']+c['p']).get('ScaleMode'); zs={3:15,2:20}.get(zs[0] if isinstance(zs,tuple) else 1,1)
            I='   '*ind; nm=c['name']; L.append(f'{I}Begin {c["cls"]} {nm} '); P=[]; pr={n:(fl) for n,fl,_,_ in c['m']['props']}
            for i,n,v in c['pre']+c['p']:
                fl=pr.get(n); ty=fl&0x7f if fl is not None else None
                if n=='Left' and isinstance(v,tuple):
                    if c['cls'] in('Form','MDIForm'): continue
                    P+=[('Left',v[0]),('Top',v[1]),('Width',v[2]),('Height',v[3])]
                elif n in('Left ','Top '): P.append((n.strip(),v if v<1<<31 else v-(1<<32)))
                elif n=='FontName':
                    f=v[2]&15; z=v[1]; P+=[('FontBold',-(f&1)),('FontItalic',-(f>>1&1)),('FontName',q(v[0])),('FontSize','%g'%z),('FontStrikethru',-(f>>3&1)),('FontUnderline',-(f>>2&1))]
                elif n=='ScaleMode':
                    f=v[1][1]; P.append(('ScaleMode',v[0])); 
                    if f&0x20: P.append(('AutoRedraw',-1))
                    if not f&2: P.append(('FontTransparent',0))
                elif c['cls'] in('silgEdit','sitxEdit') and n in('Justification','CharacterTable','Mask'): P.append((n,blob(v if isinstance(v,(bytes,bytearray)) else len(v).to_bytes(2,'little')+v.encode('cp1252'),1)))   # the control saves its properties itself, as one block
                elif isinstance(v,(bytes,bytearray)): P.append((n,blob(v)))
                elif v is None: continue
                elif isinstance(v,str): P.append((n,q(v)))
                elif c['cls']=='Line' and n in('X1','X2','Y1','Y2'): P.append((n,v//sc if v%sc==0 else '%g'%(v/sc)))   # in the units of the container
                elif 'Color' in n or ty==5: P.append((n,'&H%08X&'%v))
                elif ty==4 or fl is None and n in('Enabled','Visible','TabStop','ClipControls'): P.append((n,-1 if v else 0))
                elif isinstance(v,int) and ty==2 and v>32767: P.append((n,v-65536))
                elif isinstance(v,float): P.append((n,'%g'%v))
                else: P.append((n,v))
            if c['cls']=='Form':
                g=dict(P); b=g.get('BorderStyle',2)
                if 'Icon' not in g and s.user.get('noicon'): P.append(('Icon',blob(b'')))
                P+=[('Height',g['ClientHeight']+405),('Width',g['ClientWidth']+120),('Left',g['ClientLeft']-60),('Top',g['ClientTop']-345)]
            for n,v in sorted(P): L.append(f'{I}   {n.ljust(15)} =   {v}')
            for x in c['kids']: w(x,ind+1,zs)
            L.append(I+'End')
        w(r,0); return L,bytes(frx)
    def project(s,out,files,exe,title,extra=()):
        """files: [(name, module offset)] in module order"""
        os.makedirs(out,exist_ok=True); s.tdone=set(); mak=[]
        s.gblock(); s.mdecl={}; s.ritems={}; s.amb=[]
        for m in s.D.base:
            if m!=0x88 and m in s.D.mprocs: s.mdecl[m],r=s.items(m); s.ritems.update(r)
        s.varnames(); w0=list(s.warn)
        for a,b,ops in s.amb:   # unreferenced words between two procedures: the first one keeps them only when its line count has room
            p=s.e.procs[a]
            if len(s.text(p,pad=False))>p.lines:
                mv=[q for q in s.ritems[a] if q[0] in ops]; s.ritems[a]=[q for q in s.ritems[a] if q[0] not in ops]; s.ritems[b]=mv+s.ritems[b]
        s.warn=w0
        import vborder2; log=[]; s.fileorder=vborder2.order(s,log)[0]
        for l in log: s.warn.append('no procedure order for module %x'%l[0])
        for name,m in files:
            k=s.D.modform.get(m) or s.D.formmods.get(m); L=[]; fb=name.rsplit('.',1)[0]
            if k:
                L,x=s.form(k,fb)
                if x: open(f'{out}/{fb}.FRX','wb').write(x)
            d=s.moddecl(m); z=s.D.mod[m].w[27]-(1 if s.D.mprocs.get(m) else 0)-len(d)
            while z<0 and s.D.mod[m].w[27]:   # several variables on one line
                j=[i for i in range(len(d)-1) if d[i].startswith('Dim ') and d[i+1].startswith('Dim ')]
                if not j: break
                d[j[-1]]+=', '+d.pop(j[-1]+1)[4:]; z+=1
            if s.D.mod[m].w[27]==0: z=0
            if z<0: s.warn.append(f'{name}: {len(d)} declaration lines, original {len(d)+z}')
            c=["' "+x for x in s.user.get('D%x'%m,[])][:max(z,0)]; k=len(d)-1 if d and not d[-1].startswith('End Type') else len(d); k0=1 if d and d[0].startswith('Def') else 0; k=max(k,k0); L+=d[:k0]+c+d[k0:k]+['']*(z-len(c))+d[k:]   # blank lines right before a procedure would belong to it
            for o in s.fileorder.get(m,[]): L+=s.text(s.e.procs[o])+['']
            open(f'{out}/{name}','w',encoding='cp1252',newline='').write('\r\n'.join(L)+'\r\n'); mak.append(name)
        open(f'{out}/{fb if 0 else exe}.MAK','w',newline='').write('\r\n'.join([x for x in mak if x.endswith('.FRM')][:1]+list(extra)+[x for x in mak if x!=[y for y in mak if y.endswith('.FRM')][0]]+['ProjWinSize=75,399,248,215','ProjWinShow=2',f'Title="{title}"',f'ExeName="{exe}.EXE"'])+'\r\n')
if __name__=='__main__':
    E=Emit(sys.argv[1]); D=E.D; print(D.errs)
    for m in D.e.mods:
        if m.o not in D.mprocs: continue
        print('\n########## module %x form %s'%(m.o,D.modform.get(m.o)))
        for p in D.mprocs[m.o]:
            print('\n'.join(E.text(p))); print()
    print(E.warn); print('conflicts',[(v.name,v.key,dict(v.votes)) for v in E.bad()][:60])
