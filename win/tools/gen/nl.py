import sys; sys.path.insert(0,'tools'); import vbemit,json
N=json.load(open('tools/names/WINPLAN.json')); E=vbemit.Emit('ref/WINPLAN.EXE',N); F=vbemit.Emit('build/WPNT.exe',{})
def ent(E):
    R={}
    for o,p in E.e.procs.items(): R[('p',o)]=p.name
    for m in E.e.mods: R[('m',m.o)]=m.w[2]
    for o,x in E.D.ext.items(): R[('x',o)]=x['w'][2]
    for t in E.T:
        R[('t',t['p'])]=t['name']
        for f in t['F']: R[('f',f['p'])]=f['name']
    return R
a,b=ent(F),ent(E); print('entities',len(a),len(b),'unique names',len(set(a.values())),len(set(b.values())))
bad=[]
seen=set()
for k in sorted(b,key=lambda k:b[k]):
    if b[k] in seen: continue
    seen.add(b[k]); u,v=F.nlen.get(a.get(k)),E.nlen.get(b[k])
    if u!=v and k[0]!='?': bad.append((k[0],'%x'%k[1],'ref off %x'%b[k],'ours off %x'%a[k] if k in a else '-',u,v,E.pn.get(k[1]) if k[0] in 'px' else ''))
print(len(bad)); [print(*x) for x in bad[:70]]
# same-name groups
import collections
ga,gb=collections.defaultdict(set),collections.defaultdict(set)
for k in b: ga[a.get(k)].add(k); gb[b[k]].add(k)
d=[(k,len(ga[a.get(k)]),len(gb[b[k]])) for k in b if ga[a.get(k)]!=gb[b[k]]]; print('grouping differs',len(d),d[:12])
