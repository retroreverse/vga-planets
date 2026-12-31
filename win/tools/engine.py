#!/usr/bin/env python3
"""engine.py : static analysis of the VB3 p-code engine (VBRUN300.DLL segment 25).  For a p-code word (= handler address) find how many operand words it consumes."""
import sys,os; H=os.path.dirname(os.path.abspath(__file__)); sys.path[:0]=[H+'/../../../../wg-cs-client/tools',H+'/../../../../wg-cs-client/toolchain/py']
from vbcmp import load
from iced_x86 import Decoder,Formatter,FormatterSyntax,FlowControl,Mnemonic
C=load(H+'/../ref/VBRUN300.DLL')[1][24][2]
F=Formatter(FormatterSyntax.MASM); cache={}
def ins(a): 
    if a not in cache: cache[a]=next(iter(Decoder(16,C[a:a+16],ip=a)))
    return cache[a]
def txt(i): return F.format(i)
SUB={}
def sub(a0):
    if a0 in SUB: return SUB[a0]
    SUB[a0]=0; best=0; st=[(a0,0)]; seen=set()
    while st:
        a,n=st.pop()
        while (a,n) not in seen and a<len(C) and n<8 and len(seen)<400:
            seen.add((a,n)); i=ins(a); t=txt(i); f=i.flow_control
            if i.mnemonic==Mnemonic.INVALID: break
            if t.startswith('lods') and 'es:' in t: n+=1
            if f==FlowControl.RETURN: best=max(best,n); break
            if f==FlowControl.INDIRECT_BRANCH: break
            if f==FlowControl.UNCONDITIONAL_BRANCH: a=i.near_branch16; continue
            if f==FlowControl.CONDITIONAL_BRANCH: st.append((i.near_branch16,n))
            a+=i.len
    SUB[a0]=best; return best
def paths(op,limit=4000):
    """set of operand-word counts over all static paths from handler op to its dispatching jmp ax; '?' marks unresolved (indirect jumps/ret)"""
    res=set(); seen=set(); st=[(op,0)]
    while st:
        a,n=st.pop()
        while True:
            if (a,n) in seen or a>=len(C) or len(seen)>limit: break
            seen.add((a,n)); i=ins(a); t=txt(i); f=i.flow_control
            if i.mnemonic==Mnemonic.INVALID: res.add('bad'); break
            if t.startswith('lods') and 'es:' in t: n+=1
            elif t.startswith('add si,') : n+=int(t.split(',')[1].rstrip('h'),16)/2 if t.split(',')[1].rstrip('h').isalnum() and t.split(',')[1][0].isdigit() else 0
            elif t=='inc si': n+=.5
            elif t in('mov si,es:[si]',): res.add(n+1); break
            elif t=='jmp ax': res.add(n-1); break
            elif t.startswith('jmp') and f==FlowControl.INDIRECT_BRANCH: res.add('T%s'%n); break
            elif f==FlowControl.RETURN: res.add('R'); break
            if f==FlowControl.CALL and t.startswith('call') and 'far' not in t:
                if i.near_branch16 in(0x7935,0x793a,0x793f,0x7944,0x7958,0x796c): res.add('X%d'%n); break
                n+=sub(i.near_branch16)
            if f==FlowControl.UNCONDITIONAL_BRANCH: a=i.near_branch16; continue
            if f==FlowControl.CONDITIONAL_BRANCH: st.append((i.near_branch16,n))
            a+=i.len
    return res
def dis(a,n=40):
    o=[]
    for _ in range(n):
        i=ins(a); t=txt(i); o.append(f'{a:04x} {C[a:a+i.len].hex():14s} {t}'); a+=i.len
        if t=='jmp ax' or i.flow_control in(FlowControl.RETURN,FlowControl.INDIRECT_BRANCH): break
        if i.flow_control==FlowControl.UNCONDITIONAL_BRANCH: a=i.near_branch16; o.append('   --')
    return o
if __name__=='__main__':
    for x in sys.argv[1:]: x=int(x,16); print(f'== {x:04x} operands {paths(x)}'); print('\n'.join(dis(x)))
