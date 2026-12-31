"""modcmp.py A B: compare positions of the library modules and their order"""
import sys,qblib
a=qblib.Img(sys.argv[1]);b=qblib.Img(sys.argv[2])
A=sorted(a.mods);B=sorted(b.mods)
B2={(x[2],x[1]):x for x in B}
last=None
for i,x in enumerate(A):
    y=B2.get((x[2],x[1])); d=(x[0]-y[0]) if y else None
    print('%6x %5d %-28s %s'%(x[0],x[1],x[2].split('\\')[-1],d if y else 'MISSING'))
