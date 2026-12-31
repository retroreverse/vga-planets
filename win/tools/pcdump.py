#!/usr/bin/env python3
"""pcdump.py EXE [SEG] : linear p-code listing with opcode ids; reports desyncs.  -s = opcode statistics only"""
import sys,os,struct,collections; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
import engine as g
from vbcmp import load
w=lambda b,a:struct.unpack_from('<H',b,a)[0]
OV={0x2de6:1,0xcbd:2,0x35be:1}   # explicit operand counts
IDN={0x4a:1,0x4b:1,0x4c:1,0x30:1,0xb:1,0xc:1,0xe:2,0xf:2,0x11:1,0x12:1,0x13:2,0x14:2,0x45:1,0x49:1,0x36:1,0x3e:2,0x3f:2,0x4d:2,0x4e:2,0x56:1,0x5a:1,0x31:1}   # ... by opcode id
memo={}
def opn(o):
    if o in OV: return OV[o]
    if o in memo: return memo[o]
    if 2<o<len(g.C)-2 and oid(o)[0] in IDN and oid(o)[1]<12: return IDN[oid(o)[0]]
    if o<2 or o>=len(g.C)-4: r=None
    else:
        p=g.paths(o); n={x for x in p if isinstance(x,(int,float)) and x>=0}; t={int(float(x[1:])) for x in p if isinstance(x,str) and x[0] in'TX'}
        if 'bad' in p and not n: r=None
        elif n: r=int(max(n)) if max(n)<12 else int(min(n))
        elif t: r=max(0,min(t)) 
        elif 'R' in p: r=0
        elif p=={'bad'} or not p: r=0 if g.C[o]!=0 else None
        else: r=None
    memo[o]=r; return r
def oid(o): return w(g.C,o-2)&0x3ff, w(g.C,o-2)>>10
def dec(x,a=0,end=None):
    """yield (addr,op,id,hi,operands)"""
    end=end or len(x)
    while a<end-1:
        o=w(x,a)
        n=opn(o)
        if n is None: yield a,o,None,None,(); return
        i,h=oid(o)
        if i==0xed: 
            sk=w(x,a+2); yield a,o,i,h,(sk,w(x,a+4),x[a+8:a+8+w(x,a+6)]); a+=4+sk; continue
        yield a,o,i,h,tuple(w(x,a+2+2*k) for k in range(n) if a+4+2*k<=len(x)); a+=2+2*n
if __name__=='__main__':
    d,S,e=load(sys.argv[1]); st=collections.Counter(); seg=int(sys.argv[2]) if len(sys.argv)>2 and sys.argv[2][0]!='-' else None
    for n,b,x,r in S:
        if n<4 or r or (seg and n!=seg): continue
        last=None
        for a,o,i,h,ar in dec(x):
            if i is None: print(f'!! seg{n} desync at {a:04x} op {o:04x} prev {last}'); break
            st[o]+=1; last=(hex(a),hex(o),i)
            if '-s' not in sys.argv: print(f'{n}:{a:04x} {o:04x} id={i:03x}/{h:<2} '+' '.join(repr(z) if isinstance(z,bytes) else '%04x'%z for z in ar))
    if '-s' in sys.argv:
        for o,c in sorted(st.items(),key=lambda t:oid(t[0])): print('%04x id=%03x/%d n=%s cnt=%d %s'%(o,*oid(o),opn(o),c,sorted(map(str,g.paths(o)))[:6]))
