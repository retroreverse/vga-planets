"""Undo LINK /EXEPACK.  unexepack.py IN.EXE OUT.EXE (plain MZ with relocations)"""
import struct,sys
def unpack(d):
    h=struct.unpack_from('<14H',d); hp=h[4]*16
    end=h[2]*512-((512-h[1]) if h[1] else 0)
    ip,cs,ss,sp=h[10],h[11],h[7],h[8]; im=bytearray(d[hp:end]); base=cs*16
    v=struct.unpack_from('<8H',im,base) if ip==16 else struct.unpack_from('<9H',im,base)
    if ip==16: rip,rcs,mem,size,rsp,rss,dest,sig=v; skip=1
    else: rip,rcs,mem,size,rsp,rss,dest,skip,sig=v
    assert sig==0x4252,(v,)
    stub=im[base:base+size]
    # packed data grows downward from cs*16-(skip-1)*16
    src=base-(skip-1)*16; dst=dest*16
    out=bytearray(max(dst,src)); out[:src]=im[:src]
    p=src
    while im[p-1]==0xff: p-=1
    q=dst
    while True:
        op=im[p-1]; n=im[p-2]|0; n=struct.unpack_from('<H',im,p-3)[0]; p-=3
        if op&0xfe==0xb0: q-=n; p-=1; out[q:q+n]=bytes([im[p]])*n
        elif op&0xfe==0xb2: p-=n; q-=n; out[q:q+n]=im[p:p+n]
        else: raise ValueError(hex(op))
        if op&1: break
    out=out[:dst]
    k=stub.find(b'Packed file is corrupt')+22; rel=[]
    for s in range(16):
        n,=struct.unpack_from('<H',stub,k); k+=2
        for _ in range(n): rel.append((struct.unpack_from('<H',stub,k)[0],s*0x1000)); k+=2
    return bytes(out),rel,(rcs,rip,rss,rsp),dict(min=h[5],max=h[6],stub=bytes(stub[:len(stub)]),relend=k,memseg=mem,p=p,q=q,src=src,dst=dst)
def mz(im,rel,regs,mn=0,mx=0xffff):
    hp=(0x1c+4*len(rel)+15)//16+0; n=hp*16+len(im)
    b=bytearray(hp*16); struct.pack_into('<2s13H',b,0,b'MZ',n%512,(n+511)//512,len(rel),hp,mn,mx,regs[2],regs[3],0,regs[1],regs[0],0x1c,0)
    for i,r in enumerate(rel): struct.pack_into('<HH',b,0x1c+4*i,*r)
    return bytes(b)+im
if __name__=='__main__':
    d=open(sys.argv[1],'rb').read(); im,rel,regs,i=unpack(d); open(sys.argv[2],'wb').write(mz(im,rel,regs))
    s=i.pop('stub'); print(sys.argv[1],len(im),len(rel),'cs:ip %04x:%04x ss:sp %04x:%04x'%regs,i,len(s))
