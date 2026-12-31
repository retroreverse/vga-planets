"""ctx.py PROG ADDR...: generated BASIC around the statement at an address"""
import sys,qbout,qblib
G,O=qbout.make(sys.argv[1])
import mc
R=None
for a in sys.argv[2:]:
    a=int(a,16)
    p=max((p for p in G.procs.values() if p.a<=a),key=lambda p:p.a); x,r,e=G.result[p.a]
    s=[it for it in x.ir if it[0]=='br' and abs(it[3]-a)<60]
    L=open(qblib.H+'/work/gen/%s/%s.BAS'%(sys.argv[1],p.m['name']),encoding='cp437').read().split('\n')
    i=next(k for k,l in enumerate(L) if l.startswith(('SUB '+p.name,'FUNCTION '+p.name))); j=next(k for k in range(i,len(L)) if L[k] in('END SUB','END FUNCTION')); f=(a-p.a)/((p.ret or p.e)-p.a); k=int(i+(j-i)*f)
    print('=== %x in %s (%x..%x) guess line %d of %d..%d'%(a,p.name,p.a,p.ret or p.e,k,i,j)); w=int(__import__('os').environ.get('W',8)); print('\n'.join(L[max(i,k-w):k+w]))
