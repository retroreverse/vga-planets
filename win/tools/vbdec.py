#!/usr/bin/env python3
"""vbdec.py EXE : VB 3.0 p-code decompiler. Emits statements with symbolic variables (see Names in vbemit.py for the final naming)."""
import sys,os,struct,re,collections; H=os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0,H)
import vbx3,vbmodel,vbform,pcdump,engine
W=vbx3.W; C=engine.C
SUF={1:'%',2:'&',3:'!',4:'#',5:'@',7:'$'}
TN={1:'Integer',2:'Long',3:'Single',4:'Double',5:'Currency',7:'String',0:'Variant'}
norm_={}
def norm(o):
    """skip the `mov ax,imm` aliases that only carry the type character"""
    if o in norm_: return norm_[o]
    a=o
    while C[a]==0xb8: a+=3
    norm_[o]=a; return a
# variable loads: handler -> (scope, type) ; type None = 4 byte (Long or String), 'a' address, 'v' variant address
LD={0x2a86:('G',1),0x2aa3:('G',None),0x2b50:('M',1),0x2b5b:('M',1),0x2b6c:('M',None),0x2bf3:('P',1),0x2c0d:('P',2),0x2c4d:('P',3),0x2ca5:('L',1),0x2cc4:('L',None),0x2cf0:('L',3),0x2d01:('L',4),0x2d21:('L',0),
 0x315b:('G','a'),0x316d:('G','a'),0x31b0:('M','a'),0x31c2:('M','a'),0x31cf:('M','r'),0x3180:('G','r'),0x317d:('G','r'),0x3200:('L','a'),0x320f:('L','v'),0x3237:('L',7),0x324e:('G','f'),0x2bc1:('M',0),0x3275:('L','f'),0x328b:('G','F'),0x32a1:('M','F'),0x32b2:('L','F'),
 0x4a6e:('O','o'),0x4aa7:('O','g'),0x4a7f:('L','o'),0x4ba3:('O','d')}
ST={0x2d55:('G',1),0x2d6f:('G',2),0x2de6:('G','U'),0x2dfb:('G',7),0x2e6b:('M',7),0x2ecc:('M',1),0x2e8e:('M',0),0x2ee5:('M',2),0x2f3b:('L',1),0x2f4b:('L',2),0x2f77:('L',3),0x2f8a:('L',4),0x2f9d:('L',7),0x2fb1:('L','U'),0x2fd4:('L',0),
 0x30a5:('P',1),0x30bf:('P',2),0x30ff:('P',3),0x3139:('L',7),0x32c8:('G','F'),0x32de:('M','F'),0x32ef:('L','F'),0x4c14:('O','d')}
ALD={0x55:('L',1),0x6a:('G',1),0x7e:('M',1),0x129:('G',None),0x13d:('M',None),0x439:('M','r'),0x425:('G','r'),0x410:('L','r'),0x4c0:('M','f'),0x50f:('G','F'),0x523:('M','F'),0x6e8:('L','a'),0x709:('G','a'),0x729:('M','a'),0x77a:('M','x')}
AST={0xb7:('L',1),0xcc:('G',1),0xe0:('M',1),0x1e9:('G',2),0x1fd:('M',2),0x495:('M',7),0x481:('G',7),0x572:('G','F'),0x586:('M','F')}
FLD={0x6bd2:1,0x6bf1:None,0x6ce6:'a',0x70b8:'f',0x70d5:'F'}; FST={0x6d00:1,0x6d1c:2,0x70ee:'F'}
# conversions: handler -> (from,to)
CV={0x0e7b:(1,2),0x0ec5:(2,1),0x0f67:(3,1),0x110e:(5,1),0x1050:(0,1),0x0f7b:(3,2),0x1125:(5,2),0x1060:(0,2),0x0e8b:(1,3),0x0ed9:(2,3),0x1139:(5,3),0x106d:(0,3),0x0e9d:(1,5),0x0eed:(2,5),0x0efd:(3,5),0x10d7:(0,5),0x10a3:(0,7),0x0eb0:(1,0),0x0f1c:(2,0),0x10f1:(3,0),0x1102:(4,0),0x1156:(5,0),0x11c3:(7,0)}
BIN={0xa3:'+',0xf7:'-',0xf0:'*',0xa5:'/',0xe0:'\\',0xef:'Mod',0xf6:'^',0xa6:'=',0xf1:'<>',0xe3:'<',0xdf:'>',0xe2:'<=',0xde:'>=',0xa4:'And',0xf5:'Or',0xfa:'Xor',0xa7:'Eqv',0xe1:'Imp',0x132:'&',0x12a:'Like'}
def optype(o):
    """operand type of an arithmetic/comparison handler, from its address range"""
    if o in(0x3918,): return 1
    if o in(0x3924,0x393e): return 2
    if 0x38c0<=o<0x3a24: return 1
    if 0x3a24<=o<0x3b6e: return 2
    if 0x3b6e<=o<0x3c86: return 3
    if 0x3c86<=o<0x3d40: return 5
    if 0x3d40<=o<0x3f00: return 7
    return 0
# functions: id -> (name, argc, argtypes, result, dollar form)
FN={0xac:('Chr',1,[1],7,1),0xd5:('Str',1,[None],7,1),0xb8:('Hex',1,[None],7,1),0xc8:('Oct',1,[None],7,1),0xd3:('Space',1,[2],7,1),0xd6:('String',2,[2,None],7,1),0xc1:('Left',2,[7,2],7,1),0xcc:('Right',2,[7,2],7,1),0xc6:('Mid',2,[7,2],7,1),0xc7:('Mid',3,[7,2,2],7,1),
 0xdc:('UCase',1,[7],7,1),0xbf:('LCase',1,[7],7,1),0x134:('Trim',1,[7],7,1),0xc0:('LTrim',1,[7],7,1),0xcf:('RTrim',1,[7],7,1),0xaf:('Date',0,[],7,1),0xd8:('Time',0,[],7,1),0x106:('Format',2,[0,7],7,1),0x105:('Format',1,[0],7,1),0xad:('Command',0,[],7,1),0xb0:('Environ',1,[None],7,1),0x118:('Error',0,[],7,1),0x119:('Error',1,[1],7,1),
 0x103:('Dir',0,[],7,1),0x104:('Dir',1,[7],7,1),0x14b:('Dir',2,[7,1],7,1),0x101:('CurDir',0,[],7,1),0x102:('CurDir',1,[7],7,1),
 0xa9:('Asc',1,[7],1,0),0xdd:('Val',1,[7],3,0),0xba:('InStr',2,[0,0],0,0),0xbb:('InStr',3,[2,0,0],0,0),0x139:('InStr',4,[2,0,0,1],0,0),0x137:('StrComp',2,[0,0],0,0),0x138:('StrComp',3,[0,0,1],0,0),
 0xa8:('Abs',1,['='],'=',0),0xd1:('Sgn',1,[None],1,0),0xbc:('Int',1,['='],'=',0),0xb6:('Fix',1,['='],'=',0),0xd4:('Sqr',1,[3],3,0),0xd2:('Sin',1,[3],3,0),0xae:('Cos',1,[3],3,0),0xd7:('Tan',1,[3],3,0),0xaa:('Atn',1,[3],3,0),0xb4:('Exp',1,[3],3,0),0xc5:('Log',1,[3],3,0),
 0xcd:('Rnd',0,[],3,0),0xce:('Rnd',1,[3],3,0),0xd9:('Timer',0,[],3,0),0x115:('Now',0,[],0,0),0x141:('Date',0,[],0,0),0x142:('Time',0,[],0,0),0x111:('Year',1,[0],0,0),0x10f:('Month',1,[0],0,0),0x10e:('Day',1,[0],0,0),0x112:('Hour',1,[0],0,0),0x113:('Minute',1,[0],0,0),0x114:('Second',1,[0],0,0),0x110:('Weekday',1,[0],0,0),
 0x108:('DateSerial',3,[1,1,1],0,0),0x10c:('TimeSerial',3,[1,1,1],0,0),0x109:('DateValue',1,[7],0,0),0x10d:('TimeValue',1,[7],0,0),0x130:('IsNumeric',1,[0],1,0),0x12f:('IsNull',1,[0],1,0),0x12e:('IsEmpty',1,[0],1,0),0x13e:('IsDate',1,[0],1,0),0x131:('VarType',1,[0],1,0),
 0xb3:('Err',0,[],1,0),0xb2:('Erl',0,[],2,0),0x128:('DoEvents',0,[],1,0),0x120:('Shell',1,[7],1,0),0x121:('Shell',2,[7,1],1,0),0xca:('QBColor',1,[1],2,0),0xcb:('RGB',3,[1,1,1],2,0),
 0xb7:('FreeFile',0,[],1,0),0xb1:('EOF',1,[1],1,0),0xc4:('LOF',1,[1],2,0),0xc3:('Loc',1,[1],2,0),0xd0:('Seek',1,[1],2,0),0x14e:('FileLen',1,[7],2,0),0x14d:('FileDateTime',1,[7],0,0),0x14f:('GetAttr',1,[7],1,0),0xb9:('Input',2,[2,1],7,1)}
CVF={1:'CInt',2:'CLng',3:'CSng',4:'CDbl',5:'CCur',7:'CStr',6:'CVar'}
S0={0x8e:0}  # placeholder
METH={0:('PrintForm',),2:('AddItem',),3:('RemoveItem',),4:('Refresh',),0xa:('SetText',),0xc:('Clear',),0xf:('Show',),0x10:('Hide',),0x11:('EndDoc',),0x12:('NewPage',),0x13:('SetFocus',),0x14:('Drag',),0x15:('Move',),0x16:('ZOrder',),1:('LinkSend',),5:('LinkPoke',),6:('LinkRequest',),7:('LinkExecute',),8:('GetText',)}
LIB={0x8043:'LoadPicture',0x805d:'IIf',0x805e:'DateAdd',0x805f:'DateDiff',0x8060:'DatePart',0x8050:'Choose',0x8051:'Switch',0x44:'SavePicture'}
class Var:
    """symbol; votes = inferred types, sufs = type characters used, refs = first use order"""
    def __init__(s,key,scope): s.key=key; s.scope=scope; s.votes=collections.Counter(); s.sufs=collections.Counter(); s.arr=None; s.udt=None; s.uses=[]; s.name=None; s.obj=None; s.fixed=None; s.ops={}
class X:
    """expression node: text with embedded symbol marks, type, variable (for type votes)"""
    __slots__=('t','y','v','m','f')
    def __init__(s,t,y=0,v=None,m=None,f=None): s.t=t; s.y=y; s.v=v; s.m=m; s.f=f
class Unk(Exception): pass
def dbl(b):
    v=struct.unpack('<d',b)[0]; r=repr(v)
    if r.endswith('.0'): r=r[:-2]
    if r.startswith('0.'): r=r[1:]
    if 'e' in r:
        m,x=r.split('e'); r=f'{m}E{x}' if x[0]=='-' else f'{m}E+{x.lstrip("+")}'
    return r
class Dec:
    def __init__(s,path):
        s.e=vbx3.Exe(path); s.vars={}; s.vl=[]; s.calls=collections.defaultdict(list); s.err=collections.Counter(); s.errs=[]; s.descops={}; s.refops={}; s.formmods={}; s.descown={}; s.refown={}; s.lowop={}; s.ext={}; s.use={}
        s.cm=vbform.CM(); s.types(); s.latenames(); s.syms()
    # --- tables
    def types(s):
        """type numbers of control classes and forms (resource 1)"""
        x=s.e.R[(10,1)]; s.cls={}; s.formt={}; s.sys={}; o=0
        i=x.index(b'\0',6)+1; i+=4 if 0 else 0
        s.exe=x[6:x.index(b'\0',6)].decode()
        # title
        o=x.index(b'\0',6)+1; o+=5; o=x.index(b'\0',o-0); 
        a=0; s.vbx=[]; s.forms=[]
        for m in re.finditer(rb'([CF])(.)(.)(.)(..)\xff\x01',x,re.S):
            j=m.end(); n=m[2][0]-1; q=m.end()+(5 if m[1]==b'C' else 3)
            if m[1]==b'C':
                k=re.match(rb'\xff\x01...([\w.]+)\0',x[j-2:],re.S) or re.match(rb'.....([\w.]+)\0',x[j:j+40],re.S)
                if k: s.vbx.append(k[1].decode())
            elif m[4]==b'\x80' and x[q+n:q+n+1]==b'\0': s.forms.append((m[3][0],W(m[5],0),x[q:q+n].decode('latin1')))
        # control classes: X num 0 0 type arraytype b w -, custom: + name; built in: n symbols[n] members[n]
        o=max([m.end() for m in re.finditer(rb'[CF]...{3}\xff\x01',x,re.S)] or [0]); s.xsym=[]
        o=x.index(b'X\0\0\0',o)
        while x[o:o+1]==b'X':
            n,a,b=x[o+1],W(x,o+4),W(x,o+6)
            if n==0xff:
                k=x[o+11]; nm=x[o+12:o+12+k-0].split(b'\0')[0].decode(); s.cls[a]=(nm,0); s.cls[b]=(nm,1); o=x.index(b'\0',o+12)+1
                c=nm
            else:
                nm={0xd:'Form',0x14:'MDIForm',0x24:'Data'}.get(n)
                if b==0x1ff: s.cls.setdefault(a,(nm or '?%x'%n,0))
                else: s.cls[a]=(n,0); s.cls[b]=(n,1)
                c=n; o+=11
            k=W(x,o); s.xsym+=[(c,W(x,o+2+2*q),W(x,o+2+2*k+2*q)) for q in range(k)]; o+=2+4*k
        assert x[o]==0,hex(o)
    def latenames(s):
        x=s.e.R[(10,1)]; s.late={}
        for k,ft,f in s.forms:
            j=x.index(f.encode('latin1')+b'\0')+len(f)+1; n=W(x,j); fn=s.e.forms[k]
            for q in range(n):
                a,b=W(x,j+2+2*q),W(x,j+2+2*n+2*q)
                if b<len(fn): s.late.setdefault(a,fn[b])
        for c,a,b in s.xsym:
            if c in s.cm and b<len(s.cm[c]['props']): s.late.setdefault(a,s.cm[c]['props'][b][0])
        s.late.pop(None,None)
    def syms(s):
        r=s.e.r2; s.base={}; s.size={}
        for m in s.e.mods:
            h=[a for a in range(8,len(r)-12) if W(r,a)==m.o and W(r,a+2)>=0x10 and W(r,a+6)==0x1e and W(r,a+4)==0]
            if m.o==0x88: h=[a for a in range(0x50,0x60,2) if W(r,a)==0x88]
            if len(h)>1: h=[a for a in h if a%1==0][:1]
            if h: s.base[m.o]=h[0]+4; s.size[m.o]=W(r,h[0]+2)
        s.gb=s.base[0x88]+8; s.base[0x88]=s.gb
        s.mod={m.o:m for m in s.e.mods}
        # external procedures (Declare): record in the tables with w10 == w11 = module
        for ti,n in enumerate(s.e.tabs):
            x=s.e.S[n]
            for t,a in getattr(s.e,'skip',[]):
                if t==ti and a+0x38<=len(x):
                    w=[W(x,a+2*i) for i in range(28)]
                    if w[7]&0xff==0xc and w[10]==w[11] and (a|ti<<1) not in s.ext: s.ext[a|ti<<1]=dict(w=w,name=w[2])
        # modules with procedures <-> p-code segments, in order
        own=collections.defaultdict(list)
        for p in s.e.procs.values(): own[p.w[10]].append(p)
        s.mprocs={k:sorted(v,key=lambda p:p.start) for k,v in own.items()}
        s.segof={}; cs=list(s.e.codes)
        for m in s.e.mods:
            if m.o in own: s.segof[m.o]=cs.pop(0)
    def d(s,op,k=0): return W(s.e.r2,s.b+op+k)
    def ds(s,op,k=0): v=s.d(op,k); return v-65536 if v>32767 else v
    def var(s,sc,op,y,hi=0,arr=False):
        if sc in('L','P'): 
            off=s.ds(op); key=('L',s.p.o,op); s.locs[op]=off; s.lowop[s.m]=min(op,s.lowop.get(s.m,op))
        elif sc=='M': key=('M',s.m,op)
        elif sc=='G': key=('G',s.d(op))
        v=s.vars.get(key)
        if not v: v=s.vars[key]=Var(key,sc); v.id=len(s.vl); s.vl.append(v); v.off=s.ds(op) if sc in 'LP' else op
        if arr: v.arr=max(v.arr or 0,arr)
        v.ops.setdefault(s.m,{}).setdefault(op,s.p.o); s.use.setdefault((s.m,op),(s.p.o,s.laddr,s.a))
        v.sufs[hi if hi in SUF else 0]+=1
        if y in SUF or y==0: v.votes[y]+=1
        return v
    def ref(s,v,hi=0): return f'\x01{v.id}{SUF.get(hi,"")}\x02'
    # --- objects
    def desc(s,op,glob=False):
        b=s.gb+s.d(op) if glob else s.b+op-2
        r=s.e.r2; s.descops.setdefault(s.m,{}).setdefault(op,'c'); s.descown.setdefault((s.m,op),s.p.o); s.use.setdefault((s.m,op),(s.p.o,s.laddr,s.a)); return [W(r,b+2*i) for i in range(4)]
    def ty(s,x,t):
        """consumer wants type t: vote for the variable behind an ambiguous 4-byte load"""
        if x.y is None and t in(2,7):
            x.y=t
            if x.v is not None: x.v.votes[t]+=1
        return x
    def pop(s,t='-'):
        if not s.st: raise Unk('empty stack')
        x=s.st.pop()
        if t!='-' and t is not None: s.ty(x,t)
        return x
    def args(s,n):
        a=[s.pop() for _ in range(n)]; return a[::-1]
    def proc(s,p,m):
        s.p=p; s.m=m; s.b=s.base[m]; s.locs={}; x=s.e.S[s.segof[m]]; end=p.w[14]+6
        s.out=[]; s.st=[]; s.cur=''; s.ind=0; s.lab=set(); L=[]; s.line=[]; s.addr=p.start; s.tgt=set()
        s.x=x; a=p.start; s.skip=0
        while a<end:
            o=W(x,a); 
            # On x GoTo/GoSub inline jump table
            if pcdump.oid(o)[0] in(0x50,0x51) and pcdump.oid(o)[1]==0: 
                n=W(x,a+2)//2; T=[W(x,a+4+2*i) for i in range(n)]; s.tgt|=set(T); y=s.pop(); s.say(f'On {y.t} '+('GoTo ' if pcdump.oid(o)[0]==0x51 else 'GoSub ')+', '.join('L_%x'%t for t in T)); a+=4+2*n; continue
            t=next(pcdump.dec(x,a,end)); ad,o,i,h,ar=t; s.i=i; s.a=a
            if i is None: raise Unk('desync %x'%a)
            a+=(4+ar[0]) if i==0xed else 2+2*len(ar); s.next=a
            try: s.op(o,i,h,ar)
            except Unk as e: raise Unk(f'{e} @{s.segof[m]}:{ad:04x} op {o:04x} id {i:03x}/{h} {ar} st={[q.t for q in s.st][-4:]}')
        s.flush(); return s.out
    def flush(s):
        if s.line or s.lblonly: s.out.append((s.ind,s.laddr,list(s.line)))
        s.line=[]; s.lblonly=False
    lblonly=False; bos=-1
    def say(s,t): s.line.append(t)
    def pfx(s,t): s.line.append(('pfx',t))
    IDW={0x494b:0,0x4948:1,0x4945:2,0x4942:3,0x4935:4,0x4932:5,0x492f:6,0x492c:7,0x491f:8,0x491c:9,0x4919:10,0x4906:12,0x4903:13,0x48fd:15,0x48e7:18,0x48d4:21,0x48ed:24}
    def op(s,o,i,h,ar):
        n=norm(o); P=s.st.append
        if i in(0,1): 
            s.flush(); s.ind=ar[0] if i==1 else h if 0 else s.indent(o,h); s.laddr=s.a; s.bos=s.next; return
        if i in(4,5) and s.bos==s.a: s.flush(); s.out.append((0,s.a,[]))   # blank or comment line in front of a label
        if i==4: s.flush(); s.laddr=s.a; s.ind=0; s.line.append(('lab',s.a,ar[1])); return
        if i==5: s.flush(); s.laddr=s.a; s.ind=0; s.line.append(('lab',s.a,ar[1])); s.line.append(('cm',ar[2])); return   # label with a comment behind it
        if i==6: s.line.append(':'); return
        if i in(8,9): return
        if i==0x39: s.say('End '+('Function' if s.p.w[6]&0xff==2 else 'Sub')); return
        if i==0x3d: s.say('Exit '+('Function' if s.p.w[6]&0xff==2 else 'Sub')); return
        # loads / stores
        if i==0xb: return s.load(o,n,h,ar)
        if i==0xc: return s.store(o,n,h,ar)
        if i==0xe:
            cnt,sl=ar[0],ar[1]
            if n in(0x62a7,): s.refops.setdefault(s.m,{}).setdefault(sl,s.d(sl)); s.refown.setdefault((s.m,sl),s.p.o); s.use.setdefault((s.m,sl),(s.p.o,s.laddr,s.a)); return s.call(cnt,s.d(sl),h,True)
            if n==0x77a:
                nd=(cnt&0x7fff)//2; q=s.args(2*nd); it=[]
                for k in range(nd):
                    lb,ub=q[2*k],q[2*k+1]; s.ty(ub,1); it.append(ub.t if lb.f=='lb' else f'{lb.t} To {ub.t}')
                sc,op=s.arrs(sl); v=s.var(sc,op,None,0,nd or -1); return P(X(s.ref(v,0)+('('+', '.join(it)+')' if it else '' if cnt&0x8000 else '()'),None,v,f='arr'))
            ix=s.args(cnt)
            for q in ix: s.ty(q,1)
            ix=', '.join(q.t for q in ix)
            if n in(0x4ca8,0x4d51): 
                nm,cl=s.ctl(s.desc(sl)); q=X(f'{nm}({ix})','o',m=cl)
                if n==0x4d51: q.y=s.ptype(cl,None)
                return P(q)
            if n not in ALD: raise Unk('array load')
            sc,y=ALD[n]
            v=s.var(sc,sl,y,h,cnt); return P(X(f'{s.ref(v,h)}({ix})',7 if y in('F','f') else y,v,f='f' if y=='f' else None))
        if i==0xf:
            cnt,sl=ar[0],ar[1]; ix=s.args(cnt); 
            for q in ix: s.ty(q,1)
            ix=', '.join(q.t for q in ix)
            if n==0x4cfd: nm,cl=s.ctl(s.desc(sl)); y=s.pop(s.ptype(cl,None)); return s.say(f'{nm}({ix}) = {y.t}')
            if n not in AST: raise Unk('array store')
            sc,t=AST[n]; v=s.var(sc,sl,t,h,cnt); y=s.pop(7 if t=='F' else t); return s.say(f'{s.ref(v,h)}({ix}) = {y.t}')
        if i in(0x11,0x12): return s.prop(o,n,i,h,ar)
        if i in(0x13,0x14): return s.iprop(o,n,i,h,ar)
        # literals
        if i==0xe4: return P(X(str(h),3 if 0x3788<=o<=0x37dc else 1))
        if i==0xe5: v=ar[0]; return P(X(str(v),1))
        if i==0xe6: v=ar[0]|ar[1]<<16; return P(X(str(v)+('&' if v<=32767 else ''),2))
        if i==0xe7: return P(X('&H%X'%ar[0],1))
        if i==0xe8: return P(X('&H%X&'%(ar[0]|ar[1]<<16),2))
        if i==0xe9: return P(X('&O%o'%ar[0],1))
        if i==0xea: return P(X('&O%o&'%(ar[0]|ar[1]<<16),2))
        if i==0xeb: v=struct.unpack('<f',struct.pack('<2H',*ar))[0]; return P(X(('%.7g'%v).replace('0.','.',1) if v<1 else '%.7g'%v,3,f='!'))
        if i==0xec: return P(X(dbl(struct.pack('<4H',*ar)),4))
        if i==0x107: v=struct.unpack('<q',struct.pack('<4H',*ar))[0]/10000; return P(X('%g@'%v,5))
        if i==0xed: return P(X('"'+ar[2].decode('cp1252',errors='replace').replace('"','""')+'"',7))
        if i==0x12c: return P(X('True',1))
        if i==0x12b: return P(X('False',1))
        if i==0x12d: return P(X('Null',0))
        # operators
        if i in BIN:
            t=optype(o); b=s.pop(t); a=s.pop(t); 
            if i in(0x132,0x12a): r=0 if i==0x132 else 0
            elif i in(0xa6,0xf1,0xe3,0xdf,0xe2,0xde): r=1
            elif t==1 and i==0xa5: r=3
            else: r=t
            if i==0x132: t=0
            return P(X(f'{a.t} {BIN[i]} {b.t}',r if i not in(0xa6,0xf1,0xe3,0xdf,0xe2,0xde) else (0 if t==0 else 1)))
        if i==0xf4: t=optype(o) if o<0x3f00 else 0; a=s.pop(t); return P(X('Not '+a.t,t))
        if i==0xf9: t=optype(o) if o<0x3f00 else 0; a=s.pop(t); return P(X('-'+a.t,t))
        if i==0xee: a=s.st[-1]; a.t='('+a.t+')'; return
        if i==0xab:
            if h==38: 
                a=s.st[-1]; a.t=a.t.replace('$','',1) if not a.f else a.f; a.y=0; return
            a=s.pop(); return P(X(f'{CVF[h]}({a.t})',h if h!=6 else 0))
        if i==0x6a: return s.conv(o,ar)
        if i in FN:
            nm,k,at,r,dl=FN[i]; a=s.args(k); base=nm
            if i==0xb9: t=f'{nm}$({a[0].t}, {a[1].t})'
            else:
                for q,z in zip(a,at): 
                    if z=='=': z=optype(o) if o not in(0x3a24,0x3a27) else None
                    s.ty(q,z)
                t=nm+('$' if dl else '')+(f'({", ".join(q.t for q in a)})' if a else '')
            if i==0x128: t='DoEvents()'
            q=X(t,(optype(o) if o<0x3f00 else 0) if r=='=' else r)
            if dl: q.f=t.replace(nm+'$',nm,1)
            return P(q)
        if i==0xc2: a=s.pop(7 if ar[0]==0xa07 else None); return P(X(f'Len({a.t})',2))
        if i in(0x11e,0xf2): return P(X('',7,f='miss'))
        if i in(0x124,0x125): a=s.args(3 if i==0x124 else 5); return P(X('InputBox$('+s.jn(a)+')',7,f='InputBox('+s.jn(a)+')'))
        if i==0x127: a=s.args(3); return P(X('MsgBox('+s.jn(a)+')',1))
        if i==0x126: a=s.args(3); return s.say('MsgBox '+s.jn(a))
        # assignments of special targets, statements
        S={0x9d:'Time$ = {0}',0x7d:'Date$ = {0}',0xfe:'Err = {0}',0x7f:'Error {0}',0x123:'AppActivate {0}',0x97:'Randomize {0}',0xff:'Load {0}',0x100:'Unload {0}',0x83:'Kill {0}',0x8c:'MkDir {0}',0x9a:'RmDir {0}',0x79:'ChDir {0}',0xfd:'ChDrive {0}'}
        if i in S: a=s.pop(7 if i not in(0xfe,0x7f,0x97) else None); return s.say(S[i].format(a.t))
        Z={0x96:'Randomize',0x11f:'Beep',0x129:'DoEvents',0x37:'End',0x57:'Stop',0x54:'Resume Next',0x52:'Resume',0x55:'Return',0x99:'Reset'}
        if i in Z: return s.say(Z[i])
        if i==0x122: a=s.args(2); return s.say('SendKeys '+s.jn(a))
        if i in(0x8b,0x8a):
            tv=s.pop(7); v=s.pop(7); a=s.args(2 if i==0x8b else 1); return s.say(f'Mid$({tv.t}, {s.jn(a)}) = {v.t}')
        if i==0x89: b=s.pop(7); a=s.pop(7); return s.say(f'LSet {b.t} = {a.t}')
        if i==0x9b: b=s.pop(7); a=s.pop(7); return s.say(f'RSet {b.t} = {a.t}')
        if i==0x133:
            tv=s.pop(); a=s.pop()
            if tv.v is not None and tv.v.scope=='G' and W(s.e.r2,s.gb+tv.v.key[1]-2)&0xfe00==0x8000: tv=X(s.sysobj(W(s.e.r2,s.gb+tv.v.key[1]-2),0)[0],'o')   # Set frmX = Nothing
            return s.say(f'Set {tv.t} = {a.t}')
        if i==0x145: return P(X('Nothing','o'))
        if i==0x146: return P(X('New '+s.ctl(s.desc(ar[0]))[0],'o'))
        if i==0x147: return P(X('Me','o',m='Form'))
        if i==0xf8: a=s.pop(); return P(X(f'TypeOf {a.t} Is {s.clname(ar[0])}',1))
        if i==0x13c: b=s.pop(); a=s.pop(); return P(X(f'{a.t} Is {b.t}',1))
        if i==0x14c: a=s.args(2); return s.say(f'FileCopy {a[0].t}, {a[1].t}')
        if i==0x150: a=s.args(2); return s.say(f'SetAttr {a[0].t}, {a[1].t}')
        if i==0x8d: a=s.args(2); return s.say(f'Name {a[0].t} As {a[1].t}')
        if i==0x4f: 
            t=ar[0]; return s.say('On Error '+('Resume Next' if t==0xfffe else 'GoTo 0' if t==0xffff else 'GoTo '+s.lbl(t)))
        if i==0x53: return s.say('Resume '+s.lbl(ar[0]))
        if i==0x48: a=s.pop(); return s.say(f'If {a.t} GoTo {s.lbl(ar[0])}')
        if i==0x43: return s.say('GoTo '+s.lbl(ar[0]))
        if i==0x41: return s.say('GoSub '+s.lbl(ar[0]))
        # control flow
        if i==0x45: a=s.pop({0x34e2:2}.get(o)); s.pfx(f'If {a.t} Then'); return
        if i==0x46: a=s.pop({0x34e2:2}.get(o)); s.pfx(f'If {a.t} Then'); s.say(s.lbl(ar[0])); return
        if i==0x49: a=s.pop({0x34df:2}.get(o)); return s.say(f'If {a.t} Then')
        if i==0x36: a=s.pop(); return s.say(f'ElseIf {a.t} Then')
        if i==0x32: 
            if s.line: s.pfx('Else'); return
            return s.say('Else')
        if i==0x35: s.pfx('Else'); return
        if i==0x33: return s.say(s.lbl(ar[0]))
        if i==0x38: return s.say('End If')
        if i==0x6b: return s.six(o,ar)
        if i==0x6c: return s.meth(o,ar)
        if i==0x56: a=s.pop({0xd09:1}.get(o)); s.selt={0xd09:1,0xcff:0,0xcf8:3,0xcc8:0}.get(o); s.items=[]; 
        if i==0x56:
            if o==0xcff: s.ty(a,a.y); s.selx=a
            return s.say(f'Select Case {a.t}')
        if i==0x25: return s.say('Case Else')
        if i==0x3a: return s.say('End Select')
        R={0x26:'',0x28:'Is = ',0x29:'Is < ',0x2a:'Is > ',0x2b:'Is <= ',0x2c:'Is >= ',0x2d:'Is <> '}
        if i in R: a=s.pop(7 if 0x3d40<o<0x3f00 else 2 if 0x3a24<=o<0x3b6e else None); return s.case(R[i]+a.t)
        if i==0x27: b=s.pop(); a=s.pop(); return s.case(f'{a.t} To {b.t}')
        if i==0x31: a=s.pop(); return s.say(f'Do While {a.t}')
        if i==0x30: a=s.pop(); return s.say(f'Do Until {a.t}')
        if i==0x2f: return s.say('Do')
        if i==0x4a: return s.say('Loop')
        if i==0x4c: a=s.pop(); return s.say(f'Loop While {a.t}')
        if i==0x4b: a=s.pop(); return s.say(f'Loop Until {a.t}')
        if i==0x3b: return s.say('Exit Do')
        if i==0x3c: return s.say('Exit For')
        if i==0x5a: a=s.pop(); return s.say(f'While {a.t}')
        if i==0x59: return s.say('Wend')
        if i in(0x3e,0x3f):
            ft={0x1a7e:1,0x1a8f:1,0x1aa6:2,0x1aae:2,0x1ac8:3,0x1ace:3,0x1b37:0,0x1b3e:0}.get(o)
            if ft is None: raise Unk('for type')
            st=s.pop(ft) if i==0x3f else None; b=s.pop(ft); a=s.pop(ft); v=s.pop()
            if v.v: v.v.votes[ft]+=2
            return s.say(f'For {v.t} = {a.t} To {b.t}'+(f' Step {st.t}' if st else ''))
        if i in(0x4e,0x4d):
            v=s.pop()
            if i==0x4d: return s.say('Next')
            if s.line and isinstance(s.line[-1],str) and s.line[-1].startswith('Next '): s.line[-1]+=', '+v.t; return
            return s.say('Next '+v.t)
        if i in(0x23,0x24): 
            return s.call(ar[0],ar[1],0,False,i==0x23)
        if i==0x20: s.st[-1].t='ByVal '+s.st[-1].t; return
        if i==0x11a: 
            a=s.args(ar[1]); a=[q for q in a if q.f!='miss']; nm=LIB.get(ar[0],'?lib%x'%ar[0]); t=f'{nm}({s.jn(a)})'
            if ar[0]&0x8000: return P(X(t,0,m='pic'))
            s.st.append(X(f'{nm} {s.jn(a)}','stmt')); return
        return s.io(o,i,h,ar)
    def indent(s,o,h): return h
    def jn(s,a):
        a=list(a)
        while a and a[-1].f=='miss': a.pop()
        return ', '.join(q.t for q in a)
    def lbl(s,t): s.tgt.add(t); return 'L_%x'%t
    def case(s,t): s.items.append(t)
    def six(s,o,ar):
        if o==0x1f3e: s.items=[]; return
        if o in(0x4ffc,0x4fa6): return
        if o==0x0dea: return   # start of a library-call argument block
        if o==0x6819: s.npad=ar[0]; return
        if o in(0x6ad5,0x6a63,0x67ea,0x199d,0x1094,0x6ac5,0x6b1b,0x6aab): return   # by-reference temporaries
        raise Unk('6b')
    def conv(s,o,ar):
        if o in CV:
            f,t=CV[o]; a=s.pop()
            if f==3 and a.y==4: pass
            s.ty(a,f); q=X(a.t,t,None,a.m,a.f); s.st.append(q); return
        if o==0x0f2e: a=s.pop(); s.st.append(X(a.t,3,None,a.m)); return
        if o==0x0f49: a=s.pop(); s.st.append(X(a.t,3,None,a.m)); return
        if o==0x1972 and s.st and s.st[-1].f=='b': s.st[-1].f=None; s.st[-1].y=7; return   # the by-reference parameter is a String
        if o in(0x67a8,0x1972,0x67b1,0x4fc3,0x5170,0x4bc0,0x6823,0x2130): return
        raise Unk('conv')
    def meth(s,o,ar):
        if o in(0xd4d,0xd57,0xd43,0xd39,0xd2f): 
            # case item: next item address == body address -> last item
            if s.line and s.line[-1].startswith('Case '): s.line[-1]='Case '+', '.join(s.items)
            else: s.say('Case '+', '.join(s.items))
            return
        if o==0xcbd: return
        if o==0x4b61:
            m,n=ar[3],ar[4]; a=[] ; 
            a=s.args(n); ob=None
            if s.st and s.st[-1].y=='o': ob=s.pop()
            nm=METH.get(m&0x3fff,('?m%x'%m,))[0]; t=(ob.t+'.' if ob and ob.t else '')+nm
            if m&0x8000: s.st.append(X(t+'('+s.jn(a)+')',0)); return
            s.st.append(X(t+(' '+s.jn(a) if a else ''),'stmt')); return
        if o in(0x6a72,0x6ae2): return
        raise Unk('6c')
    # --- symbols
    def ctl(s,d):
        """object descriptor -> (source text, class)"""
        t,c=d[0],d[1]
        fn=s.formnames(s.m)
        if t&0x4000 and c>=0xc000: return s.pn('Form',c)[0],'own'
        if t&0x4000 and (t&0x3fff) in s.cls:
            n,arr=s.cls[t&0x3fff]; cl=vbform.CN.get(n,n)
            if c>=0xc000: return s.pn('Form',c)[0],'own'
            if c&0x8000:
                nm=fn[c&0x7fff] if c&0x7fff<len(fn) else '?ctl%x'%c
                return nm,cl
            if c>=0xc000: return s.pn('Form',c)[0],'own'
            return '?c%x_%x'%(t,c),cl
        if t&0x8000:
            for k,ft,f in s.forms:
                if ft==(t&0x7fff): return s.e.forms[k][0],'Form'
        return '?obj%x_%x_%x'%tuple(d[:3]),None
    def formnames(s,m):
        k=s.modform.get(m); return s.e.forms[k] if k else []
    def pn(s,cl,ix):
        m=s.cm.get(cl) or next((v for v in s.cm.values() if v['cls']==cl),None)
        if not m: return '?p%x'%ix,None
        ps=m['props']; i=ix&0x3fff
        return ps[i][:2] if i<len(ps) else ('?p%x'%ix,None)
    def ptype(s,cl,ix): return None
    def load(s,o,n,h,ar):
        a=ar[0]; P=s.st.append
        if n not in LD: raise Unk('load')
        sc,y=LD[n]
        if sc=='O':
            if y=='o': d=s.desc(a); nm,cl=s.ctl(d); return P(X(nm,'o',m=cl))
            if y=='g': s.descops.setdefault(s.m,{}).setdefault(a,'g'); s.descown.setdefault((s.m,a),s.p.o); s.use.setdefault((s.m,a),(s.p.o,s.laddr,s.a)); nm,cl=s.sysobj(W(s.e.r2,s.b+a-2),a); return P(X(nm,'o',m=cl))
            if y=='d': d=s.desc(a); nm,cl=s.dflt(d); return P(X(nm,None,m=cl))
        v=s.var(sc,a,y,h)
        if sc=='L' and y is None: y=7 if v.off>=6 else 2; v.votes[y]+=1
        if sc=='L' and v.off>=6 and LD[n][1] is None: return P(X(s.ref(v,h),7,v,f='b'))   # by-reference parameter: a String value, or the address passed on to another procedure
        if y=='o': v.obj=v.obj or 'Control'; return P(X(s.ref(v,h),'o',v))
        if y in('F','f'): v.fixed=s.d(a,-2); y=7
        P(X(s.ref(v,h),y if y not in('a','v','r') else None,v,f='a' if y in('a','v','r') else None))
    def store(s,o,n,h,ar):
        a=ar[0]
        if n not in ST: raise Unk('store')
        sc,y=ST[n]
        if sc=='O': 
            nm,cl=s.dflt(s.desc(a)); q=s.pop(); return s.say(f'{nm} = {q.t}')
        v=s.var(sc,a,y,h); v.stored=True
        if y=='F': v.fixed=s.d(a,-2)
        q=s.pop(7 if y=='F' else y); s.say(f'{s.ref(v,h)} = {q.t}')
    def dflt(s,d): 
        nm,cl=s.ctl(d); 
        return nm,cl
    SYS={0x33:'Screen',0x3d:'App',0x34:'Clipboard',0x32:'Printer',0x3c:'Forms'}
    def sysobj(s,t,a):
        if t&0x8000 and (t&0x7fff) in s.SYS: k=s.SYS[t&0x7fff]; return k,k
        nm,cl=s.ctl([t,0,0,0]); return nm,cl
    def prop(s,o,n,i,h,ar):
        ix=ar[0]
        if n in FLD or n in FST:
            r=s.gb+ix; y=FLD.get(n,FST.get(n)); s.fields.add(ix); t=s.pop(); t.t+=f'.\x03{ix:x}\x04'
            if i==0x12: q=s.pop(7 if y=='F' else y); return s.say(f'{t.t} = {q.t}')
            t2=W(s.e.r2,r+4); t.y={1:1,2:2,3:3,4:4,5:5,7:7,8:7}.get(t2); t.v=None; t.f='a' if y=='a' else None; s.st.append(t); return
        ob=s.pop(); 
        if n==0x4a63:
            if ix&0xc000==0x8000 or ix in(0xc0fe,0xc0fd):
                fm=s.formof(ob); s.st.append(X(ob.t+'.'+(fm[ix&0x3fff] if fm and ix&0x3fff<len(fm) else '?f%x'%ix),'o',m=s.ctlclass(fm,ix&0x3fff))); return
            if ix<0xc000 and ix in s.late: s.st.append(X(ob.t+'.'+s.late[ix],'o',m=s.late.get(('c',ix)))); return
            if ix>=0xc000 and ob.m: nm,fl=s.pn(ob.m,ix); s.st.append(X(ob.t+'.'+nm,'o',m='Form' if nm=='ActiveForm' else None)); return
            raise Unk('4a63')
        if ix>=0xc000 and not ob.m and ob.v is not None: ob.m=ob.v.obj='Form'
        if ix&0xc000==0x8000: fm=s.formof(ob); nm=fm[ix&0x3fff] if fm else '?f%x'%ix
        else: nm,fl=s.pn(ob.m,ix) if ob.m and ix>=0xc000 else (s.late.get(ix,'?p%x'%ix),None)
        t=(ob.t+'.' if ob.t else '')+nm
        if i==0x12: q=s.pop(); return s.say(f'{t} = {q.t}')
        s.st.append(X(t,0))
    def formof(s,ob):
        for k,ft,f in s.forms:
            if s.e.forms[k][0]==ob.t: return s.e.forms[k]
        if ob.t=='Me': return s.formnames(s.m)
    def ctlclass(s,fm,i): return s.fctl.get((fm[0],i)) if fm else None
    def iprop(s,o,n,i,h,ar):
        cnt,ix=ar[0],ar[1]
        ob=s.pop(); a=s.args(cnt)
        if n in(0x7210,0x724f,0x72c3,0x73ef,0x72db,0x73fe):
            for q in a: s.ty(q,1)
            s.fields.add(ix); y={1:1,2:2,3:3,4:4,5:5,8:7,7:7}.get(W(s.e.r2,s.gb+ix+4)); t=f'{ob.t}.\x03{ix:x}\x04({s.jn(a)})'
            if i==0x14: q=s.pop(y); return s.say(f'{t} = {q.t}')
            return s.st.append(X(t,y,f='a' if n==0x72c3 else None))
        if ix&0xc000==0x8000: fm=s.formof(ob); nm=fm[ix&0x3fff] if fm else '?f%x'%ix
        else: nm,fl=s.pn(ob.m,ix) if ob.m and ix>=0xc000 else (s.late.get(ix,'?p%x'%ix),None)
        t=f'{ob.t}.{nm}({s.jn(a)})'
        if i==0x14: q=s.pop(); return s.say(f'{t} = {q.t}')
        s.st.append(X(t,'o' if ix&0xc000==0x8000 and n!=0x4c98 else 0,m=s.ctlclass(fm,ix&0x3fff) if ix&0xc000==0x8000 else None))
    def call(s,cnt,ref,h,fn,explicit=False):
        a=s.args(cnt)
        for q in a:
            if q.f=='b':
                q.f='a'; q.y=None; q.v.votes[7]-=1
                if not q.v.votes[7]: del q.v.votes[7]
        p=s.e.procs.get(ref&~1 if ref not in s.e.procs else ref); s.calls[ref].append((s.p.o,[(q.t,q.y,q.v,q.f) for q in a]))
        nm=f'\x05{ref:x}{SUF.get(h,"")}\x06'
        if fn: return s.st.append(X(nm+(f'({s.jn(a)})' if a else '()'),None if not p else p.w[6]>>8 or 0,f=None))
        s.say(('Call ' if explicit else '')+nm+((f'({s.jn(a)})' if explicit else ' '+s.jn(a)) if a else ''))
    def arrs(s,op):
        """a ReDim'd local array is [frame offset] [dimensions] [c6xx type]"""
        return ('L' if W(s.e.r2,s.b+op+4)&0xff00==0xc600 else 'M',op)
    # --- file, print and graphics statements
    def io(s,o,i,h,ar):
        P=s.st.append
        if i==0x69: s.st[-1].t='#'+s.st[-1].t; return
        if i==0x8e:
            m=ar[0]; f=s.pop(1); p=s.pop(7); t=f'Open {p.t} For '+{1:'Input',2:'Output',4:'Random',8:'Append',0x20:'Binary'}[m&0x2f]
            t+=s.acc(m); return s.say(t+f' As {f.t}')
        if i==0x8f:
            m=ar[0]; l=s.pop(1); f=s.pop(1); p=s.pop(7); return s.say(f'Open {p.t} For '+{1:'Input',2:'Output',4:'Random',8:'Append',0x20:'Binary'}[m&0x2f]+s.acc(m)+f' As {f.t} Len = {l.t}')
        if i==0x7b: a=s.args(ar[0]); return s.say('Close'+(' '+s.jn(a) if a else ''))
        # Print
        if i==0x5b: f=s.pop(1); s.pr=[('Write ' if s.wr else 'Print ')+f.t+',']; s.wr=False; return
        if i==0xa2: s.wr=True; return
        if i==0x64: s.pr=['Debug.Print']; return
        if i==0x77:
            if o==0x4a15: P(X('','o',m='Form')); 
            return
        if i==0x78:
            if s.st and s.st[-1].y=='stmt': s.say(s.st.pop().t)
            return
        if i==0x65: return
        if i==0x66: ob=s.pop(); s.gob=ob.t+'.' if ob.t else ''; s.pr=[s.gob+'Print']; s.gm=ob.m; return
        if i in(0x73,0x74): a=s.pop(); s.ty(a,{0x6104:7}.get(o)); s.pr.append((a.t,',' if i==0x73 else ';')); return
        if i in(0x70,0x71): a=s.pop(); s.pr.append((a.t,',' if i==0x70 else ';')); return
        if i==0x75: a=s.pop(); s.ty(a,{0x6132:7,0x608f:2}.get(o)); s.pr.append((a.t,'')); return s.prend()
        if i==0x72: return s.prend()
        if i==0x6e: a=s.pop(); return P(X(f'Spc({a.t})',0))
        if i==0x6f: a=s.pop(); return P(X(f'Tab({a.t})',0))
        # Input
        if i==0x67: f=s.pop(1); s.inp=[f.t]; return
        if i==0x82: a=s.pop(); s.inp.append(a.t); return
        if i==0x68: return s.say('Input '+', '.join(s.inp))
        if i==0x87: a=s.pop(); return s.say(f'Line Input {s.inp[0]}, {a.t}')
        if i in(0x80,0x81,0x94,0x95):
            v=s.pop(); z=ar[0]
            if v.f in('a','b') and v.v is not None and 'L' in v.v.scope+'L':
                if v.f=='b' and z: v.v.votes[7]-=1; v.v.votes+=type(v.v.votes)()
                y={2:1,4:2,8:4,0:7}.get(z)
                if y is not None and not v.v.arr: 
                    if y!=2 or not v.v.votes: v.v.votes[y]+=1
            p=s.pop(2) if i in(0x81,0x95) else None; f=s.pop(1); return s.say(f'{"Get" if i<0x90 else "Put"} {f.t}, {p.t+", " if p else ", "}{v.t}')
        if i==0x9c: p=s.pop(2); f=s.pop(1); return s.say(f'Seek {f.t}, {p.t}')
        if i in(0x88,0x9e): a=s.args(1+ar[0] if ar[0]<3 else 1) if 0 else s.args(1); return s.say(('Lock ' if i==0x88 else 'Unlock ')+a[0].t)
        if i==0x9f: a=s.args(2); return s.say(f'Width {a[0].t}, {a[1].t}')
        # graphics
        if i==0x7c: 
            ob=s.pop(); return s.say((ob.t+'.' if ob.t else '')+'Cls')
        if i in(0x60,0x61): b=s.pop(); a=s.pop(); s.gp=('Step' if i==0x61 else '')+f'({a.t}, {b.t})'; return
        if i in(0x62,0x63): b=s.pop(); a=s.pop(); s.gp=(s.gp if s.gp else '')+'-'+('Step' if i==0x63 else '')+f'({a.t}, {b.t})'; return
        if i in(0x84,0x85):
            c=s.pop() if i==0x85 else None; t=f'{s.gob}Line {s.gp}'; bf=['','B','BF'][ar[0]]; s.gp=''
            if c or bf: t+=', '+(c.t if c else '')
            if bf: t+=', '+bf
            return s.say(t)
        if i in(0x92,0x93): c=s.pop() if i==0x93 else None; t=f'{s.gob}PSet {s.gp}'+(f', {c.t}' if c else ''); s.gp=''; return s.say(t)
        if i==0x5f: s.gc=s.pop().t; return
        if i==0x5e: s.gs=s.pop().t; return
        if i==0x5d: s.ge=s.pop().t; return
        if i==0x5c: s.ga=s.pop().t; return
        if i==0x7a:
            r=s.pop(); q=[r.t,s.gc,s.gs,s.ge,s.ga]
            while not q[-1]: q.pop()
            t=f'{s.gob}Circle {s.gp}, '+', '.join(q); s.gp=s.gc=s.gs=s.ge=s.ga=''; return s.say(t)
        if i==0xa0: a=s.args(4); return s.say(f'{s.gob}Scale ({a[0].t}, {a[1].t})-({a[2].t}, {a[3].t})')
        if i==0xa1: return s.say(f'{s.gob}Scale')
        if i in(0x10a,0x10b): a=s.pop(7); ob=s.pop(); return P(X((ob.t+'.' if ob.t else '')+('TextHeight' if i==0x10a else 'TextWidth')+f'({a.t})',3))
        if i==0xc9: a=s.args(2); ob=s.pop(); return P(X((ob.t+'.' if ob.t else '')+f'Point({a[0].t}, {a[1].t})',2))
        # arrays
        if i==0x17: return P(X('',1,f='lb'))
        if i==0x16: s.asty=' As '+TN.get(ar[0],'?t%x'%ar[0]); return
        if i in(0x1a,0x144): a=s.pop(); t='ReDim '+('Preserve ' if i==0x144 else '')+a.t+s.asty; s.asty=''; return s.say(t)
        if i==0x7e: a=s.pop(); return s.say('Erase '+a.t)
        if i==0xbd: a=s.pop(); return P(X(f'LBound({a.t})',1))
        raise Unk('todo')
    asty=''; wr=False; gp=gc=gs=ge=ga=''
    def acc(s,m):
        t=''
        if m&0x300: t+=' Access '+{0x100:'Read',0x200:'Write',0x300:'Read Write'}[m&0x300]
        if m&0x4000: t+=' Shared'
        if m&0x3000: t+=' Lock '+{0x1000:'Read Write',0x2000:'Write',0x3000:'Read'}[m&0x3000]
        return t
    def prend(s):
        t=s.pr[0]; q=s.pr[1:]; 
        for k,(a,d) in enumerate(q): t+=' '+a+d
        s.say(t)
def run(path):
    D=Dec(path); e=D.e
    # module -> form mapping through event words
    D.modform={}; D.fctl={}; D.fields=set(); D.formtree={}; D.events={}
    for t,k in sorted(e.R):
        if t!=10 or k<4 or k%2: continue
        f=vbform.F(e.R[(10,k)],D.cm); nm=e.forms[k]
        try: r=f.parse(nm)
        except Exception as x: r=getattr(f,'root',None); D.errs.append(('form',k,repr(x)))
        D.formtree[k]=r
        def w(c):
            D.fctl[(nm[0],c['id'])]=c['cls']
            for j,v in enumerate(c['ev']):
                if v:
                    p=e.procs.get(v&~1)
                    if p: D.modform[p.w[10]]=k; D.events[p.o]=(c,j)
            for q in c['kids']: w(q)
        if r: w(r)
    D.res={}
    # forms without procedures: match by module name order
    fm=[m.o for m in e.mods if m.o not in D.modform and m.o!=0x88 and m.o in D.base and W(e.r2,D.base[m.o]+0x14)<0x400 and W(e.r2,D.base[m.o]+6)==0 and D.size[m.o]>=0x1a and all(W(e.r2,D.base[m.o]+q)==0 for q in range(6,0x14,2)) and m.o not in D.mprocs]
    left=[k for k in D.formtree if k not in D.modform.values()]
    for m,k in zip(fm,left): D.formmods[m]=k
    for m in e.mods:
        for p in D.mprocs.get(m.o,[]):
            D.st=[]
            try: D.res[p.o]=D.proc(p,m.o)
            except Exception as x: D.errs.append(('proc','%x'%p.o,repr(x)[:300])); D.res[p.o]=D.out
            D.res[p.o]=(D.res[p.o],D.tgt)
    return D
if __name__=='__main__':
    D=run(sys.argv[1]); print(D.cls,D.forms,D.vbx,D.modform)
    c=collections.Counter(re.sub(r'@.*?op','op',x[2])[:70] for x in D.errs); 
    for k,v in c.most_common(60): print(v,k)
    for x in D.errs[:int(sys.argv[2]) if len(sys.argv)>2 else 10]: print(x)
