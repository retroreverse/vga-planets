#!/usr/bin/env python3
"""nedis.py FILE SEG [START END] : 16-bit disassembly of an NE segment with relocations resolved (imports by ordinal, internal seg:off)."""
import sys,struct,os
sys.path.insert(0,os.path.join(os.path.dirname(os.path.abspath(__file__)),'../../../../wg-cs-client/toolchain/py'))
from iced_x86 import Decoder,Formatter,FormatterSyntax,FlowControl
a=open(sys.argv[1],'rb').read(); w=lambda o:struct.unpack_from('<H',a,o)[0]
n=w(0x3c); sh=w(n+0x32); st=n+w(n+0x22); mt=n+w(n+0x28); it=n+w(n+0x2a); pas=lambda o:a[o+1:o+1+a[o]].decode('latin1')
mods=[pas(it+w(mt+2*i)) for i in range(w(n+0x1e))]; s=int(sys.argv[2])-1
o,l,f=w(st+8*s)<<sh,w(st+8*s+2),w(st+8*s+4); code=a[o:o+l]; R={}
if f&0x100:
    e=o+l
    for k in range(w(e)):
        t,g,p,x,y=struct.unpack_from('<BBHHH',a,e+2+8*k); 
        nm=(f'seg{x&255}:{y:04x}' if x&255!=255 else f'entry{y}') if g&3==0 else "osfix" if g&3==3 else mods[x-1]+'.'+str(y) if g&3==1 else mods[x-1]+'.'+pas(it+y)
        seen=0
        while p!=0xffff and p<l-1:
            R[p]=({0:'b',2:'seg',3:'ptr',5:'off'}.get(t&15,str(t)))+' '+nm+('+' if g&4 else '')
            if g&4: break
            p=struct.unpack_from('<H',code,p)[0]
A=int(sys.argv[3],16) if len(sys.argv)>3 else 0; B=int(sys.argv[4],16) if len(sys.argv)>4 else l
if '-r' in sys.argv: print(R)
F=Formatter(FormatterSyntax.MASM); T=set()
D=Decoder(16,code[A:B],ip=A)
L=list(D)
for i in L:
    if i.flow_control in(FlowControl.CONDITIONAL_BRANCH,FlowControl.UNCONDITIONAL_BRANCH,FlowControl.CALL): T.add(i.near_branch16)
for i in L:
    r=[R[p] for p in range(i.ip,i.ip+i.len) if p in R]
    print(f"{'>' if i.ip in T else ' '}{i.ip:04x} {code[i.ip:i.ip+i.len].hex():14s} {F.format(i)}",'  ; '+', '.join(r) if r else '')
