#!/usr/bin/env python3
"""resid.py BUILT REF : classify every differing byte.
  H  VB local-heap handle or address (both sides end in 7 or F, word), mapping one-to-one over the file
  F  high nibble of the font flag byte in a form resource (undefined bits of a bit field: the low nibble bold/italic/underline/strike agrees)
  C  class table byte in resource 1 that is constant over the file (low byte of a leaked word)
  G  allocated size of the two table segments (resource 2 header, words 0x10 and 0x16..)
  ?  anything else"""
import sys,os,re,collections; H=os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0,H)
import pcdump; from hx import res
W=lambda b,o:b[o]|b[o+1]<<8
def cls(name,x,y,mp,back,cc):
    D=[i for i in range(len(x)) if x[i]!=y[i]]; done=set(); out=collections.Counter(); bad=[]
    fonts=set()
    m=re.match(r'res\(10, (\d+)\)',name)
    if m and int(m[1])>=4:
        for f in re.finditer(rb'(?<=[\x04-\x20])[A-Z][A-Za-z ]{3,30}\0?',y): 
            for k in(4,5): fonts.add(f.end()+k-0); fonts.add(f.end()+k-1)
    for i in D:
        if i in done: continue
        if i in fonts and x[i]&15==y[i]&15 and x[i-1] in(0x40,0x41,0x42): out['F']+=1; done.add(i); continue
        ok=False
        for p in(i,i-1):
            if p<0 or p+1>=len(x): continue
            u,v=W(x,p),W(y,p)
            if u&7==7 and v&7==7 and mp.get(u,v)==v and back.get(v,u)==u and p not in done: mp[u]=v; back[v]=u; done|={p,p+1}; out['H']+=1; ok=True; break
        if ok: continue
        if name=='res(10, 1)': cc[(x[i],y[i])]+=1; out['C']+=1; done.add(i); continue
        if name=='res(10, 2)' and i in(0x10,0x11,0x16,0x17): out['G']+=1; done.add(i); continue
        bad.append((i,x[max(0,i-6):i+6].hex(' '),y[max(0,i-6):i+6].hex(' ')))
    return out,bad
def main(a,b):
    da,A,_=pcdump.load(a); db,B,_=pcdump.load(b); print(os.path.basename(b),'size',len(da),len(db),'IDENTICAL' if da==db else f'{sum(p!=q for p,q in zip(da,db))} bytes differ')
    P=[(f'seg{n}',x,dict((m,(z,r)) for m,_,z,r in B)[n][0]) for n,_,x,r in A]; R,S=res(a),res(b); P+=[('res'+str(k),R[k],S.get(k,b'')) for k in R]
    mp,back,cc={}, {}, collections.Counter(); tot=collections.Counter(); nb=0
    for n,x,y in P:
        if x==y: continue
        if len(x)!=len(y): print(' ',n,'SIZE',len(x),len(y)); nb+=1; continue
        o,bad=cls(n,x,y,mp,back,cc); tot+=o; nb+=len(bad); print(' ',n,dict(o),'unexplained',len(bad)); [print('     %04x B %s\n          R %s'%t) for t in bad[:12]]
    print('  total',dict(tot),'handles',len(mp),'unexplained',nb,'C',dict(cc))
if __name__=='__main__': main(*sys.argv[1:3])
