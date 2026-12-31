"""qdis.py PROG START END: disassemble with runtime names"""
import sys,struct,qblib
I=qblib.Img(sys.argv[1]); im=I.im; M=qblib.md(); a,b=int(sys.argv[2],16),int(sys.argv[3],16)
while a<b:
    x=im[a]
    if x==0x9a:
        o,s=struct.unpack_from('<HH',im,a+1); t=s*16+o
        print('%05x  call %s'%(a,I.sym.get(t,'%04x:%04x'%(s,o)))); a+=5; continue
    if x==0xcd and 0x34<=im[a+1]<=0x3d:
        # emulator fpu
        q=bytes([0xd8+im[a+1]-0x34])+im[a+2:a+10] if im[a+1]<0x3c else bytes([im[a+2]|0xc0])+im[a+3:a+10]
        if im[a+1]==0x3d: print('%05x  fwait'%a); a+=2; continue
        for i in M.disasm(bytes(q),a,1): print('%05x  F %s %s'%(a,i.mnemonic,i.op_str)); a+=i.size+(1 if im[a+1]<0x3c else 2)
        continue
    for i in M.disasm(im[a:a+12],a,1): print('%05x  %s %s'%(a,i.mnemonic,i.op_str)); a+=i.size; break
    else: print('%05x  db %02x'%(a,x)); a+=1
