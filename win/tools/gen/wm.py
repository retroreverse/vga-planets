import sys; sys.path.insert(0,'tools'); import vbx3,collections
A,B=vbx3.Exe('build/WPNT.exe'),vbx3.Exe('ref/WINPLAN.EXE')
c=collections.Counter(); O=[]
for a,b in zip(A.mods,B.mods):
    for i,(x,y) in enumerate(zip(a.w,b.w)):
        if x!=y: c['m%d'%i]+=1; c['M%d'%i]=['%x'%q for q in(b.o,x,y)]
    if a.w[27]!=b.w[27] or a.w[17]!=b.w[17]: O.append('%x:%d,%d'%(b.o,b.w[17]-a.w[17],b.w[27]-a.w[27]))
for o in B.procs:
    for i,(x,y) in enumerate(zip(A.procs[o].w,B.procs[o].w)):
        if x!=y: c['p%d'%i]+=1; c['P%d'%i]=['%x'%q for q in(o,x,y)]
print('w17/w27 missing',' '.join(O)); print(dict(c))
import vbdec
a,b=vbdec.run('build/WPNT.exe').ext,vbdec.run('ref/WINPLAN.EXE').ext
for o in b:
    d=[(i,'%x'%x,'%x'%y) for i,(x,y) in enumerate(zip(a[o]['w'],b[o]['w'])) if x!=y and i!=2]
    if d: print('ext %x'%o,d)
