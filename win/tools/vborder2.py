#!/usr/bin/env python3
"""Order of the procedures in the source files.  VB creates a record for every procedure name when it first meets it while loading the
project, so the record order in the EXE fixes the order of the procedures in each file.  order(E) -> {module: [procedure records]}"""
import re,sys,os
def order(E,log=None):
    D=E.D; nm={}; ev=set(D.events)
    for o,n in E.pn.items():
        if o not in ev: nm.setdefault(n.lower(),[]).append(o)
    sk=lambda o:o+(0x10000 if o%8 else 0)   # the second record table (offsets end in 2 or a) follows the first
    recs=sorted(set(E.e.procs)|set(D.ext),key=sk); mods=[m.o for m in D.e.mods]; assert mods==sorted(mods,key=sk); out={}
    decl={}
    for o,x in D.ext.items(): decl.setdefault(x['w'][10],[]).append(o)
    seen=set(); fn={o for o,p in E.e.procs.items() if p.w[6]&255==2}|{o for o,x in D.ext.items() if x['w'][6]&255==2}
    for i,m in enumerate(mods):
        ps=[p for p in D.mprocs.get(m,[])]; own={E.pn[p.o].lower():p.o for p in ps}
        end=sk(mods[i+1]) if i+1<len(mods) else 1<<30; seg=[o for o in recs if sk(m)<sk(o)<end]
        def res(t):
            t=t.lower()
            if t in own: return own[t]
            c=nm.get(t); return c[0] if c else None
        M={}
        for p in ps:
            L=[p.o]
            for l in E.text(p,pad=False)[1:]:
                l=re.sub(r'"[^"]*"','',l).split("'")[0]
                for t in re.findall(r"(?<![\w.!])[A-Za-z_]\w*",l):
                    o=res(t)
                    if o is not None and o not in L and o not in fn: L.append(o)   # a call of a function looks like an array element: no record yet
            M[p.o]=L
        tgt=[o for o in seg if o not in decl.get(m,[])]; s0=frozenset(seen|set(decl.get(m,[]))); best=[0,None]
        sys.setrecursionlimit(10000); memo=set()
        def go(k,left,acc,cur):
            if k>best[0] or best[1] is None: best[0],best[1]=k,list(acc)
            if k==len(tgt) and all(x in cur for o in left for x in M[o]): return acc+left   # procedures that bring nothing new go to the end
            if not left: return None
            key=(k,frozenset(left))
            if key in memo: return None
            memo.add(key); C=[]
            for o in left:
                new=[x for x in M[o] if x not in cur]
                if not new: continue   # nothing new: its place does not matter, see below
                if new==tgt[k:k+len(new)]: C.append((-len(new),o,new))
            for _,o,new in sorted(C):
                r=go(k+len(new),[x for x in left if x!=o],acc+[o],cur|set(new))
                if r is not None: return r
            return None
        r=go(0,[p.o for p in ps],[],s0)
        if r is None:
            if log is not None: c0=set(s0)|set(tgt[:best[0]]); log.append((m,best[0],len(tgt),['%x'%x for x in tgt[best[0]:best[0]+6]],best[1],{o:[x for x in M[o] if x not in c0] for o in M if o not in best[1]}))
            rest=[p.o for p in ps if p.o not in best[1]]; r=best[1]+rest
        e=[]
        for x in E.user.get('E%x'%m,[]):
            if '>' in x: a,b=[int(y,16) for y in x.split('>')]; r.remove(a); r.insert(r.index(b)+1,a)   # a behind b
            else: e.append(int(x,16))
        #   # procedures that must follow the first one directly (VB starts a new sorted run after some calls)

        if e: r=[x for x in r if x not in e]; r[1:1]=e
        out[m]=r; seen|=set(seg)|set(decl.get(m,[]))
    return out,M
