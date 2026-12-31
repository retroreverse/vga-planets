#!/usr/bin/env python3
"""probe.py FILE.BAS : compile a one-module project and list p-code next to each source line (statement-begin opcodes delimit)."""
import sys,os,subprocess; H=os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0,H)
import pcdump as p
def build(src,name='PROBE',extra={},mak=None):
    fr=H+'/F1.FRM'
    if not extra and 'Form1' in src: extra={'F1.FRM':open(fr).read()}; mak='P.BAS\r\nF1.FRM\r\nProjWinSize=1,1,2,2\r\nProjWinShow=0\r\nTitle="P"\r\nExeName="P.EXE"\r\n'
    d=H+f'/../build/probe/{name}'; os.makedirs(d,exist_ok=True)
    for f in os.listdir(d): os.unlink(d+'/'+f)
    open(d+'/P.BAS','w',newline='',encoding='latin1').write('\r\n'.join(src.replace('\r','').split('\n')))
    for k,v in extra.items(): open(d+'/'+k,'wb').write(v if isinstance(v,bytes) else '\r\n'.join(v.split('\n')).encode('latin1'))
    open(d+'/P.MAK','w',newline='').write(mak or 'P.BAS\r\nProjWinSize=1,1,2,2\r\nProjWinShow=0\r\nTitle="P"\r\nExeName="P.EXE"\r\n')
    o=H+f'/../build/probe/{name}.exe'
    r=subprocess.run([H+'/vbmake.sh',d,'P.MAK',o,os.environ.get('T','14'),'PROBE'],capture_output=True,text=True)
    if r.returncode: print(r.stdout,r.stderr); sys.exit(1)
    return o
def segs(o): return [(n,x) for n,b,x,r in p.load(o)[1] if n>3 and not r]
def stm(x):
    S=[];
    for t in p.dec(x):
        if t[2]==0 or not S: S.append([])
        S[-1].append(t)
    return S
def fmt(t): return '%04x:%03x%s'%(t[1],t[2],'/%d'%t[3] if t[3] else '')+(('('+','.join(repr(z) if isinstance(z,bytes) else '%x'%z for z in t[4])+')') if t[4] else '') if t[2] is not None else '??%04x@%x'%(t[1],t[0])
if __name__=='__main__':
    src=open(sys.argv[1]).read()
    if src.startswith('FORM'):
        src=src.split('\n',1)[1]; mk='F1.FRM\r\nProjWinSize=1,1,2,2\r\nProjWinShow=0\r\nTitle="P"\r\nExeName="P.EXE"\r\n'
        o=build('',extra={'F1.FRM':open(H+'/F1.FRM').read()+src},mak=mk)
    else: o=build(src)
    import re
    src=re.sub(r'(?ims)^type .*?^end type\n','',src)
    L=[l for l in src.split('\n') if l.strip() and not re.match(r'\s*(sub|dim|static|function|option|global|declare|type|end type|def\w+|const)\b',l,re.I) and not l.startswith('@')]
    st=[]
    for n,x in segs(o): st+=stm(x)
    i=0
    for s in st:
        ind=''
        print((L[i] if i<len(L) else '--')[:60].ljust(44),'|',' '.join(fmt(t) for t in s)); i+=1
