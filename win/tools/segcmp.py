#!/usr/bin/env python3
"""segcmp.py BUILT REF [SEG]: instruction by instruction comparison of the p-code; prints per procedure the operands that differ as built->reference pairs"""
import sys,os; H=os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0,H)
import pcdump as p,vbmodel,collections
def segs(f): return {n:x for n,b,x,r in p.load(f)[1] if not r}
def procs(f):
    import vbdec; D=vbdec.run(f); return D
if __name__=='__main__':
    A,B=segs(sys.argv[1]),segs(sys.argv[2]); want=int(sys.argv[3]) if len(sys.argv)>3 else None
    for n in sorted(B):
        if n<5 or want and n!=want or A.get(n)==B[n]: continue
        M=collections.OrderedDict(); k=0
        for t,u in zip(p.dec(A[n]),p.dec(B[n])):
            if t[1]!=u[1] or len(t[4])!=len(u[4]): M.setdefault(('OP','%x'%t[0],'%04x %s'%(t[1],t[4]),'%x'%u[0],'%04x %s'%(u[1],u[4])),[]).append(t[0]); k+=1; continue
            for a,b in zip(t[4],u[4]):
                if a!=b: M.setdefault((a if isinstance(a,bytes) else '%x'%a,b if isinstance(b,bytes) else '%x'%b),[]).append(t[0]); k+=1
        print(f'== seg{n}: {k} operands'); 
        for q,l in list(M.items())[:60 if want else 14]: print('    ',*q,len(l),'first %x'%l[0])
