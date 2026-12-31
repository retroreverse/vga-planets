"""Decompiler for QuickBASIC 4.5 (BC /O /AH) code: machine code -> statements -> structured BASIC.

A first pass finds the procedures, then every basic block is executed symbolically.  Types of
variables are collected over repeated passes.  See qbsig.py for the runtime entry points.
"""
import sys,struct,re,collections,os
import qblib
from qbsig import SIG,PRINTS
class Bad(Exception): pass
R=re.compile
def s16(x): return x-0x10000 if x&0x8000 else x
MEM=R(r'^(?:(byte|word|dword|qword) ptr )?(es:|ds:)?\[(.*)\]$')
class Ins:
    __slots__=('a','n','op','o','t','end')
    def __repr__(s): return '%05x %s %s'%(s.a,s.op,s.o)
def operand(t):
    m=MEM.match(t)
    if m:
        regs=[];d=0
        for sg,p in re.findall(r'([+-]?)\s*([^\s+-]+)',m.group(3)):
            if p[0].isdigit(): d+=(-1 if sg=='-' else 1)*int(p,0)
            else: regs.append(p)
        return ('m',{'byte':1,'word':2,'dword':4,'qword':8,None:2}[m.group(1)],m.group(2) or '',tuple(regs),d)
    if re.match(r'^-?(0x)?[0-9a-f]+$',t) and (t[0].isdigit() or t[0]=='-'): return ('i',int(t,0)&0xffff)
    return ('r',t)
class Prog:
    def __init__(s,name):
        s.name=name; s.I=qblib.Img(name); s.im=s.I.im; s.M=qblib.md(); s.mods=[]
        for m in re.finditer(rb'bl[A-Z][A-Z0-9_]* *',s.im):
            if m.start()&15 or m.end()<m.start()+10: continue
            h=struct.unpack_from('<18H',s.im,m.start()+10)
            s.mods.append(dict(a=m.start(),name=s.im[m.start()+2:m.start()+10].decode().strip(),len=h[0],ds=h[1],data=h[2],ft=h[3],com=h[7],comlen=h[8],cn=h[11],flags=h[17] if 0 else struct.unpack_from('<H',s.im,m.start()+0x2e)[0]))
        C=collections.Counter(); im=s.im
        for a in range(0,len(im)-10,2):
            p,g,q,l=struct.unpack_from('<4H',im,a)
            if q==p+2 and (a+4-p)%16==0: C[(a+4-p)>>4,g]+=1
        s.dgs,s.sseg=C.most_common(1)[0][0]
        s.dg=im[s.dgs*16:]
        s.syms=dict(s.I.sym); s.types={}; s.sigs={}; s.arr={}; s.procs={}; s.cache={}; s.fct=name[:4]=='HOST'
        for p in s.I.near: pass
    def dis(s,a):
        if a in s.cache: return s.cache[a]
        im=s.im; i=Ins(); i.a=a; x=im[a]; i.t=None; i.o=[]
        if x==0x9a and a+3 in s.I.rel:
            o,g=struct.unpack_from('<HH',im,a+1); i.n=5; i.op='callf'; i.t=g*16+o
        elif x==0x90 and im[a+1]==0x0e and im[a+2]==0xe8 and s.fct:
            base=s.csbase(a); i.n=5; i.op='callf'; i.t=base+((a+6-1-base+struct.unpack_from('<h',im,a+3)[0])&0xffff)
        elif x==0xcd and 0x34<=im[a+1]<=0x3d:
            if im[a+1]==0x3d: i.op='fwait'; i.n=2
            else:
                if im[a+1]==0x3c: q=bytes([0x26 if False else 0x26,0xd8|(im[a+2]&7)])+im[a+3:a+10]; ex=1
                else: q=bytes([0xd8+im[a+1]-0x34])+im[a+2:a+10]; ex=1
                c=next(s.M.disasm(bytes(q),a,1),None)
                if not c: raise Bad('fp %x'%a)
                i.op=c.mnemonic; i.n=c.size+1; i.o=[operand(z) for z in c.op_str.split(', ')] if c.op_str else []
        else:
            c=next(s.M.disasm(im[a:a+12],a,1),None)
            if not c: raise Bad('undecodable %x'%a)
            i.op=c.mnemonic; i.n=c.size; i.o=[operand(z) for z in c.op_str.split(', ')] if c.op_str else []
            if i.op[0]=='j' or i.op=='call':
                rel=struct.unpack_from('<b',im,a+1)[0] if c.size==2 else struct.unpack_from('<h',im,a+c.size-2)[0]
                base=s.csbase(a); i.t=base+((a+c.size-base+rel)&0xffff)
                if i.op=='call' and c.size!=3: raise Bad('call %x'%a)
                if i.op=='jmp' and i.o and i.o[0][0]!='i': raise Bad('jmp %x'%a)
        i.end=a+i.n; s.cache[a]=i; return i
    def csbase(s,a): return max([x['a'] for x in s.mods if x['a']<=a and not(s.name=='HOST22' and x['name']=='HOSTII')] or [0])   # LINK /PACKC put VCRNOP and HOSTII into one segment
    def datalist(s,m):
        """DATA statements: BC_DS holds (code offset, text, 0)...; the statement itself is a nop in the code"""
        a=m['ds']-2; r={}
        while s.word(a)!=0xffff:
            e=s.dg.index(b'\0',a+2); r[m['a']+s.word(a)]=bytes(s.dg[a+2:e]).decode('cp437'); a=e+1
        return r
    def word(s,a): return struct.unpack_from('<H',s.dg,a)[0]
    def isconst(s,m,a): 
        n=[x['cn'] for x in s.mods if x['cn']>m['cn']]+[m['ds'] if s.mods[-1] is m else s.mods[0]['ds']]
        return m['cn']<=a<min(n)
    def cstr(s,a):
        p,g=s.word(a),s.word(a+2)
        if p!=a+4 or g!=s.sseg or s.word(p)!=p+2: raise Bad('not a string constant %x'%a)
        n=s.word(p+2); return bytes(s.dg[p+4:p+4+n])
    # --- procedures
    def scan(s):
        """walk each module linearly; every ENRA/ENSA starts a procedure"""
        ends=[m['a'] for m in s.mods[1:]]+[s.codeend]
        for m,e in zip(s.mods,ends):
            st=m['a']+0x30; m['start']=st; m['procs']=[]
            p=st; m['end']=e; heads=[]
            for r in sorted(s.I.rel):
                if st<=r<e and s.im[r-3]==0x9a and s.syms.get(struct.unpack_from('<H',s.im,r)[0]*16+struct.unpack_from('<H',s.im,r-2)[0]) in('B$ENRA','B$ENSA') and s.im[r-6]==0xbb and s.im[r-9]==0xb9: heads.append(r-9)
            if s.fct:           # LINK /F: far calls inside one segment became nop ; push cs ; call near
                for z in re.finditer(rb'\xb9..\xbb..\x90\x0e\xe8',s.im[st:e],re.S):
                    if s.syms.get(s.dis(st+z.start()+6).t) in('B$ENRA','B$ENSA'): heads.append(st+z.start())
                heads=sorted(set(heads))
            m['heads']=heads
            for h in heads:
                j=s.dis(h-3)
                if j.op!='jmp' or j.n!=3: raise Bad('no jump before proc %x'%h)
                P=Proc(s,m,h,j.t); s.procs[h]=P; m['procs'].append(P); P.static=s.syms[s.dis(h+6).t]=='B$ENSA'; P.frame=struct.unpack_from('<H',s.im,h+1)[0]
                q=s.im.rfind(b'\xca',h,j.t); q=[x for x in (j.t-3,j.t-4) if s.im[x]==0xca][0]; P.ret=q; P.np=struct.unpack_from('<H',s.im,q+1)[0]//2
            P=Proc(s,m,st,heads[0]-3 if heads else e); P.main=True; m['main']=P; s.procs[st]=P; P.ret=None
class Proc:
    def __init__(s,P,m,a,e):
        s.P=P;s.m=m;s.a=a;s.e=e;s.main=False;s.func=None;s.fvar=None;s.static=False;s.frame=0;s.name='P%05X'%a;s.np=0;s.ptypes={}
        s.ltypes={}
