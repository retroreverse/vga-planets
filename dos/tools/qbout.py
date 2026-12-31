"""Write recovered procedures as BASIC source."""
import struct,sys,re,collections,os,json
from qbgen import Gen,Bad,S
from qbdec import s16
import qbcfg,qblib
PREC={'^':12,'*':10,'/':10,'\\':9,'MOD':8,'+':7,'-':7,'AND':4,'OR':3,'XOR':2}
REC={}
def fnum(b):
    v=struct.unpack('<f' if len(b)==4 else '<d',b)[0]; suf='!' if len(b)==4 else '#'
    if v==int(v) and abs(v)<1e7: return '%d%s'%(int(v),suf)
    for n in range(1,18):
        t='%.*g'%(n,v)
        if struct.pack('<f' if len(b)==4 else '<d',float(t))==b: break
    t=t.upper().replace('E+','E')
    if 'E' in t: t=t.replace('E',{4:'E',8:'D'}[len(b)]); return t.replace('0.','.',1) if t.startswith('0.') else t
    if t.startswith('0.'): t=t[1:]
    if t.startswith('-0.'): t='-'+t[2:]
    return t+('#' if len(b)==8 else '!' if sum(c.isdigit() for c in t.lstrip('-.0'))>7 else '')
class Out:
    def __init__(s,G): s.G=G; s.nm={}; s.let={}; s.asnum=set()
    # names ------------------------------------------------------------
    def name(s,l):
        if l in s.nm: return s.nm[l]
        G=s.G; t=G.types.get(l) or '%'
        if l[0] in 'gl' and l not in G.udt:
            for b,u in G.udt.items():
                if b[:-1]==l[:-1] and b not in G.dims and b!=l:
                    d=l[-1]-b[-1] if l[0]=='g' else b[-1]-l[-1]
                    if 0<=d<G.recsize[u]:
                        for f,o,t2 in G.recs[u]:
                            if o==d: return s.name(b)+'.'+f
        u=G.cfg.get('names',{}).get(l)
        if l[0]=='g':
            m=s.mod; base=u or ('C%X'%l[1] if m['com']<=l[1]<m['com']+max(x['comlen'] for x in G.mods) else 'V%X'%l[1])
        elif l[0]=='l': base=u or s.letter(l)+'L%X'%l[2]
        else: base=u or 'P%X'%l[2]
        if l in G.dims: t=G.types.get(('a',)+l) or '%'
        if t=='4': t='&'
        if l in G.udt or l in G.fixed: t=''
        return base+t
    def letter(s,l):
        """BC deletes local strings by the first letter of their names, newest first within a letter"""
        a=l[1]
        if a not in s.let:
            d=s.let[a]={}; x=s.G.result[a][0]
            for od in [getattr(x,'stdorder',[])]+getattr(x,'erasorder',[]):
                c=ord('A'); pv=1<<20
                for q in od:
                    if q[2]>pv: c+=1
                    d[q]=chr(c); pv=q[2]
        return s.let[a].get(l,'')
    def pname(s,a):
        G=s.G
        if a in G.ext: n=G.ext[a][0]; f=G.ext[a][2]; return n+(f or '')
        p=G.procs[a]; return G.pnames.get(a,p.name)+(p.func or '')
    # expressions ------------------------------------------------------
    def lit(s,b):
        parts=[];cur=''
        for c in b.decode('cp437'):
            if c=='"' : 
                if cur: parts.append('"'+cur+'"');cur=''
                parts.append('CHR$(34)')
            else: cur+=c
        if cur or not parts: parts.append('"'+cur+'"')
        return ' + '.join(parts)
    def e(s,n,p=0):
        r,q=s.ex(n); return '('+r+')' if q<p else r
    def ex(s,n):
        G=s.G;k=n[0];e=s.e
        if k=='k': return str(s16(n[1])),20 if not n[1]&0x8000 else 11
        if k=='kw': n=('k',struct.unpack_from('<H',G.dg,n[1])[0]); return s.ex(n)
        if k=='lea': return 'VARPTR('+s.name(('l',s.x.p.a,n[1]))+')',20
        if k=='pa': return 'VARPTR('+s.name(('p',s.x.p.a,n[1]))+')',20
        if k=='kl':
            v=n[1]-(1<<32) if n[1]>>31 else n[1]; return str(v)+('&' if -32768<=v<32768 else ''),20
        if k=='kf': return fnum(n[1]),20
        if k=='str': return s.lit(n[1]),20
        if k=='v':
            if n[1] not in G.dims: s.asnum.add(n[1])
            if n[1] in G.udt and n[1] not in G.dims: return s.name(n[1])+'.'+G.recs[G.udt[n[1]]][0][0],20
            return s.name(n[1])+('()' if n[1] in G.dims else ''),20
        if k=='arr': return s.name(n[1])+'('+', '.join(e(x) for x in n[2])+')'+('.'+G.recs[G.udt[n[1]]][0][0] if n[1] in G.udt else ''),20
        if k=='tmp': return s.asarg(n[1],n[2]),20
        if k=='bin':
            q=PREC[n[1]]; a,b=n[2],n[3]; isi=lambda z:z[0]=='cvt' and s.G_ty(z[1]) in('%','&','4')
            if n[1]=='/' and a[0]=='bin' and a[1]=='*' and a[4] in'!#' and isi(a[2]) and isi(a[3]):       # a * (b / c) is computed as a * b / c
                return e(a[2],q)+' * ('+e(('bin','/',a[3],b,n[4]))+')',q
            if n[4] in'!#' and n[1] in'+-*' and isi(a) and isi(b): return ('CSNG(' if n[4]=='!' else 'CDBL(')+e(a[1])+') '+n[1]+' '+e(b,q+1),q
            f=n[4] in'!#'
            A=s.conv(a,n[4],n[1]); B=s.conv(b,n[4],n[1])
            if n[4]=='&' and all(z[0]=='k' or z[0]=='cvt' and s.G_ty(z[1])=='%' for z in(a,b)):       # long arithmetic on integers
                if b[0]=='k' or b[1][0]=='k': B=lambda q:s.e(b)+'&'
                elif a[0]=='k' or a[1][0]=='k': A=lambda q:s.e(a)+'&'
                else: B=lambda q:'CLNG('+s.e(b)+')'
            def whole(z,o):       # a float constant BC made of an integer one
                if z[0]!='kf' or o[0] in('kf','k','cvt') or s.G_ty(o)!=n[4]: return None
                v=struct.unpack('<f' if len(z[1])==4 else '<d',z[1])[0]
                return '%d'%v if v==int(v) and 0<=v<32768 else None
            if n[1] in '+-*/' and f:
                w=whole(b,a); u=whole(a,b)
                if w: B=lambda q:w
                elif u: A=lambda q:u
            if n[1]=='+' and b[0]=='kf' and b[1][-1]&0x80: return A(q)+' - '+fnum(b[1][:-1]+bytes([b[1][-1]&0x7f])),q
            if n[1]=='-' and a[0]=='bin' and a[1]=='+' and n[4]=='%' and b[0]!='k': q+=1; return A(q)+' - '+B(q),q-1     # BC turns a+b-c into a-c+b
            return A(q)+' '+n[1]+' '+B(q+1),q
        if k=='un': return n[1]+e(n[2],5 if n[1]=='NOT ' else 11),5 if n[1]=='NOT ' else 11
        if k=='rel': return e(n[2],7)+' '+n[1]+' '+e(n[3],7),6
        if k in('and','or'):
            q=PREC[k.upper()]; return e(n[1],q)+' '+k.upper()+' '+e(n[2],q+(k!=n[2][0])),q
        if k in('z','nz'): return e(n[1],7)+(' = 0' if k=='z' else ' <> 0'),6
        if k=='call': return s.fmt(n[1],n[2]),20
        if k=='cvt': return s.ex(n[1])
        if k=='ucall': return s.pname(n[1])+('('+', '.join(s.arg(n[1],i,x) for i,x in enumerate(n[2]))+')' if n[2] else ''),20
        if k=='byval': return e(n[1]),0
        if k=='seg_': return s.far(n[1]),20
        if k=='far': return s.far(n),20
        if k=='fix': return s.fixed(n),20
        if k=='desc': return s.name(n[1])+'()',20
        if k=='fld': return s.field(n),20
        raise Bad('render %r'%(n,))
    def conv(s,x,t,op):
        # an integer conversion of a float inside an expression has to be written out
        if x[0]=='cvt' and x[2]=='%': return lambda q:'CINT('+s.e(x[1])+')'
        if x[0]=='cvt' and x[2]=='&' and s.G_ty(x[1]) in'!#': return lambda q:'CLNG('+s.e(x[1])+')'
        return lambda q:s.e(x,q)
    def G_ty(s,n): return s.x.ty(n)
    def asarg(s,v,t):
        r=s.e(v)
        if v[0]=='kf' and r[-1:]=='!' and '.' in r: return r[:-1]
        if t=='&' and v[0]=='cvt': 
            return r+'&' if v[1][0]=='k' else 'CLNG('+r+')'
        if v[0]=='v' and t==s.G_ty(v) : return '('+r+')'
        if v[0]=='arr': return '('+r+')'
        return r
    def arg(s,f,i,x):
        q=s.G.procs.get(f)
        if q and x[0] in('v','arr') and x[1] in s.G.udt and (x[0]=='arr' or x[1] not in s.G.dims) and ('p',f,6+2*((q.np-1 if q.func not in('!','#') else q.np-2)-i)) not in s.G.udt: return s.e(x)
        return s.bn(x)
    def bn(s,b):
        if b[0]=='arr' and b[1] in s.G.udt: return s.name(b[1])+'('+', '.join(s.e(x) for x in b[2])+')'
        return s.name(b[1]) if b[0]=='v' and (b[1] in s.G.udt or b[1] in s.G.fixed) else s.e(b)
    def fmt(s,f,a):
        def sb(m): return s.e(a[int(m.group(1))])
        return re.sub(r'\{(\d+)\}',sb,f)
    def far(s,n):
        g,o=n[1],n[2]
        try: return s.e(s.x.addr2node(o))
        except Bad: return '?far%r'%(n,)
    # records ----------------------------------------------------------
    def field(s,n):
        G=s.G; b,off=n[1],n[2]; l=b[1]; u=G.udt.get(l)
        if u:
            for f,o,t in G.recs[u]:
                if o==off: return s.bn(b)+'.'+f
        G.fldlog[l].add((off,2)); return '?%s.F%X'%(s.bn(b),off)
    def fixed(s,n):
        G=s.G;b,ln=n[1],n[2]; off=0
        if b[0]=='arr' and G.fixarr.get(b[1])==ln and b[1] not in G.udt: G.fixed[b[1]]=ln; return s.e(b)
        if b[0]=='fld': b,off=b[1],b[2]
        if b[0]=='farv': return '?farv%r'%(n,)
        l=b[1]; u=G.udt.get(l) if b[0]!='v' or l in G.udt else None
        if u is None and b[0]=='v':
            for q,w in G.udt.items():
                if q[:-1]==l[:-1] and q not in G.dims:
                    d=l[-1]-q[-1] if l[0]=='g' else q[-1]-l[-1]
                    if 0<=d<G.recsize[w]:
                        for f,o,t in G.recs[w]:
                            if o==d and t==ln: return s.name(q)+'.'+f
        if u:
            if off==0 and ln==G.recsize[u]: return s.bn(b)
            for f,o,t in G.recs[u]:
                if o==off and t==ln: return s.bn(b)+'.'+f
        if u is None and off==0: G.fldlog[l].add((0,ln)); G.fixed[l]=max(ln,G.fixed.get(l,0)); return s.bn(b)
        G.fldlog[l].add((off,ln)); return '?%s.F%X_%d'%(s.bn(b),off,ln)
    # statements -------------------------------------------------------
    def body(s,items,ind,x):
        s.x=x; out=[]; T='  '*ind; i=0; n=len(items); e=s.e
        def add(t): out.append(T+t)
        def pt(k,p): return ('STEP' if k[0]=='S' else '')+'('+e(p[0])+', '+e(p[1])+')'
        while i<n:
            it=items[i];k=it[0];i+=1
            if k=='let':
                d,v=it[1],it[2]
                if d[0]=='fix' and d[2]==0: d=d[1]
                r=e(v)
                if v[0]=='kf' and r[-1]=='!' : r=r[:-1]
                if x.p.fvar and d[0]=='v' and d[1]==x.p.fvar: add(s.pname(x.p.a)+' = '+r)
                else: add(e(d)+' = '+r)
            elif k=='stmt': add(s.fmt(it[1],it[2]))
            elif k=='sub':
                a=[s.arg(it[1],j,z) for j,z in enumerate(it[2])]; add(s.pname(it[1])+(' '+', '.join(a) if a else ''))
            elif k in('chan','lpr','using','pr','wri'):
                i-=1; h='PRINT';b='';sem=False;w=False;ch=None
                if items[i][0]=='chan': ch=e(items[i][1]); i+=1
                elif items[i][0]=='lpr': h='LPRINT'; i+=1
                if i<n and items[i][0]=='wri': h='WRITE';w=True;i+=1
                hd=h+(' #'+ch+',' if ch else '')
                us=False; dev=ch is not None or h=='LPRINT'
                endd=False
                while i<n and items[i][0] in('pr','using'):
                    if items[i][0]=='using': b+=' USING '+e(items[i][1])+';'; i+=1; continue
                    _,sep,v=items[i]; i+=1; r=e(v)
                    if v==('str',b'') and not sep and b.rstrip()[-1:] in(';',',',''): 
                        if b.rstrip()[-1:] in(';',','): b+=' ""'
                    else: b+=' '+r
                    if sep=='': endd=True; break
                    b+=(',' if w else sep)
                if not endd and dev:
                    if i<n and items[i][0]=='peos': i+=1
                    else: b+=' ?NOPEOS'
                if w and b.endswith(','): b=b[:-1]
                add((hd+b).rstrip() if b else hd)
            elif k=='opt':
                a=[e(z) if z else '' for z in it[2]]; add((it[1]+' '+', '.join(a)).rstrip())
            elif k=='dski':
                vs=[]
                if i<n and items[i][0]=='lnin': add('LINE INPUT #'+e(it[1])+', '+e(items[i][3])); i+=1; continue
                while i<n and items[i][0]=='rd': vs.append(e(items[i][1])); i+=1
                if i<n and items[i][0]=='peos': i+=1
                add('INPUT #'+e(it[1])+', '+', '.join(vs))
            elif k=='inpp':
                vs=[]
                while i<n and items[i][0]=='rd': vs.append(e(items[i][1])); i+=1
                if i<n and items[i][0]=='peos': i+=1
                pr=e(it[1]); fl=it[2][2]
                add('INPUT '+('; ' if fl&2 else '')+(pr+(', ' if fl&1 else '; ') if it[1]!=('str',b'') or fl&1 else '')+', '.join(vs))
            elif k=='rd': add('READ '+e(it[1]))
            elif k=='lnin':
                if it[1]==('k',1) or it[1][0]!='k' or it[1][1]!=0:
                    if it[2]==('str',b''): 
                        add('LINE INPUT #'+e(it[1])+', '+e(it[3])) if s.lnfile(items,it) else add('LINE INPUT '+e(it[3]))
                    else: add('LINE INPUT '+e(it[2])+'; '+e(it[3]))
                else: add('LINE INPUT '+e(it[2])+'; '+e(it[3]))
            elif k=='pt':
                pts=[it]; circ={}
                while i<n and items[i][0]=='pt': pts.append(items[i]); i+=1
                while i<n and items[i][0]=='circ': circ[items[i][1]]=e(items[i][2]); i+=1
                P=[pt(z[1],z[2]) for z in pts]; g=items[i] if i<n else('?',); i+=1
                if g[0]=='line':
                    c,st,bf=g[1]; q='LINE '+('-' if pts[0][1][1]=='2' else P[0]+'-'); q+=P[-1]
                    tail=['' if c==('k',0xffff) else e(c), {0:'',1:'B',2:'BF'}[bf[1]], '' if st==('k',0xffff) else e(st)]
                    while tail and tail[-1]=='': tail.pop()
                    add(q+(', '+', '.join(tail) if tail else ''))
                elif g[0]=='gfx':
                    if g[1]=='CIRCLE':
                        r,c=g[2]; t=['' if c==('k',0xffff) else e(c),circ.get('CSTT',''),circ.get('CSTO',''),circ.get('CASP','')]
                        while t and t[-1]=='': t.pop()
                        add('CIRCLE '+P[0]+', '+e(r)+(', '+', '.join(t) if t else ''))
                    elif g[1]=='GET': add('GET '+P[0]+'-'+P[1]+', '+s.gd(g[2][0]))
                    elif g[1]=='PUT': add('PUT '+P[0]+', '+s.gd(g[2][0])+{0:', OR',1:', AND',2:', PRESET',3:', PSET',4:''}[g[2][1][1]])
                    elif g[1]=='PAINT':
                        t=['' if z==('k',0xffff) else e(z) for z in g[2]]
                        while t and t[-1]=='': t.pop()
                        add('PAINT '+P[0]+(', '+', '.join(t) if t else ''))
                    else: add(g[1]+' '+P[0]+(', '+e(g[2][0]) if g[2] else ''))
                else: add('?pt %r'%(pts,)); i-=1
            elif k=='if':
                c=s.cnd(it[1])
                if it[3] is None and len(it[2])==1 and it[2][0][0]=='goto': add('IF '+c+' THEN '+s.jump(it[2][0][1]))
                else:
                    add('IF '+c+' THEN'); out+=s.body(it[2],ind+1,x)
                    el=it[3]
                    while el is not None and len([z for z in el if z[0]!='label' or z[1] in s.used])==1 and [z for z in el if z[0]!='label' or z[1] in s.used][0][0]=='if' and s.chain:
                        z=[z for z in el if z[0]!='label' or z[1] in s.used][0]
                        if len(z)>4 or len(z[2])==1 and z[2][0][0]=='goto' and z[3] is None: break
                        add('ELSEIF '+s.cnd(z[1])+' THEN'); out+=s.body(z[2],ind+1,x); el=z[3]
                    if el is not None: add('ELSE'); out+=s.body(el,ind+1,x)
                    add('END IF')
            elif k=='for':
                _,v,a,b,st,bd,en=it; s.ls.append(('FOR',en))
                add('FOR '+e(v)+' = '+e(a)+' TO '+e(b)+('' if st in(('k',1),('kl',1)) or st==('kf',struct.pack('<f',1)) else ' STEP '+e(st))); out+=s.body(bd,ind+1,x); s.ls.pop(); add('NEXT '+e(v))
            elif k=='doloop':
                _,c1,bd,c2,en=it; s.ls.append(('DO',en))
                add('DO'+(s.wh(c1) if c1 else '')); out+=s.body(bd,ind+1,x); s.ls.pop(); add('LOOP'+(s.wh(c2) if c2 else ''))
            elif k=='select':
                add('SELECT CASE '+e(it[1]))
                for ts,bd in it[2]:
                    add('CASE '+', '.join(e(t[1])+' TO '+e(t[2]) if t[0]=='to' else e(t[1]) if t[0]=='=' else 'IS '+t[0]+' '+e(t[1]) for t in ts)); out+=s.body(bd,ind+1,x)
                if it[3] is not None: add('CASE ELSE'); out+=s.body(it[3],ind+1,x)
                add('END SELECT')
            elif k=='goto': add(s.jump(it[1]))
            elif k=='gosub': s.used.add(it[1]); add('GOSUB '+s.label(it[1]))
            elif k=='exits': add('EXIT FUNCTION' if x.p.func else 'EXIT SUB')
            elif k=='data': add('DATA'+it[1])
            elif k=='return': add('RETURN')
            elif k=='onerr': add('ON ERROR GOTO '+('0' if it[1] is None else s.label(it[1]))); it[1] and s.used.add(it[1])
            elif k=='erase1': add('?ERS1 '+s.name(it[1][1]))
            elif k=='label':
                if it[1] in s.used: out.append(s.label(it[1])+':')
            elif k=='stdl':
                if it[1][1] not in x.inl and it[1][1] not in x.tmpstr and it[1][1] not in s.G.seltemps: add('?STDL '+e(it[1]))
            elif k=='erase': add('ERASE '+s.name(it[1][1]))
            elif k=='dimv': 
                for z in s.dimv(it[1]): add(z)
            elif k=='dim':
                for z in s.dimv(x.dimat.get(it[2],())): add(z)
                _,how,l,fl,es,b=it
                r=s.name(l)+'('+', '.join(('' if lo==('k',0) else e(lo)+' TO ')+e(hi) for lo,hi in b)+')'+s.asType(l,es,fl)
                add(('REDIM ' if how=='RDIM' else 'DIM ')+r)
            elif k=='io':
                _,op,ch,rec,g,ln=it
                q=op+' #'+e(ch)+','+(' '+e(rec) if rec else '')
                if g: q+=(', ' if rec else ', ')+s.iovar(g,ln)
                add(q)
            elif k=='peos': add('?PEOS')
            else: add('?? %r'%(it,))
        return out
    def dimv(s,L):
        r=[]; w=[z if isinstance(z,str) else s.M.decl(z) for z in L]; cur=''
        for z in w:
            if len(cur)+len(z)>90: r.append(cur); cur=''
            cur+=', '+z if cur else 'DIM '+z
        return r+[cur] if cur else r
    def lnfile(s,items,it): return True
    def asType(s,l,es,fl):
        u=s.G.udt.get(l)
        return ' AS '+u if u else ' AS STRING * %d'%s.G.fixed[l] if l in s.G.fixed else ''
    def iovar(s,g,ln):
        G=s.G
        try: n=s.x.addr2node(g[2])
        except Bad: return '?io%r'%(g,)
        if n[0]=='v' and n[1] in G.udt and ln[0]=='k' and ln[1]==G.recsize[G.udt[n[1]]]: return s.name(n[1])
        if n[0]=='v' and s.x.ty(n)=='%' and ln[0]=='k' and ln[1]!=2:
            return s.fixed(('fix',n,ln[1]))
        if n[0]=='arr' and ln[0]=='k' and ln[1] not in(2,4): return s.fixed(('fix',n,ln[1]))
        return s.e(n)
    def gd(s,g):
        # GET/PUT graphics array: whole array or an element
        l=g[1]; f=g[2]; o=f[2]
        if o[0]=='arr': return s.e(o)
        return s.name(l)
    def wh(s,c):
        if c[0]=='z': return ' UNTIL '+s.e(c[1])
        return ' WHILE '+s.cnd(c)
    def cnd(s,c):
        if c[0] in('and','or'): return s.e(c)
        if c[0]=='nz': return s.e(c[1])
        if c[0]=='z': return 'NOT?('+s.e(c[1])+')'
        return s.e(c)
    def label(s,a): return 'X%X'%a
    def jump(s,t):
        for q in 'DO','FOR':
            if t==s.x.bend and not s.G.im[t-1]==0x90: break
            c=[z for z in s.ls if z[0]==q]
            if c and (t==c[-1][1] or t==c[-1][1]+1 and s.G.dis(c[-1][1]).op=='nop') and t not in s.noexit: return 'EXIT '+q
        if t==s.x.bend: 
            if s.x.p.main: return 'GOTO '+s.label(t)
            return 'EXIT FUNCTION' if s.x.p.func else 'EXIT SUB'
        ex=s.x.exitmap.get(t)
        s.used.add(t); return 'GOTO '+s.label(t)
    def proc(s,a):
        x,b,err=s.G.result[a]; p=x.p; s.mod=p.m; s.x=x
        if b is None: return ['?? '+p.name+' '+err]
        s.used=set(); s.ls=[]; s.noexit=s.G.cfg.get('noexit',()); s.chain=True; x.exitmap={}
        try: s.body(b,1,x); s.body(b,1,x)
        except (Bad,TypeError,IndexError,KeyError) as er: return ['?? '+p.name+' '+str(er)]
        t=[]
        for z in s.body(b,1,x):      # second time: the labels in use are known
            if not(re.fullmatch('X[0-9A-F]+:',z) and z in t): t.append(z)
        if p.main: return t
        return [s.header(p)+(' STATIC' if p.static else '')]+t+['END FUNCTION' if p.func else 'END SUB']
    def extdecl(s,a):
        n,ks,t=s.G.ext[a]; cd=ks[:1]=='c'; ks=ks[1:] if cd else ks; r=[]
        for k,c in enumerate(ks):
            r.append({'n':'A%d%%','s':'A%d$','i':'BYVAL A%d%%','p':'SEG A%d AS ANY','A':'A%d AS ANY','l':'BYVAL A%d&','L':'A%d&'}[c]%k)
        if n in s.G.cfg.get('decl',()): return s.G.cfg['decl'][n]
        if (n) in s.G.cfg.get('anyargs',()): r=s.G.cfg['anyargs'][n]
        return 'DECLARE '+('FUNCTION ' if t else 'SUB ')+n+(t or '')+(' CDECL' if cd else '')+' ('+', '.join(r)+')'
    def header(s,p,decl=False):
        n=p.np-(1 if p.func in('!','#') else 0); hid=p.np-n; a=[]
        for k in range(n):
            l=('p',p.a,6+2*(p.np-1-k)); q=s.name(l); 
            if l in s.G.dims: q+='()'
            if l in s.G.udt: q+=' AS '+s.G.udt[l]
            a.append(q)
        return ('DECLARE ' if decl else '')+('FUNCTION ' if p.func else 'SUB ')+s.pname(p.a)+(' ('+', '.join(a)+')' if a or decl else '')
SIZE={'%':2,'&':4,'!':4,'4':4,'#':8,'$':4}
class Mod:
    """whole module text"""
    def __init__(s,O,m): s.O=O;s.G=O.G;s.m=m;O.M=s
    def size(s,l):
        G=s.G
        if l in G.static:
            E,bd=G.sarr[l[1]]
            for a,b in bd: E*=b-a+1
            return E
        if l in G.dims: return 46 if l[1]<s.m['data'] else G.descsize.get(l,10+4*G.dims[l]+4)
        if l in G.udt: return G.recsize[G.udt[l]]
        if l in G.fixed: return G.fixed[l]
        return SIZE[G.types.get(l) or '%']
    def users(s,bodies):
        u=collections.defaultdict(set)
        for a,t in bodies.items():
            for l in t:
                for x in re.findall(r'\b[CV]([0-9A-F]+)\b',re.sub(r'"[^"]*"','',l)): u[('g',int(x,16))].add(a)
        return u
    def decl(s,l):
        O=s.O;G=s.G; n=O.name(l)
        if l in G.static: n+='('+', '.join('%d TO %d'%z if z[0] else '%d'%z[1] for z in G.sarr[l[1]][1])+')'
        elif l in G.dims: n+='()'
        if l in G.udt: n+=' AS '+G.udt[l]
        elif l in G.fixed: n+=' AS STRING * %d'%G.fixed[l]
        return n
    def region(s,a,e,have):
        """declarations covering [a,e) in address order; holes are filled with unused integers"""
        r=[]
        while a<e:
            l=('g',a)
            if l in have or l in s.G.udt: r.append(s.decl(l)); a+=s.size(l)+1&~1
            else:
                b=a
                while b<e and ('g',b) not in have and ('g',b) not in s.G.udt: b+=2
                if b-a>16 and not(b-a&1): r.append('U%X AS STRING * %d'%(a,b-a)); a=b
                else: r.append('U%X%%'%a); a+=2
        return r
    def render(s):
        O=s.O; O.mod=s.m; s.bodies={p.a:O.proc(p.a) for p in s.m['procs']}; s.main=O.proc(s.m['main'].a)
    def dims(s,p,b):
        """The stack layout shows which locals were declared with DIM: BC gives a slot to a variable when code for its
        first use is generated, and generates code when a basic block ends, or at CALL, GET, array DIM...  Variables out of
        that order, fixed strings and records had a DIM.  -> {address or array: declarations}"""
        G=s.G; O=s.O
        if p.main or p.static or G.result[p.a][1] is None: return {}
        x=G.result[p.a][0]; txt='\n'.join(b[1:]); known={}; arr={d for d in G.dims if d[0]=='l' and d[1]==p.a and G.elsize.get(d)}
        for q in re.findall(r'\b[A-Z]?L([0-9A-F]+)\b',re.sub(r'"[^"]*"','',txt)):
            l=('l',p.a,int(q,16)); known[l[2]]=s.size(l)+1&~1
        for d in arr: known[d[2]]=14+4*G.dims[d]
        def own(o):
            for a,n in known.items():
                if a>=o>a-n: return a
        unit=0; key={}; spl={}; ustart=[x.ins[0]] if x.ins else [0]; allrefs=set(); dimadr={}
        for z in x.ins:
            i=G.dis(z); n=G.syms.get(i.t) if i.op=='callf' else None; user=i.op=='call' or i.op=='callf' and (i.t in G.procs or i.t in G.ext)
            if x.inc[z] or user: 
                if ustart[-1]!=z: unit+=1; ustart.append(z)
            for o in i.o:
                if o[0]=='m' and o[3]==('bp',) and o[4]<0:
                    a=own(-o[4]); allrefs.update(-o[4]-q for q in range(0,4 if i.op=='lea' else max(2,o[1]),2))
                    if a is not None and a not in key: key[a]=(unit,1,z)
                    if a is None and (i.op=='mov' and i.o[0]==o or i.op=='lea') and -o[4] not in spl and ('l',p.a,-o[4]) not in x.temp and ('l',p.a,-o[4]) not in G.seltemps: spl[-o[4]]=(unit,2,z)
                    if i.op=='lea' and a is not None and ('l',p.a,a) in arr and a not in dimadr: dimadr[a]=z; key[a]=(unit,0,z)
            if i.op[0]=='j' or user or n in('B$GET3','B$GET4','B$DDIM','B$RDIM') or n and n[:4] in('B$RD','B$LN','B$IN'): unit+=1; ustart.append(i.end)
        forced={l[2] for l in list(G.fixed)+list(G.udt) if isinstance(l,tuple) and l[0]=='l' and l[1]==p.a and l not in G.dims}|set(G.cfg.get('dim',{}).get(p.a,()))
        S=sorted(known); C=[a for a in S if a not in forced and a in key]; C=[a for a in C if a in dimadr or all((a<b)==(key[a]<key[b]) for b in C if b in dimadr) and all(a>b or key[a]<k for b,k in spl.items())]; best={}      # longest increasing subsequence
        for k,a in enumerate(C):
            c=[z for q in C[:k] if key[q]<key[a] for z in best[q]]; mx=max(map(len,c)) if c else 0
            best[a]=[z+[a] for z in c if len(z)==mx][:64] or [[a]]
        best=dict(enumerate(z for v in best.values() for z in v))
        nat=set(max(best.values(),key=len)) if best else set(); r={}
        def place(a):
            q=place1(a); return ustart[key[a][0]] if a in key and not isinstance(q,tuple) and q>key[a][2] else q
        def place1(a):
            z=[k[0] for b,k in spl.items() if b>abs(a) and (a not in key or k<key[a])]
            if z: 
                u=ustart[min(z)]; q=place0(a); w=dimadr.get(q[2],0) if isinstance(q,tuple) else q
                return q if q and w<u else u
            return place0(a)
        def place0(a):
            nx=[q for q in S if q in nat and q>abs(a)]; pv=[q for q in S if q in nat and q<abs(a)]
            if not nx: return ustart[key[pv[-1]][0]+1] if pv and key[pv[-1]][0]+1<len(ustart) else x.ins[0] if not pv else ustart[key[a][0]] if a>0 else 0
            N=nx[0]
            if not pv: return x.ins[0]
            return ('l',p.a,N) if key[N][1]==0 else ustart[key[N][0]]
        def bad(a):
            q=place(a); q=dimadr.get(q[2],0) if isinstance(q,tuple) else q
            pv=[z for z in S if z in nat and z<a]
            return a in key and q>key[a][2] or pv and key[pv[-1]][2]>=q
        L=max(map(len,best.values())) if best else 0
        for c in best.values():
            if len(c)==L:
                old=nat; nat=set(c)
                if not any(bad(a) for a in S if a not in nat): break
                nat=old
        if any(bad(a) for a in S if a not in nat):      # everything up to some slot was declared at the start
            for z in [0]+S:
                c=[a for a in S if a>z]
                if all(a in key and a not in forced for a in c) and all(key[c[k]]<key[c[k+1]] for k in range(len(c)-1)): break
            n0=nat; nat=set(c)|{a for a in S if a<=z and a in dimadr}
            if any(bad(a) for a in S if a not in nat): nat=n0
        ds=[a for a in S if a not in nat]
        if G.cfg.get('dbg')==p.a: print('DIMS',S,known,key,forced,nat,dimadr,'SPL',spl)
        if not S: return {}
        lst=[]; o=0x14
        while o<=max(S):
            c=[z for z in S if z-known[z]+2<=o<=z]
            if c: lst.append(c[0]); o=c[0]+2
            else:
                if o not in allrefs and p.a not in G.cfg.get('nofill',()): lst.append(-o)
                o+=2
        for k,a in enumerate(lst):
            if a in nat: continue
            at=place(a)
            l=('l',p.a,a)
            r.setdefault(at,[]).append('U%X%%'%-a if a<0 else l if l not in arr else l)
        return r
    def maindims(s,m):
        """variables of the main program that got their address before their first use: they had a DIM.  {address: [variables]}"""
        G=s.G; p=m['main']; x=G.result[p.a][0]; key={}; r={}
        if G.result[p.a][1] is None or not x.ins: return r
        u=s.users({**s.bodies,p.a:s.main}); lo=m['data']+6; hi=min([z['data'] for z in G.mods if z['data']>m['data']]+[m['ft']])
        sh=[l[1] for l,ps in u.items() if lo<=l[1]<hi and ps!={p.a}]; lo=max([lo]+sh+[l[1]+1 for l in set(G.fixed)|set(G.udt) if isinstance(l,tuple) and l[0]=='g' and l not in G.dims and u.get(l)=={p.a} and l[1]<hi])
        V=sorted((l for l,ps in u.items() if ps=={p.a} and lo<=l[1]<hi and not G.isconst(m,l[1]) and l not in G.dims and l not in G.fixed and l not in G.udt),key=lambda l:l[1]); us=[x.ins[0]]
        for z in x.ins:
            i=G.dis(z); n=G.syms.get(i.t) if i.op=='callf' else None; user=i.op=='call' or i.op=='callf' and (i.t in G.procs or i.t in G.ext)
            if (x.inc[z] or user) and us[-1]!=z: us.append(z)
            l=G.irefs(p,z)
            if l:
                for v in V:
                    if v[1]<=l[1]<v[1]+s.size(v): key.setdefault(v,(z,us[-1]))
            if i.op[0]=='j' or user or n in('B$GET3','B$GET4','B$DDIM','B$RDIM') or n and n[:4] in('B$RD','B$LN','B$IN'): us.append(i.end)
        V=[v for v in V if v in key]; best={}
        for k,a in enumerate(V):
            c=[z for b in V[:k] if key[b]<key[a] for z in best[b]]; mx=max(map(len,c)) if c else 0
            best[a]=[z+[a] for z in c if len(z)==mx][:64] or [[a]]
        nx=lambda a,c:next((b for b in c if b[1]>a[1]),None)
        q=[c for z in best.values() for c in z if all(a in c or nx(a,c) and key[nx(a,c)][1]<=key[a][0] for a in V)]
        nat=max(q,key=len) if q else max((c for z in best.values() for c in z),key=len,default=[])
        for a in V:
            if a in nat: continue
            q=[b for b in nat if b[1]>a[1]]
            if q: r.setdefault(key[q[0]][1],[]).append(a)
        return r
    def text(s,only=None):
        """the module; with only=address just that procedure and the declarations"""
        O=s.O;G=s.G;m=s.m; O.mod=m; out=[]
        if not hasattr(s,'bodies'): s.render()
        bodies=s.bodies; main=s.main
        u=s.users({**bodies,m['main'].a:main}); lo,hi=m['data']+6,max([m2['data'] for m2 in G.mods]+[m['cn']])
        nx=[x['data'] for x in G.mods if x['data']>m['data']]; hi=min(nx+[m['ft']])
        G.dimd=set()
        shared=[l for l,ps in u.items() if lo<=l[1]<hi and (len(ps)>1 or (list(ps)[0]!=m['main'].a and not G.procs[list(ps)[0]].static)) and not G.isconst(m,l[1])]
        mv=[l[1] for l,ps in u.items() if ps=={m['main'].a} and lo<=l[1]<hi and l not in shared and not G.isconst(m,l[1])]
        stat=[l for l in shared if len(u[l])==1 and l[1]>=max(mv+[lo])] if mv or m is not G.mods[0] else []; shared=[l for l in shared if l not in stat]
        stat=sorted(l for l in stat if not shared or l[1]>max(x[1] for x in shared)); sl={}
        for l in stat:
            if l in G.dims and l not in G.static: G.descsize[l]=46
        for k,l in enumerate(stat):
            p=list(u[l])[0]; e=stat[k+1][1] if k+1<len(stat) else l[1]+(s.size(l)+1&~1); sl.setdefault(p,[]).extend(s.region(l[1],e,{l for l in u}))
        used=set(); 
        for u2 in G.udt.values(): used.add(u2)
        for t in G.recs:
            tn=lambda ty:{'%':'INTEGER','&':'LONG','!':'SINGLE','#':'DOUBLE','4':'LONG'}.get(ty) or 'STRING * %d'%ty
            out+=['TYPE '+t]+['  %s AS %s'%(f+('('+', '.join('%d TO %d'%z for z in ty[2])+')' if isinstance(ty,tuple) else ''),tn(ty[3] if isinstance(ty,tuple) else ty)) for f,o,ty in G.recs[t]]+['END TYPE']
        out+=G.cfg.get('head0',{}).get(m['name'],[])
        called=set()
        for p in m['procs']+[m['main']]:
            for z in G.linear(p):
                i=G.dis(z)
                if i.op=='callf' and (i.t in G.procs or i.t in G.ext): called.add(i.t)
        for a in sorted(called|({p.a for p in m['procs']} if m['name'] not in G.cfg.get('undecl',()) else set())): out.append(O.extdecl(a) if a in G.ext else O.header(G.procs[a],True))
        have={l for l in u}
        com=s.region(m['com'],m['com']+m['comlen'],have) if m['comlen'] else []
        for k in range(0,len(com),8): out.append('COMMON SHARED '+', '.join(com[k:k+8]))
        if shared:
            e=max(l[1]+s.size(l) for l in shared); d=s.region(lo,e,have); cur=[]
            def flush():
                for k in range(0,len(cur),8): out.append('DIM SHARED '+', '.join(cur[k:k+8]))
                cur.clear()
            for z in d:
                if z.endswith('()'):
                    flush(); k=[k for k,t in enumerate(main) if t.strip().startswith('REDIM '+z[:-1])]
                    if k and k[0]<60: out+=main[:k[0]]+[main[k[0]].replace('REDIM ','REDIM SHARED ',1)]; main=main[k[0]+1:]
                    else: out.append(('DIM SHARED ' if m is not G.mods[0] else '?? ')+z)
                else: cur.append(z)
            flush()
        dm=[l for l in sorted(x for x in set(G.fixed)|set(G.udt) if isinstance(x,tuple)) if l not in G.dims and l[0]=='g' and l not in shared and u.get(l)=={m['main'].a} and lo<=l[1]<hi and (not shared or l[1]>max(x[1] for x in shared))]
        if dm:
            a0=max([lo]+[x[1]+(s.size(x)+1&~1) for x in shared]); e=max(l[1]+(s.size(l)+1&~1) for l in dm[-1:])
            main=['  DIM '+z for z in s.region(a0,e,have)]+main
        out+=G.cfg.get('head',{}).get(m['name'],[])
        rs=set(); 
        def res(z):
            q=re.fullmatch(r'(\s*)RESTORE (\d+)',z)
            if not q: return z
            rs.add(int(q[2])-48); return '%sRESTORE D%d'%(q[1],int(q[2])-48)
        bodies={a:[res(z) for z in b] for a,b in bodies.items()}; main=[res(z) for z in main]
        a=G.dgs*16+m['ds']-2; k=0
        while struct.unpack_from('<H',G.im,a)[0]==48+k and G.im[a+2] not in(1,):
            z=G.im.index(b'\0',a+2); q=G.im[a+2:z].decode('cp437'); out.append(('D%d: '%k if k in rs else '')+'DATA'+q); a=z+1; k+=1
        # variables behind the last one that is used
        end=min([x['data'] for x in G.mods if x['data']>m['data']]+[m['ft']])-(6 if m['flags']&0x40 else 4); hi=lo-6+6
        if any(x['data']>m['data'] for x in G.mods): end=min(x['data'] for x in G.mods if x['data']>m['data'])
        for l in list(u)+shared+[l for l,n in G.refs.items() if l[0]=='g' and n>1]:
            if lo<=l[1]<end: hi=max(hi,l[1]+(s.size(l)+1&~1))
        tail=['DIM '+', '.join('U%X%%'%a for a in range(q,min(q+16,end),2)) for q in range(hi,end,16)] if end-hi<200 and not(len(G.mods)>1 and m is G.mods[-1]) else []
        if only is None or only==m['main'].a: out+=main+tail
        for p in m['procs']:
            if only is not None and p.a!=only: continue
            b=bodies[p.a]; d=[]
            if p.static:
                loc=[l for l in sorted(set(G.fixed)|set(G.udt)) if l not in G.dims and l[0]=='g' and l not in shared and u.get(l)=={p.a} and l[1]>=m['data']]
                d=['  DIM '+s.decl(l) for l in sorted(loc,key=lambda l:l[-1])]
            z=sl.get(p.a,[]); d+=['  STATIC '+', '.join(z[k:k+8]) for k in range(0,len(z),8)]
            out+=['']+b[:1]+d+b[1:]
        return out
def make(n):
    cfg=dict(qbcfg.CFG[n]); f=qblib.H+'/tools/fit_%s.json'%n
    if os.path.exists(f):
        for k,v in json.load(open(f)).items():
            d=dict(cfg.get(k,{})); d.update({int(a,16):[tuple(z) for z in x] for a,x in v.items()}); cfg[k]=d
    G=Gen(n,qbcfg.END[n],cfg); f=qblib.H+'/tools/flips_%s.json'%n
    if os.path.exists(f): G.flips.update({(k.split()[0],int(k.split()[1],16)):v for k,v in json.load(open(f)).items()})
    G.descsize={}; G.udt=dict(G.cfg.get('udt',{})); G.recs=G.cfg.get('recs',{}); G.recsize={u:r[-1][1]+({'%':2,'&':4,'!':4,'#':8}.get(r[-1][2]) or r[-1][2]) for u,r in G.recs.items()}; G.fixed=dict(G.cfg.get('fixed',{})); G.fldlog=collections.defaultdict(set)
    G.solve(); G.fixed.update({l:n for l,n in G.fixarr.items() if l in G.dims and l not in G.udt and n not in(2,4,8)}); O=Out(G); autorec(G,O); G.udt and G.solve(); layout(G,O); return G,O
RANKT={'%':1,'4':2,'&':2,'!':3,'#':4}
def autorec(G,O):
    """areas read or written as a block and also used by parts become records"""
    for m in G.mods:
        M=Mod(O,m); M.render()
    n=0; W={}; sub=lambda k,l:k[:-1]==l[:-1] and k not in G.dims and 0<=(k[-1]-l[-1] if l[0]=='g' else l[-1]-k[-1])<G.fixed[l]
    G.fixed={k:v for k,v in G.fixed.items() if isinstance(k,tuple)}
    inner={k for k in G.fixed for l in G.fixed if k!=l and G.fixed[k]<G.fixed[l] and k[0]!='p' and l[0]!='p' and l not in G.dims and sub(k,l)}
    for l,ln in sorted(G.fixed.items()):
        if l in G.udt or l in G.dims or l[0]=='p' or l in inner: continue
        q={}
        for k in list(G.refs)+list(G.types):
            if k[:-1]==l[:-1] and k[0]==l[0] and k not in G.dims:
                d=k[-1]-l[-1] if l[0]=='g' else l[-1]-k[-1]
                if 0<d<ln or d==0 and k in O.asnum: q[d]=G.types.get(k) or '%'
        for off,w in G.fldlog.get(l,()):
            if w!=ln: q[off]=w
        for k in inner:
            if sub(k,l): q[abs(k[-1]-l[-1])]=G.fixed[k]
        for k in G.static:
            if k[0]==l[0] and 0<=k[1]-l[1]<ln:
                E,bd=G.sarr[k[1]]; w=E
                for lo,hi in bd: w*=hi-lo+1
                q={o:z for o,z in q.items() if not k[1]-l[1]<=o<k[1]-l[1]+w}; q[k[1]-l[1]]=('arr',w,bd,G.types.get(('a',)+k) or {2:'%',4:'&',8:'#'}.get(E,'%'))
        if q: W[l]=q
    for k in inner: G.fixed.pop(k)
    rk=lambda z:9 if isinstance(z,int) else RANKT.get(z,0)
    big=collections.defaultdict(dict)       # areas of the same size get one type
    for l,q in W.items():
        for d,z in q.items():
            o=big[G.fixed[l]].get(d)
            if o is None or isinstance(z,tuple) or rk(z)>rk(o) and not isinstance(o,tuple): big[G.fixed[l]][d]=z
    for ln,q in big.items():
        u='R%d'%ln; f=[]; a=0; n+=1
        for d in sorted(q):
            t=q[d]; t='&' if t=='4' else t; w=t[1] if isinstance(t,tuple) else {'%':2,'&':4,'!':4,'#':8,'$':4}.get(t) or t
            if d<a: continue
            if d>a: f.append(('X%d'%a,a,d-a))
            f.append(('F%d'%d,d,t)); a=d+w
        if a<ln: f.append(('X%d'%a,a,ln-a))
        G.recs[u]=f; G.recsize[u]=ln
    for l in [l for l,ln in G.fixed.items() if ln in big and l not in G.dims and l[0]!='p']: G.udt[l]='R%d'%G.fixed.pop(l)
    for l,ln in sorted(G.fixed.items()):         # dynamic arrays of records
        if l not in G.dims or l in G.udt or not any(o for o,w in G.fldlog.get(l,())): continue
        u='RA%d'%ln; f=[]; a=0; n+=1; q={0:2}; q.update({o:w for o,w in G.fldlog[l] if w!=ln})
        for d in sorted(q):
            while d>a and d-a<8: f.append(('X%d'%a,a,'%')); a+=2
            if d>a: f.append(('X%d'%a,a,d-a))
            f.append(('F%d'%d,d,'%' if q[d]==2 else q[d])); a=d+q[d]
        while a<ln and ln-a<8: f.append(('X%d'%a,a,'%')); a+=2
        if a<ln: f.append(('X%d'%a,a,ln-a))
        G.recs[u]=f; G.recsize[u]=ln; G.udt[l]=u
    for l in [l for l in G.fixed if l in G.udt]: G.fixed.pop(l)
    for l,ln in [(l,ln) for l,ln in G.fixed.items() if l[0]=='p' and ln in big]: G.udt[l]='R%d'%ln; G.fixed.pop(l)
    if n: O.nm.clear(); O.let.clear()
def layout(G,O):
    for m in G.mods:
        M=Mod(O,m); M.render()
        for p in m['procs']+[m['main']]:
            d=M.dims(p,M.bodies[p.a]) if not p.main else M.maindims(m)
            if d:
                p.dimat=d; x=S(G,p)
                try: G.result[p.a]=(x,x.start(),None)
                except Exception as e: print('layout',p.name,e)
def wrap(t):
    """BC accepts lines of up to 255 characters"""
    r=[]
    for l in t.split('\n'):
        while len(l)>250:
            k=max(l.rfind(x,0,230) for x in(' AND ',' OR ')); 
            if k<0 or l[:k].count('"')&1: break
            r.append(l[:k+1]+'_'); l='      '+l[k+1:]
        r.append(l)
    return '\n'.join(r)
def final(G,m,t):
    # strings that were named constants: the pad byte behind such a string is the last letter of the next constant's name
    c=G.cfg.get('cstr',{}).get(m['name'],())
    if c:
        k=t.index('DECLARE '); l=[]
        for n,s in c:
            if n.endswith('$'):
                if '"%s"'%s not in t: print('cstr: no %r'%s)
                t=t.replace('"%s"'%s,n); l.append('CONST %s = "%s"\n'%(n,s))
            else: l.append('CONST %s = %s\n'%(n,s))
        t=t[:k]+''.join(l)+t[k:]
    for a,b in G.cfg.get('rx',()): t=re.sub(a,b,t)
    for a,b in G.cfg.get('edit',{}).get(m['name'],()):
        if t.count(a)!=1 and 'LOWNOTE' not in b: print('edit: %d hits for %r'%(t.count(a),a))
        t=t.replace(a,b)
    pe=G.cfg.get('pe',{})
    if pe:
        q=re.split(r'(?m)^(?=(?:SUB|FUNCTION) )',t)
        for k,z in enumerate(q):
            n=re.match(r'(?:SUB|FUNCTION) (\w+)|',z).group(1) if k else 'main '+m['name']
            for a,b in pe.get(n,()):
                z2=re.sub(a,b,z,flags=re.M)
                if z2==z and any(n==p.name for p in m['procs']): PEMISS.add((n,a))
                z=z2
            q[k]=z
        t=''.join(q)
    return wrap(t)
PEMISS=set()
if __name__=='__main__':
    G,O=make(sys.argv[1]); 
    for m in G.mods:
        if len(sys.argv)<3 or m['name']==sys.argv[2]: open(qblib.H+'/work/gen/%s/%s.BAS'%(sys.argv[1],m['name']),'w',encoding='cp437').write(final(G,m,'\n'.join(Mod(O,m).text())+'\n'))
    for x in sorted(PEMISS): print('pe: no hit',*x)
