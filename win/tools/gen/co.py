import sys,json; sys.path.insert(0,'tools'); import vbemit,vborder2
N=json.load(open('tools/names/WINPLAN.json'))
E=vbemit.Emit('ref/WINPLAN.EXE',N); D=E.D; E.gblock(); E.varnames(); 
r,_=vborder2.order(E)
F=vbemit.Emit('build/WPNT.exe',N)
for m in D.mprocs:
    q=[p.o for p in D.mprocs[m]]; f=[p.o for p in F.D.mprocs[m]]
    if q!=f: print('%x'%m); print('  ref ',['%x'%o for o in q]); print('  ours',['%x'%o for o in f]); print('  file',['%x'%o for o in r[m]])

