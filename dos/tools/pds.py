"""Compile and link with BASIC PDS 7.1 under emu2."""
import os,subprocess
H=os.path.dirname(os.path.dirname(os.path.abspath(__file__))); TC=os.environ.get('BASTC',H+'/toolchain/pds71'); EMU=H+'/toolchain/bin/emu2'
class BCError(Exception): pass
def run(cwd,args,timeout=600):
    r=subprocess.run([EMU]+args,cwd=cwd,stdin=subprocess.DEVNULL,capture_output=True,timeout=timeout,env=dict(os.environ,EMU2_DRIVE_C=cwd,EMU2_DEFAULT_DRIVE='C'))
    return (r.stdout+r.stderr).decode('cp437','replace')
def put(cwd,*n):
    for f in n:
        if not os.path.exists(cwd+'/'+f): os.symlink(TC+'/'+f,cwd+'/'+f)
def rename(cwd,n):
    f=[x for x in os.listdir(cwd) if x.upper()==n]
    if f and f[0]!=n: os.rename(cwd+'/'+f[0],cwd+'/'+n)
    return bool(f)
def rm(cwd,n):
    for x in os.listdir(cwd):
        if x.upper()==n: os.unlink(cwd+'/'+x)
def bc(cwd,mod,opts,lst=False):
    put(cwd,'BC.EXE'); rm(cwd,mod+'.OBJ')
    out=run(cwd,['BC.EXE',mod+'.BAS'+opts,mod+'.OBJ'+(','+mod+'.LST' if lst else ',NUL')+';'])
    if '0 Severe' not in out or not rename(cwd,mod+'.OBJ'): raise BCError(out)
    if lst: rename(cwd,mod+'.LST')
    return cwd+'/'+mod+'.OBJ',out
def link(cwd,objs,exe,opts,libs):
    put(cwd,'LINK.EXE',*[l for l in libs if os.path.exists(TC+'/'+l)]); rm(cwd,exe+'.EXE')
    open(cwd+'/L.RSP','wb').write((opts+' '+'+'.join(objs)+'\r\n%s.EXE\r\n%s.MAP\r\n%s;\r\n'%(exe,exe,'+'.join(libs))).encode())
    out=run(cwd,['LINK.EXE','@L.RSP'])
    if not rename(cwd,exe+'.EXE'): raise BCError(out)
    rename(cwd,exe+'.MAP')
    return cwd+'/'+exe+'.EXE',out
