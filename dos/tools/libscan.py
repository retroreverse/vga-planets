"""libscan.py IMAGE.UNP LIB...  find library code segments in a linked image (fixup bytes masked)"""
import sys,re,struct,omf
def load(f):
    d=open(f,'rb').read(); return d[struct.unpack_from('<H',d,8)[0]*16:]
def pat(sg):
    n=sg['len']; d_=sg['data']; mask=bytearray(sg['have'])
    for p,loc,mode,fr,tg,dp,sz in sg['fix']:
        for k in range(sz): 
            if p+k<n: mask[p+k]=0
        if loc==3 and p and d_[p-1] in(0x9a,0xea): mask[p-1]=0      # LINK /F rewrites far calls and jumps
    return mask
def find(im,sg):
    m=pat(sg); d=sg['data']; best=(0,0); i=0
    # longest unmasked run as anchor
    while i<len(m):
        if m[i]:
            j=i
            while j<len(m) and m[j]: j+=1
            if j-i>best[1]: best=(i,j-i)
            i=j
        else: i+=1
    if best[1]<4: return None
    a=bytes(d[best[0]:best[0]+best[1]]); p=-1; r=[]
    while 1:
        p=im.find(a,p+1)
        if p<0: break
        s=p-best[0]
        if s>=0 and s+len(m)<=len(im) and all(not m[k] or im[s+k]==d[k] for k in range(len(m))): r.append(s)
        if len(r)>3: break
    return r
if __name__=='__main__':
    im=load(sys.argv[1]); out=[]
    for f in sys.argv[2:]:
        for m in omf.lib(open(f,'rb').read()):
            for i,s in enumerate(m.segs):
                if not s or s['len']<8 : continue
                r=find(im,s)
                if r and sum(pat(s))>=8: out.append((r[0],s['len'],s['name'],m.name,r[1:],f.split('/')[-1]))
    out.sort(); e=0
    for a,n,nm,mn,o,f in out:
        if a>e: print('   gap %x..%x (%d)'%(e,a,a-e))
        print('%05x %5x %-12s %s %s %s'%(a,n,nm,mn,f,o or '')); e=max(e,a+n)
    print('end %x of %x'%(e,len(im)))
