exec(open('build/nl.py').read().split("bad=[]")[0])
import collections
g=collections.defaultdict(list)
for k in b: g[b[k]].append(k)
nm=lambda k:E.pn.get(k[1]) if k[0] in 'px' else '%s:%x'%k
for o,l in sorted(g.items()):
    s={nm(k).lower() for k in l}
    if len(s)>1: print('%x'%o,E.nlen[o],[(nm(k),'%x'%(E.e.procs[k[1]].w[10]) if k[0]=='p' else '') for k in l])
