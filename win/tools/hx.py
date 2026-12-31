def hx(x,o=0,n=1<<30):
    for i in range(o,min(len(x),o+n),16): print('%04x %-39s %s'%(i,' '.join(x[j:j+2].hex() for j in range(i,min(i+16,len(x)),2)),''.join(chr(c) if 32<=c<127 else '.' for c in x[i:i+16])))
def res(p):
    import struct; a=open(p,'rb').read(); w=lambda o:struct.unpack_from('<H',a,o)[0]; n=w(0x3c); o=n+w(n+0x24); rs=w(o); o+=2; R={}
    while w(o):
        t,c=w(o),w(o+2); o+=8
        for k in range(c): R[(t&0x7fff,w(o+6)&0x7fff)]=a[w(o)<<rs:(w(o)+w(o+2))<<rs]; o+=12
    return R
