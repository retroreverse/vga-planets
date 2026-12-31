import struct
class Mod: pass
def records(d,o=0):
    while o<len(d):
        t=d[o]
        if t==0: o+=1; continue
        n=struct.unpack_from('<H',d,o+1)[0]
        yield o,t,d[o+3:o+2+n]
        o+=3+n
        if t in(0x8a,0x8b): return
def idx(b,p):
    if b[p]&0x80: return ((b[p]&0x7f)<<8)|b[p+1],p+2
    return b[p],p+1
def parse(d,o=0):
    m=Mod();m.name='';m.lnames=[''];m.segs=[None];m.ext=[None];m.pub=[];m.grp=[None];m.comm=[];m.coment=[];m.lpub=[]
    cur=None;end=o
    for off,t,b in records(d,o):
        end=off+3+len(b)+1
        if t==0x80: m.name=b[1:1+b[0]].decode('latin1')
        elif t==0x88: m.coment.append(bytes(b))
        elif t in(0x96,):
            p=0
            while p<len(b): m.lnames.append(b[p+1:p+1+b[p]].decode('latin1'));p+=1+b[p]
        elif t in(0x98,0x99):
            a=b[0];p=1
            if a>>5==0:p+=3
            ln=struct.unpack_from('<H',b,p)[0];p+=2
            if a&2: ln=65536
            n,p=idx(b,p);c,p=idx(b,p)
            m.segs.append(dict(name=m.lnames[n],cls=m.lnames[c],align=a>>5,comb=(a>>2)&7,len=ln,data=bytearray(ln),have=bytearray(ln),fix=[]))
        elif t==0x9a:
            n,p=idx(b,0);l=[]
            while p<len(b): p+=1;i,p=idx(b,p);l.append(i)
            m.grp.append((m.lnames[n],l))
        elif t in(0x8c,0xb4):
            p=0
            while p<len(b):
                n=b[p+1:p+1+b[p]].decode('latin1');p+=1+b[p];_,p=idx(b,p);m.ext.append(n)
        elif t==0xb0:
            p=0
            while p<len(b):
                n=b[p+1:p+1+b[p]].decode('latin1');p+=1+b[p];_,p=idx(b,p);dt=b[p];p+=1
                def cl(p):
                    v=b[p]
                    if v<=128:return v,p+1
                    k={0x81:2,0x84:3,0x88:4}[v];return int.from_bytes(b[p+1:p+1+k],'little'),p+1+k
                if dt==0x61: c,p=cl(p);s,p=cl(p);s=(c,s)
                else: s,p=cl(p)
                m.ext.append(n);m.comm.append((n,dt,s))
        elif t in(0x90,0x91,0xb6):
            g,p=idx(b,0);s,p=idx(b,p)
            if s==0:p+=2
            while p<len(b):
                n=b[p+1:p+1+b[p]].decode('latin1');p+=1+b[p];of=struct.unpack_from('<H',b,p)[0];p+=2;_,p=idx(b,p)
                (m.lpub if t==0xb6 else m.pub).append((n,s,of))
        elif t==0xa0:
            s,p=idx(b,0);of=struct.unpack_from('<H',b,p)[0];p+=2
            x=b[p:];sg=m.segs[s];sg['data'][of:of+len(x)]=x;sg['have'][of:of+len(x)]=b'\1'*len(x);cur=(s,of)
        elif t==0xa2:
            s,p=idx(b,0);of=struct.unpack_from('<H',b,p)[0];p+=2
            def blk(p):
                r,c=struct.unpack_from('<HH',b,p);p+=4
                if c==0: n=b[p];return b[p+1:p+1+n]*r,p+1+n
                o=b''
                for _ in range(c): x,p=blk(p);o+=x
                return o*r,p
            out=b''
            while p<len(b): x,p=blk(p);out+=x
            sg=m.segs[s];sg['data'][of:of+len(out)]=out;sg['have'][of:of+len(out)]=b'\1'*len(out);cur=(s,of)
        elif t==0x9c:
            p=0
            m.__dict__.setdefault('thr',{})
            while p<len(b):
                if not b[p]&0x80:
                    v=b[p];p+=1;meth=(v>>2)&7;ix=0
                    if not(v&0x40) or meth<3: ix,p=idx(b,p)
                    m.thr[(v>>6&1,v&3)]=(meth,ix)
                else:
                    l=(b[p]<<8)|b[p+1];p+=2;f=b[p];p+=1
                    if f&0x80: fr=m.thr[(1,f>>4&3)]
                    else:
                        fm=f>>4&7;fi=0
                        if fm<3: fi,p=idx(b,p)
                        fr=(fm,fi)
                    if f&8: tm=m.thr[(0,f&3)]; tg=(tm[0]&3,tm[1])
                    else: ti,p=idx(b,p);tg=(f&3,ti)
                    dp=0
                    if not f&4: dp=struct.unpack_from('<H',b,p)[0];p+=2
                    loc=l>>10&15;sz={0:1,1:2,2:2,3:4,4:1,5:2,9:4,11:6,13:4}[loc]
                    m.segs[cur[0]]['fix'].append((cur[1]+(l&0x3ff),loc,l>>14&1,fr,tg,dp,sz))
        elif t in(0x8a,): pass
    return m,end
def lib(d):
    if d[0]!=0xf0: yield parse(d)[0];return
    pg=struct.unpack_from('<H',d,1)[0]+3
    dic=struct.unpack_from('<I',d,3)[0];o=pg
    while o<dic:
        if d[o]==0xf1:break
        if d[o]!=0x80: o+=pg;continue
        m,e=parse(d,o);yield m
        o=(e+pg-1)//pg*pg
def masked(sg):
    m=bytearray(sg['have'])
    for f in sg['fix']: m[f[0]:f[0]+f[6]]=b'\0'*f[6]
    return m
def find(img,sg,lo=0,hi=None):
    """all offsets where seg matches with fixups masked"""
    m=masked(sg);d=sg['data'];n=len(d)
    # longest unmasked run
    best=(0,0);i=0
    while i<n:
        if m[i]:
            j=i
            while j<n and m[j]:j+=1
            if j-i>best[1]-best[0]:best=(i,j)
            i=j
        else:i+=1
    if best[1]-best[0]<4:return []
    pat=bytes(d[best[0]:best[1]]);r=[];p=img.find(pat,lo)
    while p>=0:
        s=p-best[0]
        if s>=0 and s+n<=len(img) and all(not m[k] or img[s+k]==d[k] for k in range(n)): r.append(s)
        p=img.find(pat,p+1)
    return r
