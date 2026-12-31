"""undo PKLITE 1.15 of a reference file"""
import struct,pklite115 as p
from pkd import stream
def link(im,ent,mn): 
    n=len(im)+512; ss,sp,cs,ip=ent
    return struct.pack('<16H',0x5a4d,n%512,(n+511)//512,0,32,mn,0xffff,ss,sp,0,ip,cs,30,0,1,0).ljust(512,b'\0')+im
def unpklite(o):
    im=p.unpack_exe(o)['img'] if o[0x1d]&0x10 else stream(o,0x310,0)[0]
    ent=struct.unpack_from('<4H',o,len(o)-8); return link(im,ent,ent[0]+ent[1]//16-(len(im)+15)//16)
