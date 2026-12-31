import sys,qbout,collections
G,O=qbout.make(sys.argv[1]); d=collections.defaultdict(set)
for a,c,t in G.ealog: d[c,tuple(sorted({k for x,k in t}))].add(a)
for (c,k),v in sorted(d.items()): print('%x'%c,k,len(v),['%x'%z for z in sorted(v)][:4])
sc=collections.Counter()
for (l),n in G.refs.items():
    if l[0]=='g': sc[l[1]]+=n
lo=min(c for c,k in d)-8; hi=max(c for c,k in d)+0x400
print(' '.join('%x:%d'%z for z in sorted(sc.items()) if lo<=z[0]<=hi)[:3000]); print([{k:'%x'%v if isinstance(v,int) else v for k,v in m.items() if k in('name','data','com','comlen','ft','cn')} for m in G.mods])
