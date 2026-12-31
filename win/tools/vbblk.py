#!/usr/bin/env python3
"""vbblk.py EXE : walk each module's symbol segment, name every entry, list the words no p-code refers to (unused declarations)."""
import sys,os; H=os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0,H)
from vbx3 import W
def arrdesc(r,p):
    """array descriptor at p (first word 4000|dims): inline storage form -> (dims,type,size,[(count,lb)..],end)"""
    n=W(r,p)&0xff
    if W(r,p)&0xff00!=0x4000 or W(r,p+2)&0xff00 not in(0xc000,0xc100,0xc200,0x4200,0x4000,0x4100): return None
    t=W(r,p+2); el=W(r,p+12); tot=W(r,p+10); D=[(W(r,p+16+4*i),W(r,p+18+4*i)) for i in range(n)]
    return dict(n=n,t=t,kind=W(r,p+4),el=el,tot=tot,flag=W(r,p+14),D=D,end=p+16+4*n)
def walk(E,m):
    """-> list of (op, kind, words, var)"""
    D=E.D; r=E.r; b=D.base[m]; n=D.size[m]; T={t['p'] for t in E.T}
    A={}
    for v in D.vl:
        for op in getattr(v,'ops',{}).get(m,()): A[op]=v
    for op,k in D.descops.get(m,{}).items(): A.setdefault(op-2,('desc',k))
    P=D.refops.get(m,{})
    out=[]; p=6; w=lambda o:W(r,b+o); form=D.modform.get(m) or m in D.formmods
    if form: out.append((6,'formhdr',18)); p=0x18; out.append((p,'flag',2)); p=0x1a
    while p<n:
        a=A.get(p)
        if a is None and A.get(p+2) is not None and not isinstance(A[p+2],tuple) and w(p) and (w(p) in T or A[p+2].scope=='M' and (A[p+2].fixed==w(p))) and A[p+2].scope in 'GM' : out.append((p,'type',2)); p+=2; continue
        if isinstance(a,tuple):
            k=2 if a[1]=='g' else 3; out.append((p,'obj',2*k,a)); p+=2*k; continue
        if a is not None:
            s=a.scope
            if s in'LP':
                k=1; x=w(p)
                if (0 in a.votes and not a.sufs.get(1)) and not a.arr and not a.udt and not a.fixed and x>=0x8000 and not(x&1): k=2
                if a.arr and w(p+4)&0xff00==0xc600: k=3
                out.append((p,'loc',2*k,a)); p+=2*k; continue
            if s=='G':
                k=1
                if a.arr: k=3
                out.append((p,'glob',2*k,a)); p+=2*k; continue
            if s=='M':
                if a.arr: d=arrdesc(r,b+p+2); out.append((p,'marr',d['end']-b-p if d else 2,a,d)); p+=d['end']-b-p if d else 2; continue
                k=a.fixed+(a.fixed&1) if a.fixed else {1:2,2:4,3:4,4:8,5:8,7:4,0:16}.get(E.vtype(a),2); out.append((p,'mvar',k,a)); p+=k; continue
        if p in P: out.append((p,'proc',2,P[p])); p+=2; continue
        d=arrdesc(r,b+p+2) if p+20<n else None
        if d and d['tot']>=d['el']: out.append((p,'marr?',d['end']-b-p,None,d)); p=d['end']-b; continue
        x=w(p); out.append((p,'?',2,x)); p+=2
    return out
if __name__=='__main__':
    import vbemit
    E=vbemit.Emit(sys.argv[1]); D=E.D; tot=0
    for m in D.e.mods:
        if m.o==0x88 or m.o not in D.base: continue
        L=walk(E,m.o); U=[t for t in L if t[1] in('?','marr?')]; tot+=len(U)
        st={D.e.procs[p.o].name:p for p in D.mprocs.get(m.o,[])}
        print('mod %x'%m.o,len(L),'unexplained',' '.join('%x:%s'%(t[0],'%04x'%t[3] if t[1]=='?' else 'arr%s'%t[4]['D']) for t in U)[:700])
    print(tot)
