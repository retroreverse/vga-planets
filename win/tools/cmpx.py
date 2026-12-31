#!/usr/bin/env python3
"""cmpx.py BUILT REF [-v] : NE part by part comparison, with the resources split up"""
import sys,os; H=os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0,H)
import pcdump; from hx import res
def cmpx(a,b,v=0):
    da,A,ea=pcdump.load(a); db,B,eb=pcdump.load(b); same=0; out=[]
    print('size',len(da),len(db),'IDENTICAL' if da==db else '')
    A={n:(x,r) for n,_,x,r in A}; B={n:(x,r) for n,_,x,r in B}
    for n in sorted(set(A)|set(B)):
        x,y=A.get(n,(b'',b'')),B.get(n,(b'',b''))
        if x==y: same+=1; continue
        d=[i for i in range(min(len(x[0]),len(y[0]))) if x[0][i]!=y[0][i]]; out.append((f'seg{n}',len(x[0]),len(y[0]),d,x[0],y[0]))
        if x[1]!=y[1]: out.append((f'seg{n} relocs',len(x[1]),len(y[1]),[i for i in range(min(len(x[1]),len(y[1]))) if x[1][i]!=y[1][i]],x[1],y[1]))
    R,S=res(a),res(b)
    for k in sorted(set(R)|set(S),key=str):
        x,y=R.get(k,b''),S.get(k,b'')
        if x==y: same+=1; continue
        d=[i for i in range(min(len(x),len(y))) if x[i]!=y[i]]; out.append((f'res{k}',len(x),len(y),d,x,y))
    print('identical parts',same,'different',len(out))
    for n,la,lb,d,x,y in out:
        print(f'  {n}: size {la}/{lb}, {len(d)} bytes differ, first at {d[0]:x}' if d else f'  {n}: size {la}/{lb}')
        if v:
            k=0; last=-99
            for i in d:
                if i<last+16: continue
                last=i&~15; print('    %04x B %s\n         R %s'%(last,x[last:last+16].hex(' '),y[last:last+16].hex(' '))); k+=1
                if k>=v: break
if __name__=='__main__': cmpx(sys.argv[1],sys.argv[2],int(sys.argv[3]) if len(sys.argv)>3 else 0)
