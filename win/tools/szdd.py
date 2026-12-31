#!/usr/bin/env python3
"""szdd.py IN OUT : expand a Microsoft COMPRESS (SZDD) file."""
import struct,sys
def expand(d):
    if d[:8]!=b'SZDD\x88\xf0\x27\x33': return d
    n=struct.unpack_from('<I',d,10)[0]; w=bytearray(b' '*4096); p=4080; o=bytearray(); i=14
    while len(o)<n and i<len(d):
        c=d[i]; i+=1
        for b in range(8):
            if len(o)>=n or i>=len(d): break
            if c>>b&1: x=d[i]; i+=1; o.append(x); w[p]=x; p=(p+1)&4095
            else:
                a=d[i]|(d[i+1]&0xf0)<<4; l=(d[i+1]&15)+3; i+=2
                for k in range(l):
                    x=w[(a+k)&4095]; o.append(x); w[p]=x; p=(p+1)&4095
    return bytes(o[:n])
if __name__=='__main__': open(sys.argv[2],'wb').write(expand(open(sys.argv[1],'rb').read()))
