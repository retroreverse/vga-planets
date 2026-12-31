"""unpackall.py: unpack the reference programs (EXEPACK, and PKLITE before that) into work/unp for the decompiler"""
import os,struct,unexepack,pklite115
from pds import H
D='vp320/VP320D%d/%s.EXE'
R={'HOST22':'host32247/HOST.EXE','HOST20':D%(1,'HOST'),'INSTALL':'vp320/INSTALL.EXE','NAMERACE':D%(2,'NAMERACE')}
for d,l in(1,'MASTER HCONFIG SENDMESS CPLAYER'),(3,'MAKETURN PLANETS RCONFIG REF UNPACK VCR'):
    for n in l.split(): R[n]=D%(d,n)
if __name__=='__main__':
    U=H+'/work/unp/'; os.makedirs(U,exist_ok=True)
    for n,f in sorted(R.items()):
        d=open(H+'/ref/'+f,'rb').read()
        if struct.unpack_from('<14H',d)[12]==0x52:       # PKLITE; the packed image gets a linker header again
            import pkh; d=pkh.unpklite(d); open(U+n+'.EXEPACKED','wb').write(d)
        im,rel,regs,i=unexepack.unpack(d); open(U+n+'.UNP','wb').write(unexepack.mz(im,rel,regs,i['min'],i['max']))
        print('%-9s image %6d  %4d relocations  entry %x:%x'%(n,len(im),len(rel),*regs[:2]))
