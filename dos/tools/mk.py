"""mk.py NAME ["link options"] [stubs...]: compile work/gen/NAME/*.BAS (in module order), link, compare with work/unp or the reference"""
import sys,os,shutil,pds,unexepack,bld,qbcfg,mc,unpackall
from qbdec import Prog
H=pds.H
def main(n,lopts,stubs,libs=('BCL71EFR.LIB',)):
    P=Prog(n); wd=H+'/work/b_'+n; mods=[m['name'] for m in P.mods]
    f,out=bld.build(mods,n,{m['name']:mc.FL[m['flags']]+' ' for m in P.mods},lopts,list(libs),wd,H+'/work/gen/'+n,stubs)
    d=open(f,'rb').read(); print([l for l in out.splitlines() if 'rror' in l or 'arning' in l])
    if '/EX' in lopts:
        im,rel,regs,i=unexepack.unpack(d); i.pop('stub'); open(H+'/work/unp/%s_N.UNP'%n,'wb').write(unexepack.mz(im,rel,regs,i['min'],i['max']))
        r=open(H+'/work/unp/%s.UNP'%n,'rb').read(); a=open(H+'/work/unp/%s_N.UNP'%n,'rb').read()
        e=sum(x!=y for x,y in zip(a,r)); print(n,lopts,stubs,'unpacked',len(a),len(r),'differing bytes',e,'first %x'%next((k for k,(x,y) in enumerate(zip(a,r)) if x!=y),0))
    s=H+'/work/syms_%s_N.pkl'%n; os.path.exists(s) and os.unlink(s)
    c=H+'/work/unp/%s.EXEPACKED'%n; ref=open(c if os.path.exists(c) else H+'/ref/'+unpackall.R[n],'rb').read(); print('SAME' if ref==d else 'DIFFERENT',len(d),len(ref)); return d==ref
if __name__=='__main__':
    a=sys.argv[1:]; main(a[0],a[1] if len(a)>1 else '/EX',a[2:])
