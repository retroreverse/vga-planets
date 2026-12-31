import sys; sys.path.insert(0,'tools/gen')
from hn import *
FIX={0x2a:'Combat_laws_Rules',0x92:'Hidden_Mine_fields',0x9a:'Hull_help'}
N={}
for a in range(6,0x138,2):
    v=W(E.r,g+a); t=hlp.CT[v]; h=t[1]; m=[c for c in cands(t[0]) if H(c) in h]
    N[a]=FIX.get(a) or (m[0] if m else None)
if __name__=='__main__':
    print(sum(len(n)+4 for n in N.values() if n), 0xd02-0x15d, [hex(a) for a in N if not N[a]])
    base=0x340c+4+min(35,99)
    o=0; 
    for a,n in N.items():
        if n in('Mines','Factories') : print(n,hex(a),o,'f554' if n[0]=='F' else 'f54c')
        o+=len(n or 'x'*0)+4
    # offsets if module a6a's own path name is L long
    for L in range(20,45):
        s=0x340c+4+L; o=s; hit=[]
        for a,n in N.items():
            if o in(0x34cf,0x364c,0x3afc): hit.append((hex(a),n,hex(o)))
            o+=len(n or '')+4
        if hit: print(L,hit)
