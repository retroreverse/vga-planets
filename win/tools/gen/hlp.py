import struct,sys
d=open('ref/VPLHELP.HLP','rb').read()
def u(f,o): return struct.unpack_from('<'+f,d,o)
print(u('4i',0))
ds=u('i',4)[0]
def fil(o): a,b,c=u('iiB',o); return d[o+9:o+9+b]
def btree(b):
    m,fl,ps=struct.unpack_from('<HHH',b,0); st=b[6:22]; mz,ps_split,root,neg,tot,nl,n=struct.unpack_from('<HHHhHHi',b,22)
    pages=[b[38+i*ps:38+(i+1)*ps] for i in range(tot)]
    return ps,st,root,tot,nl,n,pages
ps,st,root,tot,nl,n,pg=btree(fil(ds)); F={}
def leafs(pages,root,nl):
    p=root
    for l in range(nl-1): p=struct.unpack_from('<h',pages[p],4)[0]
    while p!=-1: 
        un,cnt,prev,nxt=struct.unpack_from('<HhhH',pages[p],0); nxt=nxt if nxt!=0xffff else -1; yield cnt,pages[p][8:]; p=nxt
for c,b in leafs(pg,root,nl):
    o=0
    for i in range(c):
        e=b.index(0,o); F[b[o:e].decode()]=struct.unpack_from('<i',b,e+1)[0]; o=e+5
print({k:u('ii',v) for k,v in F.items()})
c=fil(F['|CTXOMAP']); n=struct.unpack_from('<H',c)[0]; M=[struct.unpack_from('<ii',c,2+8*i) for i in range(n)]
T={}
if '|TTLBTREE' in F:
    ps,st,root,tot,nl,n,pg=btree(fil(F['|TTLBTREE']))
    for c,b in leafs(pg,root,nl):
        o=0
        for i in range(c): k=struct.unpack_from('<i',b,o)[0]; e=b.index(0,o+4); T[k]=b[o+4:e].decode('latin1'); o=e+1
C={}
if '|CONTEXT' in F:
    ps,st,root,tot,nl,n,pg=btree(fil(F['|CONTEXT']))
    for c,b in leafs(pg,root,nl):
        for i in range(c): h,o=struct.unpack_from('<Ii',b,8*i); C.setdefault(o,[]).append(h)
import bisect
K=sorted(T)
CT={}
for i,o in M:
    j=bisect.bisect_right(K,o)-1; CT[i]=(T[K[j]] if j>=0 else None,C.get(o),o)
if __name__=='__main__':
    print(len(M),len(T),len(C))
    r=open('ref/WINPLAN.EXE','rb').read()
    for i in sorted(CT): print(i,CT[i])
