import sys,struct,collections,qblib,mc,et,omf
H=qblib.H
def reft(R,m):
    im=R.im; a=m['a']; e=min([x['a'] for x in R.P.mods if x['a']>a]+[len(im)]); n=m['len']; r=[]; p=a+n
    if m is R.P.mods[-1]: e=R.P.codeend+0x4000
    while p<e:
        v,l=struct.unpack_from('<HH',im,p)
        if l or v<0x30 or r and v<r[-1]: break
        r.append(v); p+=4
    return r
def ours(obj):
    o,_=omf.parse(obj); s=[g for g in o.segs[1:] if g['name'].endswith('_CODE')][0]; d=s['data']; fx={f[0]:f[5] for f in s['fix']}
    n=struct.unpack_from('<H',d,10)[0]+fx.get(10,0); return [struct.unpack_from('<H',d,k)[0]+fx.get(k,0) for k in range(n,len(d)-3,4)]
if __name__=='__main__':
    p=sys.argv[1]; R=mc.Ref(p)
    for m in R.P.mods:
        A=reft(R,m); B=ours(mc.comp(open(H+'/work/gen/%s/%s.BAS'%(p,m['name']),encoding='cp437').read(),m['name'],mc.opts(m)))
        a=collections.Counter(A);b=collections.Counter(B); print(m['name'],len(A),len(B))
        for x in sorted(set(a)|set(b)):
            if a[x]!=b[x]: print('  %x: orig %d ours %d'%(x,a[x],b[x]))
