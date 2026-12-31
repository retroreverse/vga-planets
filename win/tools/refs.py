#!/usr/bin/env python3
"""refs.py OUTDIR : extract pristine reference copies from the read-only release archives."""
import sys,os,zipfile,hashlib; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from szdd import expand
A=os.path.join(os.environ.get('RETRO_WORKSPACE', '.'), 'research/door-trials/classic-doors/vga-planets/')
def main(out):
    os.makedirs(out,exist_ok=True); r={}
    r['WINPLAN.EXE']=zipfile.ZipFile(A+'WP352007.zip').read('WINPLAN.EXE')
    z=zipfile.ZipFile(A+'winp35.zip')
    r['WINPLAN35.EXE']=expand(z.read('WINPLAN.EX_'))
    ext={'VB_':'VBX','DL_':'DLL','EX_':'EXE','IC_':'ICO','BA_':'BAS','DA_':'DAT','NM_':'NM','XX_':'DLL','HL_':'HLP'}
    for n in z.namelist():
        if n in('WINPLAN.EX_','SETUP.EXE'): continue
        b,e=n.rsplit('.',1); r[b.upper()+'.'+ext.get(e.upper(),e.upper())]=expand(z.read(n))
    for n,d in sorted(r.items()):
        open(f'{out}/{n}','wb').write(d); print(f'{n:14} {len(d):8} {hashlib.sha256(d).hexdigest()}')
if __name__=='__main__': main(sys.argv[1])
