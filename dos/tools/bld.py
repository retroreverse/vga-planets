"""bld.py NAME opts linkopts [libs]: compile src/NAME.BAS, link, compare with the reference"""
import sys,os,shutil,pds,struct,unexepack
H=pds.H
def crlf(s): return s.replace(b'\r\n',b'\n').replace(b'\n',b'\r\n')
def build(mods,exe,opts,lopts,libs,wd,srcdir=H+'/src',stubs=()):
    shutil.rmtree(wd,ignore_errors=True); os.makedirs(wd)
    for m in mods:
        open(wd+'/%s.BAS'%m,'wb').write(crlf(open(srcdir+'/%s.BAS'%m,'rb').read()))
        o,out=pds.bc(wd,m,opts[m] if isinstance(opts,dict) else opts)
        print(m,[l for l in out.splitlines() if 'Error' in l or 'Bytes' in l])
    pds.put(wd,*[x+'.OBJ' for x in stubs]); f,out=pds.link(wd,mods+list(stubs),exe,lopts,libs); return f,out
if __name__=='__main__':
    n=sys.argv[1]; f,out=build([n],n,sys.argv[2]+' ',sys.argv[3],['BCL71EFR.LIB'],H+'/work/b_'+n,stubs=sys.argv[4:]); print(out[-300:])
    d=open(f,'rb').read(); print(len(d))
    im,rel,regs,i=unexepack.unpack(d); i.pop('stub'); print(i,regs); open(H+'/work/unp/%s_N.UNP'%n,'wb').write(unexepack.mz(im,rel,regs,i['min'],i['max']))
