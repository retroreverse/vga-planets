"""show the first diverging statement of every segment with op-level differences"""
import sys; sys.path.insert(0,'tools'); import pcdump as p,probe
S=lambda f:{n:x for n,b,x,r in p.load(f)[1] if not r}
A,B=S('build/WPNT.exe'),S('ref/WINPLAN.EXE')
import vbdec
D=vbdec.run('ref/WINPLAN.EXE')
for n in sorted(B):
    if n<5 or A[n]==B[n]: continue
    a,b=probe.stm(A[n]),probe.stm(B[n]); k=0
    f=lambda s:[(t[1],t[3]) for t in s]
    for i,(x,y) in enumerate(zip(a,b)):
        if f(x)!=f(y) or [z for t in x for z in t[4] if isinstance(z,bytes)]!=[z for t in y for z in t[4] if isinstance(z,bytes)]:
            pr=[q for q in D.e.procs.values() if D.segof.get(q.w[10])==n and q.w[12]<=y[0][0]]
            pr=max(pr,key=lambda q:q.w[12]) if pr else None
            print(f'seg{n} {y[0][0]:x} proc {pr.o if pr else 0:x}\n   B',' '.join(probe.fmt(t) for t in x)[:420],'\n   R',' '.join(probe.fmt(t) for t in y)[:420]); k+=1
            if k>=3: break
