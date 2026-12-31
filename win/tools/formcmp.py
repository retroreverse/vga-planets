#!/usr/bin/env python3
"""formcmp.py BUILT REF [n]: compare compiled form resources control by control, property by property"""
import sys,os; H=os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0,H)
import vbform,collections; from hx import res
A,B=res(sys.argv[1]),res(sys.argv[2]); cm=vbform.CM(); N=int(sys.argv[3]) if len(sys.argv)>3 else 6
def flat(R,k):
    f=vbform.F(R[(10,k)],cm); r=f.parse(vbform.names(R,k+1)); L=[]
    def w(c,p): 
        L.append((p,c)); 
        for x in c['kids']: w(x,p+'/'+c['name'])
    w(r,''); return f,L
C=collections.Counter()
k=4
while (10,k) in B:
    if A.get((10,k))==B[(10,k)]: k+=2; continue
    try: fa,a=flat(A,k); fb,b=flat(B,k)
    except Exception as e: print(k,'ERR',e); k+=2; continue
    o=[]
    if fa.hdr!=fb.hdr or fa.n!=fb.n or (fa.size,fa.x,fa.y)!=(fb.size,fb.x,fb.y): o.append(('hdr',fa.hdr.hex(),fb.hdr.hex(),fa.n,fb.n,(fa.size,fa.x,fa.y),(fb.size,fb.x,fb.y)))
    if [c['name'] for _,c in a]!=[c['name'] for _,c in b]: o.append(('ORDER',[c['name'] for _,c in a][:12],[c['name'] for _,c in b][:12]))
    ix={(p,x['name'],x.get('index')):x for p,x in a}
    for q,y in b:
        p=q; x=ix.get((q,y['name'],y.get('index')))
        if x is None: o.append(('MISSING',y['name'])); continue
        if x['name']!=y['name']: continue
        X,Y=x['pre']+x['p'],y['pre']+y['p']
        if X!=Y:
            dx,dy=dict((n,v) for _,n,v in X),dict((n,v) for _,n,v in Y); s=lambda v:v if not isinstance(v,bytes) else f'<{len(v)}>{v[:12].hex()}'
            for n in list(dict.fromkeys(list(dx)+list(dy))):
                if dx.get(n,'-')!=dy.get(n,'-'): o.append((x['cls'],x['name'],x.get('index'),n,s(dx.get(n,'-')),s(dy.get(n,'-')))); C[(x['cls'],n)]+=1
            if dx==dy: o.append((x['name'],'prop order',[n for _,n,_ in X],[n for _,n,_ in Y]))
        if x['ev']!=y['ev']: o.append((x['name'],'events',[hex(v) for v in x['ev']],[hex(v) for v in y['ev']])); C['ev']+=1
        for z in('id','index','size','cls'):
            if x.get(z)!=y.get(z): o.append((x['name'],z,x.get(z),y.get(z))); C[z]+=1
    print('==',k,b[0][1]['name'],len(o)); 
    for x in o[:N]: print('   ',*x)
    k+=2
print(C.most_common(40))
