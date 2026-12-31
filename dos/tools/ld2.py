import sys,qblib
a=qblib.Img(sys.argv[1]);b=qblib.Img(sys.argv[2])
f=lambda q:['%s:%s'%(x[2].split('\\')[-1],x[1]) for x in sorted(q.mods)]
A=f(a);B=f(b); print(len(A),len(B)); print('orig',A); print('ours',B); print('only orig',[x for x in A if x not in B]); print('only ours',[x for x in B if x not in A])
