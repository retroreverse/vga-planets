#!/usr/bin/env python3
"""build.py [--keep-wine] [NAME...] : clean rebuild of the four WinPlan programs from source with the period Visual Basic 3.0.

1. deletes ref/, out/, build/ (every generated file, Wine prefix included unless --keep-wine)
2. extracts fresh reference copies from the read-only release archives
3. creates a private Wine prefix with VB 3.0, the design-time fonts and the licence files found in toolchain/
4. compiles src/<NAME> with VB.EXE /make; the EXE is copied out as VB wrote it, nothing is patched
5. compares with `cmp -s` and part by part (segments, relocations, resources); report in out/REPORT.txt

WINPLAN needs toolchain/TIPS.LIC (Mabry ToolTips design licence). The recovered
file lets VB load the original TIPS1.VBX and compile the real WINPLAN.EXE."""
import os,sys,re,shutil,subprocess,hashlib,collections,contextlib,io
P=os.path.dirname(os.path.abspath(__file__)); os.chdir(P); sys.path.insert(0,P+'/tools')
CLIENT=os.path.normpath(P+'/../../../wg-cs-client'); VB=CLIENT+'/toolchain'; C=P+'/build/wine/drive_c'
JOBS={'VSHIP':('VSHIP.MAK','PLANETS/VB/SHIP'),'SHIPS':('SHIPS.MAK','PLANETS/VB/SHIP'),'SETUP1':('SETUP1.MAK','PLANETS/VB/SETUPKIT/SETUP1'),'WINPLAN':('WINPLAN.MAK','PLANETS/WINPLAN')}
sha=lambda f:hashlib.sha256(open(f,'rb').read()).hexdigest()
def sh(cmd,quiet=True): return subprocess.run(['bash','-c',f'. {P}/tools/env.sh; {cmd}'],stdout=subprocess.DEVNULL if quiet else None,stderr=subprocess.DEVNULL if quiet else None,stdin=subprocess.DEVNULL).returncode
def clean(keep):
    for d in('ref','out'): shutil.rmtree(d,ignore_errors=True)
    if os.path.isdir('build'):
        for f in os.listdir('build'):
            if keep and f=='wine': continue
            q='build/'+f; shutil.rmtree(q) if os.path.isdir(q) and not os.path.islink(q) else os.unlink(q)
    os.makedirs('build',exist_ok=True); os.makedirs('out')
def prefix():
    if os.path.isdir(C+'/vb3'): return
    print('creating the Wine prefix ...',flush=True)
    if sh('wineboot -i && wineserver -w'):
        raise RuntimeError('wineboot failed; check tools/env.sh and build/xvnc.log')
    s=C+'/windows/syswow64'
    for d in(C+'/vb3',C+'/windows/system',C+'/windows/Fonts',s): os.makedirs(d,exist_ok=True)
    for f in 'vb.exe vb.lic vboa300.dll'.split(): shutil.copy(f'{VB}/vb3/{f}',C+'/vb3/')
    for f in 'vb.lic vbrun300.dll msafinx.dll msabc110.dll msaes110.dll msajt110.dll vbdb300.dll'.split():
        if os.path.exists(f'{VB}/vb3/{f}'): shutil.copy(f'{VB}/vb3/{f}',s)
    for f in os.listdir('toolchain'):
        if f.upper().endswith('.LIC'):
            for d in(s,C+'/windows/system',C+'/windows',C+'/vb3'): shutil.copy('toolchain/'+f,d)
    reg=[('HKCU\\Software\\Wine\\WineDbg','ShowCrashDialog','REG_DWORD','0'),
         ('HKCU\\Control Panel\\International','iNegCurr','REG_SZ','1')]   # 0 makes CSTEXT call lstrcat with a null pointer
    for x,k in(('serife.fon','MS Serif 8,10,12,14,18,24 (VGA res)'),('sserife.fon','MS Sans Serif 8,10,12,14,18,24 (VGA res)'),('cour.ttf','Courier New (TrueType)'),('arial.ttf','Arial (TrueType)'),('times.ttf','Times New Roman (TrueType)')):
        src_f = 'toolchain/'+x if os.path.exists('toolchain/'+x) else f'{VB}/fonts/{x}'
        shutil.copy(src_f,C+'/windows/Fonts/')
        for r in('Windows','Windows NT'): reg.append((f'HKLM\\Software\\Microsoft\\{r}\\CurrentVersion\\Fonts',k,'REG_SZ',x))
    for a,b,c,d in reg: sh(f"wine reg add '{a}' /v '{b}' /t {c} /d '{d}' /f")
    sh('wineserver -k; sleep 1')
def stage(n,notips=False):
    d=f'build/stage/{n}'+('-NOTIPS' if notips else ''); shutil.rmtree(d,ignore_errors=True); shutil.copytree('src/'+n,d)
    if n=='WINPLAN':
        for f in os.listdir('src/vbx'): shutil.copy('src/vbx/'+f,d)
        if notips:
            for f in os.listdir(d):
                if not f.endswith(('.FRM','.MAK')): continue
                t=open(f'{d}/{f}','rb').read().decode('latin1')
                u=re.sub(r'(?ms)^( *)Begin MabryTips (\w+) .*?^\1End\r\n',lambda m:f'{m[1]}Begin Timer {m[2]} \r\n{m[1]}   Interval = 0\r\n{m[1]}   Left = 0\r\n{m[1]}   Top = 0\r\n{m[1]}End\r\n',t).replace('TIPS1.VBX\r\n','')
                if u!=t: open(f'{d}/{f}','wb').write(u.encode('latin1'))
    return d
def make(n,notips=False):
    out=f'out/{n}'+('-NOTIPS' if notips else '')+'.EXE'; mak,cdir=JOBS[n]
    sh(f"tools/vbmake.sh {stage(n,notips)} {mak} {out} 90 '{cdir}'"); return out if os.path.exists(out) else None
def compare(out,ref):
    import resid,pcdump; from hx import res
    b=io.StringIO()
    with contextlib.redirect_stdout(b): resid.main(out,ref)
    A,B=pcdump.load(out)[1],pcdump.load(ref)[1]; B={n:(x,r) for n,_,x,r in B}; R,S=res(out),res(ref)
    seg=[n for n,_,x,r in A if (x,r)==B.get(n)]; rs=[k for k in S if R.get(k)==S[k]]
    return len(seg),len(B),[n for n in B if n not in seg],len(rs),len(S),b.getvalue()
def main():
    a=sys.argv[1:]; keep='--keep-wine' in a; want=[x.upper() for x in a if x[0]!='-'] or list(JOBS); clean(keep)
    import refs
    with contextlib.redirect_stdout(io.StringIO()): refs.main('ref')
    prefix(); L=[]; D=[]
    def say(t): print(t,flush=True); L.append(t)
    tips=any(f.upper()=='TIPS.LIC' for f in os.listdir('toolchain'))
    for n in want:
        ref=f'ref/{n}.EXE'; todo=[False] if n!='WINPLAN' or tips else [True]
        if n=='WINPLAN' and not tips: say('WINPLAN.EXE     NOT BUILT: toolchain/TIPS.LIC is missing, VB 3.0 refuses to load TIPS1.VBX')
        for nt in todo:
            out=make(n,nt)
            if not out: say(f'{n}{"-NOTIPS" if nt else ""}: NO OUTPUT, see build/vbmake.png'); continue
            rc=subprocess.run(['cmp','-s',out,ref]).returncode; s1,s0,sd,r1,r0,det=compare(out,ref); t=re.search(r"total (\{.*?\}).*?unexplained (\d+)",det)
            say(f'{out[4:]:18} {os.path.getsize(out):8} B  sha256 {sha(out)}\n{"  reference":18} {os.path.getsize(ref):8} B  sha256 {sha(ref)}')
            say(f'  cmp -s exit {rc}; identical segments {s1}/{s0} (different: {sd}), identical resources {r1}/{r0}; differing bytes by class {t[1]}, outside the known classes {t[2]}')
            D.append(det)
    open('out/REPORT.txt','w').write('\n'.join(L)+'\n\n'+'\n'.join(re.sub(r' C \{.*','',d) for d in D)); sh("wineserver -k; pkill -f 'Xvnc :78'")
if __name__=='__main__': main()
