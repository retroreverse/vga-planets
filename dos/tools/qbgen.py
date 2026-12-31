"""Structure recovery and BASIC output."""
import struct,sys,re,collections
from qbdec import Prog,Bad,s16
from qbexec import Ex,K,isk,REL,NEG,FLIP
class S(Ex):
    """structured parser of one procedure: machine code -> linear items -> statements"""
    def start(s):
        P=s.P;p=s.p; s.ins=[];s.inj=set(); s.labels={};s.done=[];s.inl=set();s.stdorder=[]
        a=p.a if p.main else p.a+11
        s.end=p.ret if p.ret else p.e
        while a<s.end:
            i=P.dis(a); s.ins.append(a)
            if i.op=='callf' and P.syms.get(i.t)=='B$INPP': a=P.dis(i.end).t; s.ins.append(i.end); s.inj.add(i.end); continue
            a=i.end
        s.pos={x:k for k,x in enumerate(s.ins)}
        s.inc=collections.Counter(); s.skip=set(); pv=None; ii=None
        for x in s.ins:
            pv=ii; ii=i=P.dis(x)
            if x in s.inj or x in s.skip: continue
            if i.op in REL and P.dis(i.end).op=='dec' and P.dis(i.end).o[0][0]=='r' and P.dis(i.end).end==i.t and pv and pv.op=='mov' and pv.o==[P.dis(i.end).o[0],('i',0)]: s.skip.add(x); pv=i; continue
            if i.op=='je' and pv and pv.op=='or' and pv.o==[('r','cx'),('r','dx')]:       # SGN() of a LONG
                q=[P.dis(i.end)]
                for _ in range(4): q.append(P.dis(q[-1].end))
                if [z.op for z in q]==['mov','and','jge','neg','cdq'] and q[4].end==i.t: s.skip.update((x,q[2].a)); continue
            if i.op in('je','jge'):         # SGN()
                q=P.dis(i.end); q=P.dis(P.dis(q.end).end) if i.op=='je' and q.op=='mov' and q.o==[('r','ax'),('i',1)] and P.dis(q.end).op=='jge' else q
                if q.op=='neg' and q.o==[('r','ax')] and q.end==i.t: s.skip.add(x); continue
                if i.op=='jge' and q.op=='neg' and P.dis(q.end).op=='adc' and P.dis(P.dis(q.end).end).end==i.t: s.skip.add(x); continue      # ABS() of a LONG
            if i.op[0]=='j' and i.t is not None: s.inc[i.t]+=1
            elif i.op=='call' and i.t!=i.end: s.labels.setdefault(i.t,'sub')
        # jcc +3 ; jmp X
        s.pair={}
        for x in s.ins:
            i=P.dis(x)
            if i.op in REL and x not in s.skip:
                j=P.dis(i.end)
                if j.op=='jmp' and j.end==i.t and not s.inc[i.end]: s.pair[x]=j; s.inc[i.t]-=1
        s.fors={}; s.ctx=[]; s.reset(); s.items=[]
        body_end=s.end; s.epi=None
        if not p.main: body_end=s.epilogue()
        s.bend=body_end
        s.find_for()
        ir=s.linear(); s.ir=ir
        s.lab={it[1]:k for k,it in enumerate(ir) if it[0]=='label'}
        s.lab[s.bend]=len(ir)
        r=s.parse(0,len(ir),s.bend)
        return r
    def epilogue(s):
        """STDL/ERAS calls and the result load before B$EXSA; returns the end of the user's code"""
        P=s.P;p=s.p; k=len(s.ins)-1
        if P.syms.get(P.dis(s.ins[k]).t)!='B$EXSA': raise Bad('no EXSA')
        k-=1; e=s.ins[k+1]; I=lambda k:P.dis(s.ins[k])
        nm=lambda k:P.syms.get(I(k).t) if I(k).op=='callf' else None
        if k>=0 and nm(k)=='B$EXTS': k-=1; e=s.ins[k+1]
        if k>=2 and nm(k)=='B$SCPF':
            d=I(k-2).o[1]
            l=('l',p.a,-d[4]) if d[0]=='m' else ('g',d[1]); p.func='$'; p.fvar=l; s.note(l,'$'); k-=3; e=s.ins[k+1]
        elif k>=0 and I(k).op=='mov' and I(k).o[0]==('r','ax') and (I(k).o[1][0]=='i' and p.static or I(k).o[1][0]=='m' and s.loc(I(k).o[1])):
            o=I(k).o[1]
            if o[0]=='i': p.func='$';p.fvar=('g',o[1]); s.note(p.fvar,'$'); k-=1
            else:
                l=s.loc(o)
                if l[0]=='p': p.fvar=l; p.func=P.types.get(l) if P.types.get(l) in('!','#') else '!'; k-=1
                else: p.func='%'; p.fvar=l; k-=1
            e=s.ins[k+1]
        elif k>=1 and I(k).op=='mov' and I(k).o[0]==('r','dx') and I(k-1).op=='mov' and I(k-1).o[0]==('r','ax') and I(k).o[1][0]=='m':
            p.func='&'; p.fvar=s.loc(I(k-1).o[1]); s.note(p.fvar,'&'); k-=2; e=s.ins[k+1]
        std=[]
        while not s.inc[e] and k>=2 and nm(k) in('B$STDL','B$ERAS','B$ERS1') and I(k-1).op=='push' and I(k-1).o[0][0]=='r' and (I(k-2).op=='lea' or p.static and I(k-2).op=='mov' and I(k-2).o[1][0]=='i'):
            std.append((nm(k),-I(k-2).o[1][4] if I(k-2).op=='lea' else None)); k-=3; e=s.ins[k+1]
        std.reverse(); s.epi=std; s.stdorder=[('l',p.a,x) for n,x in std if x is not None and n=='B$STDL']
        s.erasorder=[[('l',p.a,x) for n,x in std if x is not None and n!='B$STDL']]
        return e
    # ---- FOR loops:  jmp T ; body: ... ; step ; T: store v ; compare ; jcc body
    def find_for(s):
        P=s.P
        for x in s.ins:
            i=P.dis(x)
            if i.op!='jmp' or i.t<=x or i.t not in s.pos or x in s.inj: continue
            if any(x==j.a for j in s.pair.values()): continue
            b=i.end; b=b+1 if P.dis(b).op=='nop' else b
            k=s.pos[i.t]; hits=[];end=None
            if b not in s.inc: continue
            for z in s.ins[k:k+36]:
                q=P.dis(z)
                if q.op[0]=='j' and q.op!='jcxz':
                    if q.t==b: 
                        hits.append(q); 
                        if len(hits)==(2 if var else 1): end=q.end; break
                    elif len(hits)==0 and q.op in REL and not(z in s.pair and s.pair[z].t==b): var=True
                    if q.t<z and q.t!=b: break
                elif q.op in('ret','call') or q.op=='callf' and P.syms.get(q.t) not in('B$CPI4','B$FCMP'): break
                if z==s.ins[k]: var=False
            if not end: continue
            t=P.dis(i.t); si=t.op=='mov' and t.o[0][0]=='r'
            if si: t=P.dis(t.end)
            if t.op=='mov' and t.o[0][0]=='m' and t.o[1]==('r','ax'):
                u=P.dis(t.end); kd='l' if u.op=='mov' and u.o[0][0]=='m' and u.o[1]==('r','dx') else 'i'; c=u.end if kd=='l' else t.end
            elif t.op=='fstp' and t.o[0][0]=='m': kd='f'; c=t.end
            else: continue
            f=dict(b=b,T=i.t,kind=kd,var=var,end=end,cmp=c,mem=t.o[0],si=P.dis(i.t) if si else None,x=x); s.fors[x]=f
            w=1 if kd!='l' else 1
            for z in s.ins[s.pos[c]:]:
                q=P.dis(z)
                if z>=end: break
                for o in q.o:
                    if o[0]=='m' and o[3] in((),('bp',)) and s.loc(o)!=s.loc(f['mem']):
                        l=s.loc(o)
                        if l and l[0] in 'lg' and not(l[0]=='g' and P.isconst(s.m,l[1])): s.temp.add(l)
        s.forT={f['T']:f for f in s.fors.values()}; s.forB={f['b']:f for f in s.fors.values()}
    def forvar(s,f):
        if f['si']: s.step(f['si'].a,s.end)
        n=s.mem(f['mem']); l=s.loc(f['mem'])
        if l and l in s.val: n=('v',l)
        if f['kind']=='f': s.typed(n,'!' if f['mem'][1]==4 else '#')
        if f['kind']=='l': s.typed(n,'&')
        return n
    def forregs(s,f,v):
        if f['kind']=='i': s.r['ax']=v
        if f['kind']=='l': s.r['ax']=v; s.r['dx']=('ph',v)
    def fortest(s,f,v):
        """(limit, step or None) by executing the test at the bottom of the loop"""
        P=s.P; z=s.sv(); it=s.items; s.items=[]; q=f['cmp']; s.forregs(f,v); r=[]
        while q<f['end']:
            i=P.dis(q)
            if i.op[0]=='j':
                if i.op in REL: r.append(s.fl)
                q=i.end; continue
            q=s.step(q,f['end'])
        s.items=it; s.rs(z)
        r=[(x[1],x[2]) for x in r]; st=None
        if f['var']: st=[y for y in r[0] if y[0]!='k' and y[0]!='kl' and y[0]!='kf'][0]; r=r[1:]
        lim=r[-1][1] if r[-1][0]==v else r[-1][0]
        return lim,st
    # ---- linear pass
    def linear(s):
        P=s.P; a=s.ins[0] if s.ins else s.end; s.items=[]; out=s.items; s.rst={}; s.brk=None
        while a<s.bend:
            if s.dimat and not s.st and not s.f:
                for q in [q for q in s.dimat if isinstance(q,int) and q<=a]: 
                    if s.inc[a] and not P.sttab.get(s.p.m['a']): s.joined(); out.append(('label',a))
                    out.append(('dimv',s.dimat.pop(q)))
            if a in s.forT:
                f=s.forT[a]; n=s.r['ax'] if f['kind'] in'il' else s.f.pop() if s.f else None
                if f['kind']=='l' and n: n=s.comb(s.reg('dx'),n)
                v=s.forvar(f); 
                if not n or n[0]!='bin' or n[1] not in'+-' or not (n[2]==v or n[3]==v): raise Bad('for step %r %r'%(n,v))
                x=n[3] if n[2]==v else n[2]
                st=x if n[1]=='+' else K(-x[1]) if x[0]=='k' else ('un','-',x,s.ty(x))
                out.append(('next',f['x'],v,st)); s.reset(); s.forregs(f,v); s.tm['ax']=a; a=f['end']
                if s.inc[a]: s.reset(); out.append(('label',a))
                if a in s.forT or a in s.forB: continue
                if a>=s.bend: break
                if s.inc[a] or a in s.labels:
                    a=s.one(a,out); continue
                a=s.one(a,out); continue
            if a in s.forB:
                f=s.forB[a]; s.brk=None; s.joined(); out.append(('label',a)); s.forregs(f,f['v']); s.tm['ax']=f['x']
            elif s.inc[a]>0 or a in s.labels:
                s.brk=None; s.joined(); out.append(('label',a))
            a=s.one(a,out)
        s.items=[]; return out
    def one(s,a,out):
        P=s.P; i=P.dis(a)
        if a in P.data:
            if i.op!='nop': raise Bad('DATA statement')
            out.append(('data',P.data[a])); return i.end
        if s.brk and not s.st and i.op=='mov' and i.o[0][0]=='r' and i.o[1][0]=='m' and s.r.get(i.o[0][1]) is not None and s.loc(i.o[1]):
            z=s.mem(i.o[1])
            if s.r[i.o[0][1]]==z and z[0] in('v','pa') and s.brk in s.pair: s.rst[s.brk]=True; s.reset(); s.brk=None      # a reload: the block ended after the test
        if a in s.fors:
            f=s.fors[a]; z=(s.r['ax'],s.r['dx']); 
            init=s.f.pop() if f['kind']=='f' else s.comb(s.reg('dx'),s.reg('ax')) if f['kind']=='l' else s.reg('ax')
            v=s.forvar(f); f['v']=v; lim,st=s.fortest(f,v); s.joined(); out.append(('for0',a,v,init,lim,st)); return f['b']
        if i.op in REL and a not in s.skip:
            c=s.cond(REL[i.op]); j=s.pair.get(a); s.brk=a
            if j: out.append(('br',s.neg(c),j.t,a,j.end,True)); s.want(j.t); return j.end
            out.append(('br',c,i.t,a,i.end,False)); s.want(i.t); return i.end
        if i.op=='jmp':
            out.append(('jmp',i.t,a,i.end)); 
            if s.st or s.f: raise Bad('live at jmp')
            s.reset(); return i.end
        if i.op=='call' and i.t==i.end: s.st.append(('ip',)); return i.end
        if i.op=='call': out.append(('gosub',i.t)); s.clob(); return i.end
        if i.op=='ret': out.append(('return',)); s.reset(); return i.end
        return s.step(a,s.bend)
    def sv(s): return ({k:v for k,v in s.r.items()},list(s.st),list(s.f),dict(s.val))
    def rs(s,x): s.r=dict(x[0]);s.st=list(x[1]);s.f=list(x[2]);s.val=dict(x[3])
    def joined(s):
        if s.st or s.f: raise Bad('values live across a join (stack %r)'%(s.st,))
        k={l:v for l,v in s.val.items() if l[0]=='l' and s.refs[l]==2 and (l in s.tmpstr and s.hasarr(v) or v[0]=='ucall')}; s.reset(); s.val.update(k)
    def want(s,t): s.labels.setdefault(t,'goto')
    def neg(s,c):
        if c[0]=='nz': return ('z',c[1])
        if c[0]=='z': return ('nz',c[1])
        if c[0]=='and': return ('or',s.neg(c[1]),s.neg(c[2]))
        if c[0]=='or': return ('and',s.neg(c[1]),s.neg(c[2]))
        return ('rel',NEG[c[1]],c[2],c[3])
    # ---- structure
    def cluster(s,i,j):
        """compound condition starting at item i: (cond, target, next index, long form) meaning goto target if cond"""
        ir=s.ir; L=[]; k=i; X=s.P.sttab.get(s.p.m['a'])
        while k<j:
            it=ir[k]
            if it[0]=='label' and L:
                if s.inc[it[1]]>sum(1 for x in L if x[1]==it[1]): break         # also reached from elsewhere: a loop
                k+=1; continue
            if it[0]!='br': break
            L.append([it[1],it[2],it[3],it[4],it[5],k+1,it[3]]); k+=1
        inc=collections.Counter()       # jumps into the cluster from this cluster
        for x in L: inc[x[1]]+=1
        def free(x): return s.inc[x[2]]-used[x[2]]<=0 and x[2] not in s.subs
        used=collections.Counter(); ch=True
        while ch and len(L)>1:
            ch=False
            for k in range(len(L)-1):
                x,y=L[k],L[k+1]
                if not free(y) or s.rst.get(x[6]): continue
                if X and X[x[3]]: continue      # the second test is a statement
                if x[1]==y[3] and y[1]!=x[1]: 
                    used[x[1]]+=1; L[k:k+2]=[[('and',s.neg(x[0]),y[0]),y[1],x[2],y[3],y[4],y[5],y[6]]]; ch=True; break
                if x[1]==y[1] and y[3]!=x[1]:
                    if not X and x[4] and s.dec('and',x[6],not y[4] and x[1]-x[3]<110 or s.sassin(x[3],y[6])): continue          # nested IFs
                    if x[4] and y[4] and s.gotoform(x): continue
                    used[x[1]]+=1; L[k:k+2]=[[('or',x[0],y[0]),y[1],x[2],y[3],y[4],y[5],y[6]]]; ch=True; break
            else: break
        return L
    def gotoform(s,x): return False
    def sassin(s,a,e):
        """a string temporary is made between a and e: BC would have made it before the first test of a compound condition"""
        while a<e:
            i=s.P.dis(a)
            if i.op=='callf' and s.P.syms.get(i.t)=='B$SASS' or i.op in('call','callf') and i.t in s.P.procs: return True
            a=i.end
        return False
    @property
    def subs(s): return {a for a,w in s.labels.items() if w=='sub'}
    def parse(s,i,j,E):
        """items [i,j) -> statements; E is the address behind them"""
        ir=s.ir; r=[]
        while i<j:
            it=ir[i]; k=it[0]
            if k=='label':
                r.append(it); a=it[1]
                x=[z for z in range(i+1,j) if ir[z][0] in('br','jmp') and ir[z][1 if ir[z][0]=='jmp' else 2]==a]
                n=None
                for z in reversed(x) if not a&1 else ():        # BC aligns the head of a loop, a line label not
                    n=s.loop(i,z,j,r)
                    if n: break
                if n: i=n; continue
                i+=1; continue
            if k=='for0':
                f=s.fors[it[1]]; T=[z for z in range(i,j) if ir[z][0]=='next' and ir[z][1]==it[1]]
                if not T: raise Bad('no next')
                T=T[0]; s.ctx.append(('FOR',f['end'])); b=s.parse(i+1,T,f['T']); s.ctx.pop()
                st=ir[T][3]
                if it[5] is not None: st=it[5]
                r.append(('for',it[2],it[3],it[4],st,b,f['end'])); i=T+1; continue
            if k=='let' and i+1<j and ir[i+1][0]=='br':
                n=s.select(i,j,E,r)
                if n: i=n; continue
            if k=='br':
                i=s.iff(i,j,E,r); continue
            if k=='jmp': r.append(('goto',it[1])); i+=1; continue
            r.append(it); i+=1
        return r
    def after(s,a,e):
        """is a the address behind a loop ending at e (perhaps after an alignment nop)"""
        return a==e or a==e+1 and s.P.im[e]==0x90
    def loop(s,i,z,j,r):
        ir=s.ir; h=ir[i][1]; it=ir[z]
        # jumps from elsewhere into the body mean it is no loop
        if it[0]=='jmp':
            end=it[3]
            top=None; L=s.cluster(i+1,z) if ir[i+1][0]=='br' else []
            if L and s.after(L[0][1],end) and not(L[0][4] and s.exitform(L[0],i+1,z)): top=s.neg(L[0][0]); st=L[0][5]
            else: st=i+1
            if any(ir[q][0]=='br' and not ir[q][5] and ir[q][2]==end for q in range(st,z)): return None      # EXIT DO would be a long jump: an IF around a GOTO
            if top is None:
                q=[q for q in range(i+1,z) if ir[q][0]=='jmp' and ir[q][1]==h or ir[q][0]=='br' and ir[q][2]==h]
                if q and s.dec('loop2',it[2],True): st=i          # another loop starts at the same place
            s.ctx.append(('DO',end)); b=s.parse(st,z,it[2]); s.ctx.pop()
            r.append(('doloop',top,b,None,end)); return z+1
        end=it[4]; k=z
        # bottom test: the longest run of tests that reduces to one jump to the head
        ks=[]
        while k>i and ir[k][0] in('br','label') and k>i:
            if ir[k][0]=='br': ks.append(k)
            k-=1
        for k in reversed(ks):
            L=s.cluster(k,z+1)
            if len(L)==1 and L[0][1]==h and L[0][5]==z+1:
                if L[0][4] and k==i+1 and end-h<120: r.append(('doloop',L[0][0],[],None,end)); return z+1       # DO WHILE c : LOOP
                s.ctx.append(('DO',end)); b=s.parse(i+1,k,ir[k][3]); s.ctx.pop()
                r.append(('doloop',None,b,L[0][0],end)); return z+1
        return None
    def exitform(s,x,i,z):
        """IF c THEN EXIT DO always uses the long form; a DO WHILE only when the loop is complicated"""
        X=s.P.sttab.get(s.p.m['a'])
        if X: return bool(X[s.pair[x[6]].a])
        n=sum(1 for q in s.ir[i:z] if q[0] in('br','jmp','for0','gosub'))
        return n==1 and x[1]-x[3]<120
    def iff(s,i,j,E,r):
        ir=s.ir; L=s.cluster(i,j); c,T,a0,nxt,lng,k,last=L[0]
        if T==s.bend and T==E and s.p.m['flags']&0x40 and k<j: s.rst.pop(last,None); s.P.flips.pop(('if',last),None)      # /E: EXIT SUB calls B$EXTS
        if s.rst.get(last) and not s.P.sttab.get(s.p.m['a']) or T<=a0 or T not in s.lab or s.lab[T]>j or T>E:
            r.append(('if',c,[('goto',T)],None)); return k
        if lng and c[0]=='nz' and c[1][0] in('v','arr','fld'): r.append(('if',c,[('goto',T)],None)); return k      # there is no "IF x = 0" with this code
        m=s.lab[T]; X=s.P.sttab.get(s.p.m['a'])
        if X:
            if lng and X[s.pair[last].a]: r.append(('if',c,[('goto',T)],None)); return k
        elif lng and k<m and T-nxt<100 and all(q[0] not in('br','jmp','for0','gosub','label') for q in ir[k:m]) and not any(map(longst,ir[k:m])):
            if not s.dec('block',last,False): r.append(('if',c,[('goto',T)],None)); return k          # a short block would have used the short form
        if s.dec('if',last,not X and lng and s.rst.get(last,0)==2): r.append(('if',c,[('goto',T)],None)); return k
        q=ir[m-1] if m>k else None
        if q and lng and q[0]=='jmp' and m-1==k:
            r.append(('if',c,[('goto',T)],None)); return k          # an empty THEN block would have used the short form
        if q and q[0]=='jmp' and q[1]>T and q[1] in s.lab and s.lab[q[1]]<=j and not (any(q[1]==z[1] for z in s.ctx)) and not(q[1]==s.bend and E==s.bend and not s.p.main and s.lab[q[1]]-m>30) and not s.dec('noelse',last,False):
            F=q[1]; n=s.lab[F]
            b=s.parse(k,m-1,q[2]); el=s.parse(m,n,F); r.append(('if',s.neg(c),b,el)+(('nest',) if s.dec('nest',last,not lng) else ())); return n
        b=s.parse(k,m,T); r.append(('if',s.neg(c),b,None)+(('nest',) if s.dec('nest',last,not lng) else ())); return m
    def flat(s,op,c): return s.flat(op,c[1])+s.flat(op,c[2]) if c[0]==op else [c]
    def select(s,i,j,E,r):
        P=s.P; ir=s.ir; d,v=ir[i][1],ir[i][2]
        if d[0]!='v' or d[1][0]=='p': return None
        T=d[1]; t=s.ty(d); p=i+1; cases=[]; end=None; n=0; el=None
        def test(c):
            """one alternative of a CASE"""
            if c[0]=='and' and c[1][0]=='rel' and c[2][0]=='rel':
                x,y=test(c[1]),test(c[2])
                if x and y and x[0]=='>=' and y[0]=='<=': return ('to',x[1],y[1],2)
                return None
            if c[0]!='rel': return None
            if c[2]==d and c[3]!=d: return (c[1],c[3],1)
            if c[3]==d and c[2]!=d: return (FLIP[c[1]],c[2],1)
            return None
        save=len(s.ctx)
        while True:
            L=s.cluster(p,j)
            if not L: return None
            c,N,a0,nxt,lng,k,_=L[0]; ts=[test(x) for x in s.flat('or',s.neg(c))]
            em=[test(x) for x in s.flat('or',c)] if N==end and lng else [None]
            if None not in em and all(x[0]=='=' for x in em):       # CASE x without statements
                n+=len(em); cases+=[([x],k,k,nxt) for x in em]; p=k+1 if k<j and ir[k][0]=='label' else k
                if p>=j or ir[p][0]!='br': el=p; break
                continue
            if None in ts: 
                if not cases: return None
                el=p; break
            n+=sum(x[-1] for x in ts)
            if N not in s.lab or s.lab[N]>j or N<=a0: return None
            m=m0=s.lab[N]; 
            while m>k and ir[m-1][0]in('dimv','label') and (ir[m-1][0]=='dimv' or ir[m-1][1]==N): m-=1
            q=ir[m-1]
            if q[0]!='jmp' or m-1<k: return None
            if end is None: end=q[1]
            elif end!=q[1]: return None
            cases.append((ts,k,m-1,q[2]))
            if N==end: break
            m=m0; p=m+1 if ir[m][0]=='label' else m
            if p>=j or ir[p][0]!='br': el=p; break
        if end not in s.lab or s.lab[end]>j or end<N: return None
        std=sum(1 for z in s.ins if P.irefs(s.p,z)==T and P.dis(P.dis(z).end).end in s.pos and P.syms.get(P.dis(P.dis(P.dis(z).end).end).t)=='B$STDL')
        w={'&':2}.get(t,1); tot=s.refs[T]
        if tot not in(1+n+std,w*(1+n)+std) and T not in s.temp: return None
        z=repr(('v',T)); w=[(a,b) for ts,a,b,e in cases]+([(el,s.lab[end])] if el is not None else [])
        if any(z in repr(ir[q]) for a,b in w for q in range(a,b)): return None      # the variable is used in the branches
        s.ctx.append(('SELECT',None)); cs=[([x[:-1] for x in ts],s.parse(a,b,e)) for ts,a,b,e in cases]
        eb=s.parse(el,s.lab[end],end) if el is not None else None
        s.ctx.pop(); P.seltemps.add(T)
        if T in s.stdorder: s.stdorder.remove(T)
        r.append(('select',v,cs,eb)); return s.lab[end]
def longst(q):
    """statements that make BC use the long form of the jump around them"""
    k=q[0]
    return k in('sub','lnin','inpp','erase','erase1','dim') or k=='io' and q[4] is not None or k=='gfx' and q[1] in('CIRCLE','PAINT') or k=='stmt' and q[1].split(' ')[0] in('SOUND','PLAY','DRAW','POKE','RUN')
sys.setrecursionlimit(20000)
SFX='%&!#$'
class Flips(dict): log=None
class Gen(Prog):
    def __init__(s,name,codeend,cfg):
        super().__init__(name); s.codeend=codeend; s.scan(); s.cfg=cfg
        s.data={}; [s.data.update(s.datalist(m)) for m in s.mods]
        s.flips=Flips(); s.ext={}; s.dims={}; s.fixarr={}; s.elsize={}; s.notlong=set(); s.tempg=set(); s.gdesc=set(); s.static=set(); s.ealog=[]; s.guess=collections.defaultdict(set); s.seltemps=set(); s.changed=False; s.bseg=cfg.get('bseg'); s.names={}
        q=re.search(rb'\x8e\x06(..)\x26(?:\x8a\x1f|\x88\x07)',bytes(s.im[:codeend]),re.S)      # PEEK, POKE: mov es,[b$seg]
        if s.bseg is None and q: s.bseg=struct.unpack('<H',q[1])[0]
        for a,v in cfg.get('ext',{}).items(): s.ext[a]=v
        s.syms.update(cfg.get('syms',{}))
        for a,t in cfg.get('types',{}).items(): s.types[a]=t
        s.pnames=dict(cfg.get('procs',{})); s.sarr=cfg.get('arrays',{}); s.result={}
        s.refs=collections.Counter(); s.sttab={}      # /X: addresses of all statements
        for m in s.mods:
            if not m['flags']&0x20: continue
            C=s.sttab[m['a']]=collections.Counter(); q=m['a']+m['len']; v0=0x30; e=min([x['a'] for x in s.mods if x['a']>m['a']]+[len(s.im)])
            while q<e:
                v,l=struct.unpack_from('<HH',s.im,q)
                if l or v<v0: break
                C[m['a']+v]+=1; v0=v; q+=4
        for p in s.procs.values():
            for z in s.linear(p):
                l=s.irefs(p,z)
                if l and l[0]=='g' and l[1]>=s.mods[0]['data'] and not p.m['data']<=l[1]<min([x['data'] for x in s.mods if x['data']>p.m['data']]+[1<<16]): continue   # just a number
                if l: s.refs[l]+=1
            p.temp=set(cfg.get('temp',{}).get(p.a,())); p.keep=set(cfg.get('keep',{}).get(p.a,()))
        for p in s.procs.values():
            im={}
            for z in s.linear(p):
                i=s.dis(z)
                if i.op=='lea': im[i.o[0][1]]=None
                if i.op=='mov' and i.o[0][0]=='r' and i.o[0][1]!='es': im[i.o[0][1]]=i.o[1][1] if i.o[1][0]=='i' else None
                if i.op=='mov' and i.o[0]==('r','es') and i.o[1][0]=='m' and len(i.o[1][3])==1 and i.o[1][4]==2 and im.get(i.o[1][3][0]): s.gdesc.add(('g',im[i.o[1][3][0]]))
                if i.op=='add' and i.o[1][0]=='m' and len(i.o[1][3])==1 and i.o[1][4]==0xa and im.get(i.o[1][3][0]): s.gdesc.add(('g',im[i.o[1][3][0]]))      # dynamic string array
                if i.op=='mov' and i.o and i.o[0]==('r','es') and i.o[1][0]=='m' and i.o[1][3]==(): s.gdesc.add(('g',i.o[1][4]-2))
                if i.op=='callf' and s.syms.get(i.t) in('B$DDIM','B$RDIM','B$ERAS','B$ERS1'): pass
    def linear(s,p):
        a=p.a if p.main else p.a+11; e=p.ret or p.e
        while a<e:
            i=s.dis(a); yield a; a=i.end
            if i.op=='callf' and s.syms.get(i.t)=='B$INPP': a=s.dis(a).t
    udt={}; recsize={}
    def inrec(s,l):
        """is l a field of a record variable"""
        for b,u in s.udt.items():
            if b[:-1]==l[:-1] and b not in s.dims and 0<=(l[-1]-b[-1] if l[0]=='g' else b[-1]-l[-1])<s.recsize[u]: return True
        return False
    def irefs(s,p,z):
        i=s.dis(z)
        for o in i.o:
            if o[0]=='m':
                if o[3]==() and o[2]!='es:': return ('g',o[4]&0xffff)
                if o[3]==('bp',): return ('l',p.a,-o[4]) if o[4]<0 else ('p',p.a,o[4])
        if i.op=='mov' and i.o[0][0]=='r' and i.o[1][0]=='i' and i.o[1][1]>=0x30:
            j=s.dis(i.end)
            return None if j.op=='add' and j.o[0]==i.o[0] else ('g',i.o[1][1])
        return None
    def starr(s,c,terms): 
        return None
    def solve(s,only=None):
        for n in range(8):
            s.changed=False; s.result={}; s.ealog=[]
            for a,p in s.procs.items():
                if only and a not in only: continue
                x=S(s,p)
                try: s.result[a]=(x,x.start(),None)
                except (Bad,IndexError,KeyError,TypeError) as e:
                    import traceback
                    s.result[a]=(x,None,'%s: %s %x @%s'%(type(e).__name__,e,x.cur,' '.join('%s:%d'%(t.filename[-8:-3],t.lineno) for t in traceback.extract_tb(e.__traceback__)[-3:])))
            if not s.changed: break
        return s.result
