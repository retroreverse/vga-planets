import os
import pklite115 as p,struct,glob
def stream(data,off,dec=True):
    b=p.Bits(data,off); o=0; L=[(0,b.p,'')]; out=bytearray()
    while 1:
        if not b.bit():
            n=b.n; c=b.byte(); out.append(c^n if dec else c); o+=1
        else:
            ln=b.code(p.ILLEN)
            if ln==25:
                x=b.byte()
                if x==0xfe: L.append((o,b.p,'s')); continue
                if x==0xff: break
                ln+=x
            hi=0
            if ln!=2: hi=b.code(p.IOFF)
            f=hi<<8|b.byte(); o+=ln
            for _ in range(ln): out.append(out[-f])
        L.append((o,b.p,''))
    return bytes(out),L,b.p
if __name__=='__main__':
    F=[('../ref/vp320/d3/ref.exe',0x320,1),('../ref/vp320/d1/host.exe',0x320,1),('../ref/h32247/HOST.EXE',0x320,1),('../ref/vp320/d1/hconfig.exe',0x310,0)]+[(f,0x320,1) for f in glob.glob(os.path.join(os.environ.get('RETRO_WORKSPACE', '.'), 'reconstructions/dosdoors/the-pit/ref/*/*.EXE')) if open(f,'rb').read()[0x1c:0x1e]==b'\x0f\x31']
    for f,off,dec in F:
        data=open(f,'rb').read(); im,L,e=stream(data,off,dec); N=len(im); tot=struct.unpack_from('<H',data,0x61 if dec else 0x81)[0]
        m=max(((e-i)-(N-q),q,i) for q,i,_ in L)
        print(f[-14:],N,hex(e),len(data)-e,'d',m,m[0]/16,'X',tot-16-(N+15)//16,'entry',struct.unpack_from('<4H',data,len(data)-8))
    open('../work/unp/HCONFIG.img','wb').write(stream(open(F[3][0],'rb').read(),0x320,0)[0])
