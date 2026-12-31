#!/usr/bin/env python3
"""vbx3.py : structural model of a compiled VB3 EXE: modules, procedures, per-module symbol segments, forms."""
import sys,os,struct; H=os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0,H)
import pcdump,vbform
from hx import res
W=lambda b,a:struct.unpack_from('<H',b,a)[0]
class Proc: pass
class Mod: pass
class Exe:
    def __init__(s,path):
        d,S,e=pcdump.load(path); s.S={n:x for n,b,x,r in S}; s.rel={n:r for n,b,x,r in S}
        s.R=res(path); s.r2=s.R[(10,2)]
        nseg=max(s.S); s.nt=1
        # number of table segments: those with relocations
        s.tabs=[n for n in sorted(s.S) if n>=3 and s.rel[n]]; s.codes=[n for n in sorted(s.S) if n>=3 and not s.rel[n]]
        s.mods=[]; s.procs={}
        for ti,n in enumerate(s.tabs):
            x=s.S[n]; o=8 if ti==0 else 0
            s.walk(x,o,ti)
        s.blocks()
        s.forms={k:vbform.names(s.R,k+1) for t,k in s.R if t==10 and k>=4 and k%2==0}
    def walk(s,x,o,ti):
        # module records (0x40 bytes) are recognised by their +0x2a..: 'fdff fe0f'
        a=o
        while a+0x38<=len(x):
            if x[a+0x2a:a+0x2e]==b'\xfd\xff\xfe\x0f' : 
                m=Mod(); m.o=a|ti<<1; m.x=x[a:a+0x40]; m.procs=[]; m.w=[W(m.x,i) for i in range(0,0x40,2)]; s.mods.append(m); a+=0x40; continue
            w=[W(x,a+i) for i in range(0,0x38,2)]
            if w[11]==(a|ti<<1|1):
                p=Proc(); p.o=a|ti<<1; p.w=w; p.frame=w[0]; p.name=w[2]; p.lines=w[25]; p.start=w[26]; p.modo=w[10]; s.procs[p.o]=p; a+=0x38; continue
            s.skip=getattr(s,'skip',[])+[(ti,a)]; a+=8 if a+0x40<=len(x) else 0x1000000
    def look(s,x,a): return any(x[a+k+0x2a:a+k+0x2e]==b'\xfd\xff\xfe\x0f' for k in range(0,0x400,8))
    def blocks(s):
        """symbol segments in resource 2, keyed by module record offset"""
        s.data={}; r=s.r2; ids={m.o for m in s.mods}
        for m in s.mods:
            m.data=None
        a=0; hits=[]
        for a in range(0,len(r)-6,2):
            if W(r,a) in ids and W(r,a+4)==0: 
                sz=W(r,a+2); hits.append((a,W(r,a),sz))
        s.hits=hits
if __name__=='__main__':
    e=Exe(sys.argv[1]); print('tables',e.tabs,'code',e.codes)
    for m in e.mods: print('mod %x'%m.o,' '.join('%x'%v for v in m.w))
    for p in list(e.procs.values())[:40]: print('proc %x'%p.o,' '.join('%x'%v for v in p.w))
    print(len(e.procs)); print([(hex(a),hex(b),hex(c)) for a,b,c in e.hits])
