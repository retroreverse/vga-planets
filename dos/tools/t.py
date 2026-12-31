"""t.py [opts]: compile BASIC from stdin (several programs separated by ----) and list the code"""
import sys,struct,re,pds,omf,qblib,tempfile,shutil
M=qblib.md()
def code(src,opts='/O/T/C:512/Fs/G2 '):
    d=tempfile.mkdtemp(dir=pds.H+'/work')
    try:
        open(d+'/T.BAS','wb').write(src.replace('\n','\r\n').encode('cp437')); f,out=pds.bc(d,'T',opts); return next(omf.lib(open(f,'rb').read())),out
    finally: shutil.rmtree(d)
def listing(m):
    s=[x for x in m.segs if x and x['name'].endswith('_CODE')][0]; d=s['data']; fx={f[0]:f for f in s['fix']}; a=0x30; r=[]
    while a<len(d):
        x=d[a]
        def sym(p):
            f=fx.get(p)
            if not f: return ''
            n=m.ext[f[4][1]] if f[4][0]==2 else m.segs[f[4][1]]['name'] if f[4][0]==0 else 'grp'
            v=struct.unpack_from('<H',d,p)[0]+f[5]; return ' {%s+%x}'%(n,v) if v or f[4][0]!=2 else ' {%s}'%n
        if x==0x9a and a+1 in fx: r.append('%04x  callf%s'%(a,sym(a+1))); a+=5; continue
        q=None
        if x==0xcd and 0x34<=d[a+1]<=0x3d:
            if d[a+1]==0x3d: r.append('%04x  fwait'%a); a+=2; continue
            q=bytes([0xd8+d[a+1]-0x34])+d[a+2:a+10] if d[a+1]<0x3c else bytes([0x26,d[a+2]|0xc0])+d[a+3:a+10]
        elif x==0x9b and 0xd8<=d[a+1]<=0xdf: q=d[a+1:a+10]
        i=next(M.disasm(bytes(q or d[a:a+12]),a,1),None)
        if not i: r.append('%04x  db %02x'%(a,x)); a+=1; continue
        n=i.size+(1 if q else 0); r.append('%04x  %s%s %s%s'%(a,'F ' if q else '',i.mnemonic,i.op_str,''.join(sym(p) for p in range(a,a+n)))); a+=n
    return r
if __name__=='__main__':
    o=(sys.argv[1] if len(sys.argv)>1 else '/O/T/C:512/Fs/G2')+' '
    for k,p in enumerate(sys.stdin.read().split('----\n')):
        try: m,out=code(p,o)
        except pds.BCError as e: print(e); continue
        print('==',k,[(g['name'],g['len']) for g in m.segs[1:] if g['len']]); print('\n'.join(listing(m)))
