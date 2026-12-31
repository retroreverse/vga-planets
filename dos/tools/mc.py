"""mc.py PROG [MODULE] [-v proc...]: compile work/gen/PROG/MODULE.BAS and compare it procedure by procedure"""
import sys,os,struct,re,difflib,tempfile,shutil
import pds,omf,qblib,qbcfg
from qbdec import Prog
H=qblib.H; MD=qblib.md()
def canon(n):
    """runtime entry points with two names"""
    return re.sub(r'^(B\$(?:FIX|SGN|INT|TAN|COS|SIN|ATN|LOG|EXP|POW))4$',r'\g<1>8',n).replace('B$FMKS','B$FMKL').replace('B$SAS1','B$SASS').replace('B$HAR1','B$HARY')
FL={0x1284:'/O/Ot/T/C:512/Fs/G2',0x12c4:'/O/Ot/T/C:512/Fs/G2/E',0x12e4:'/O/Ot/T/C:512/Fs/G2/E/X'}
def comp(text,mod,opts):
    t=tempfile.mkdtemp(prefix='mc',dir=H+'/work')
    try:
        open(t+'/%s.BAS'%mod,'wb').write(text.replace('\r','').replace('\n','\r\n').encode('cp437'))
        o,w=pds.bc(t,mod,opts+' '); return open(o,'rb').read()
    finally: shutil.rmtree(t)
def dis(im,a):
    """(mnemonic, operand text, size)"""
    if im[a]==0xcd and 0x34<=im[a+1]<=0x3d:
        if im[a+1]==0x3d: return 'fwait','',2
        b=(bytes([0x26,0xd8|(im[a+2]&7)])+im[a+3:a+10]) if im[a+1]==0x3c else bytes([0xd8+im[a+1]-0x34])+im[a+2:a+10]
        c=next(MD.disasm(bytes(b),a,1),None)
        if c: return 'F '+c.mnemonic,c.op_str,c.size+1
    c=next(MD.disasm(bytes(im[a:a+12]),a,1),None)
    if not c: return 'db','%02x'%im[a],1
    return c.mnemonic,c.op_str.replace('word ptr ',''),c.size
BSEG={}
class Ref:
    def __init__(s,prog):
        s.P=P=Prog(prog); P.codeend=qbcfg.END[prog]; P.scan(); s.im=P.im; s.syms=dict(P.syms)
        cfg=qbcfg.CFG[prog]; s.syms.update(cfg.get('syms',{})); s.names={a:n for a,n in cfg.get('procs',{}).items()}
        for a,v in cfg.get('ext',{}).items(): s.syms[a]=v[0].upper()
        for p in P.procs.values(): s.syms[p.a]=s.names.get(p.a,p.name).upper()
        s.cache={}; s.alt={}
        q=re.search(rb'\x8e\x06(..)\x26(?:\x8a\x1f|\x88\x07)',bytes(P.im[:P.codeend]),re.S)
        if q: BSEG[id(s)]=struct.unpack('<H',q[1])[0]
    def const(s,m,v,mn,t):
        dg=s.P.dg
        if mn=='mov' and t[:3]=='si,': return 'K'+bytes(dg[v:v+8]).hex()
        if 'dword' in t: return 'K'+bytes(dg[v:v+4]).hex()
        if 'qword' in t: return 'K'+bytes(dg[v:v+8]).hex()
        try: return 'S'+repr(s.P.cstr(v))
        except Exception: pass
        if '[' in t: return 'W'+bytes(dg[v:v+2]).hex()
    def listing(s,p):
        if p.a in s.cache: return s.cache[p.a]
        P=s.P; m=p.m; r=[]; a=p.a; e=p.e
        while a<e:
            i=P.dis(a) if s.im[a] in(0x9a,0x90) else None
            if i and i.op=='callf': r.append((a,'call '+canon(s.syms.get(i.t,'%x'%i.t)))); a=i.end; continue
            mn,t,n=dis(s.im,a)
            if mn[0]=='j' or mn=='call': t='.'
            else:
                def f(q):
                    v=int(q.group(),16)
                    if P.isconst(m,v): return s.const(m,v,mn,t) or q.group()
                    return q.group()
                t0=t; t2=re.sub(r'\b0x[0-9a-f]+\b',f,t) if 'bp' not in t else t
                t=t2
                if t!=t0: s.alt[a]=mn+' '+t0
            r.append((a,mn+' '+t)); a+=n
        for k in range(len(r)-1):       # code addresses
            if re.match('mov [a-z]+, 0x|push 0x',r[k][1]) and (r[k+1][1]=='call B$GOSA' or any('B$OEGA' in x[1] for x in r[k+1:k+4]) and int(r[k][1].split('0x')[1],16)>=0x30): r[k]=(r[k][0],r[k][1].split(' 0x')[0]+' CODE')
        s.cache[p.a]=r; return r
class Obj:
    def __init__(s,R,m,obj):
        s.R=R;s.m=m; o,_=omf.parse(obj); s.o=o; seg={g['name']:g for g in o.segs[1:]}
        s.code=[g for g in o.segs[1:] if g['name'].endswith('_CODE')][0]; s.d=bytearray(s.code['data']); s.seg=seg
        base={'BC_DATA':m['data'],'BC_CN':m['cn'],'BC_DS':m['ds'],'BC_FT':m['ft'],'COMMON':m['com']}; s.fx={}; s.far={}
        for p,loc,mode,fr,tg,dp,sz in s.code['fix']:
            if loc==3:
                s.far[p]=canon(o.ext[tg[1]].upper()) if tg[0]==2 else ('@',struct.unpack_from('<H',s.d,p)[0]+dp)
            elif loc==1:
                v=struct.unpack_from('<H',s.d,p)[0]+dp
                if tg[0]==0: n=o.segs[tg[1]]['name']
                elif tg[0]==1: n='COMMON'
                else: n=o.ext[tg[1]]
                s.fx[p]=(n,v)
                if n.endswith('_CODE'): struct.pack_into('<H',s.d,p,v&0xffff)
                if n=='b$seg' and p>1: struct.pack_into('<H',s.d,p,BSEG.get(id(R),0))
                if n in base: struct.pack_into('<H',s.d,p,(v+base[n])&0xffff)
        pub={x[2]:x[0].upper() for x in o.pub}
        s.heads=sorted(p-1-6 for p,t in s.far.items() if s.d[p-1]==0x9a and t in('B$ENRA','B$ENSA') and s.d[p-4]==0xbb and s.d[p-7]==0xb9)
        s.ends={h:h+struct.unpack_from('<H',s.d,h-2)[0] for h in s.heads}
        s.pub=pub
        for h in s.heads:
            for q in range(h,h+0): pass
        s.pn={}
        # local procedures are called through a segment-relative fixup
        for p,t in list(s.far.items()):
            if isinstance(t,tuple): s.far[p]=pub.get(t[1],'%x'%t[1])
    def names(s): return {h:s.pub.get(h) for h in s.heads}
    def cn(s,c,mn,t):
        d=s.seg['BC_CN']['data']
        if mn=='mov' and t[:3]=='si,': return 'K'+bytes(d[c:c+8]).hex()
        if 'dword' in t: return 'K'+bytes(d[c:c+4]).hex()
        if 'qword' in t: return 'K'+bytes(d[c:c+8]).hex()
        if '[' in t: return 'W'+bytes(d[c:c+2]).hex()
        n=struct.unpack_from('<H',d,c+6)[0]; return 'S'+repr(bytes(d[c+8:c+8+n]))
    def listing(s,a,e):
        r=[]; d=s.d
        while a<e:
            if d[a]==0x9a and a+1 in s.far: r.append((a,'call '+s.far[a+1])); a+=5; continue
            if d[a]==0x90 and d[a+1]==0x0e and d[a+2]==0xe8 and a+3 in s.fx: r.append((a,'call '+s.fx[a+3][0])); a+=5; continue
            mn,t,n=dis(d,a)
            if mn[0]=='j' or mn=='call': t='.'
            else:
                for q in range(a,a+n):
                    if q in s.fx and s.fx[q][0].endswith('_CODE'): t=re.sub(r'0x[0-9a-f]+$','CODE',t)
                    if q in s.fx and s.fx[q][0]=='BC_CN':
                        c=s.fx[q][1]; v=c+s.m['cn']; w=s.cn(c,mn,t); t=re.sub(r'\b%s\b|\b%d\b'%(hex(v),v),lambda z:w,t)
            r.append((a,mn+' '+t)); a+=n
        return r
def diff(A,B):
    a=[x[1] for x in A];b=[x[1] for x in B]
    return [z for z in difflib.SequenceMatcher(None,a,b,autojunk=False).get_opcodes() if z[0]!='equal']
def alt(R,A,B):
    b={x[1] for x in B}; return [(a,R.alt[a]) if a in R.alt and t not in b and R.alt[a] in b else (a,t) for a,t in A]
def opts(m): return FL[m['flags']]
def compare(R,m,text):
    """[(proc, original listing, our listing)]"""
    O=Obj(R,m,comp(text,m['name'],opts(m))); r=[(m['main'],R.listing(m['main']),O.listing(0x30,O.heads[0]-3 if O.heads else len(O.d)))]
    for p,h in zip(m['procs'],O.heads): r.append((p,R.listing(p),O.listing(h,O.ends[h])))
    return [(p,alt(R,a,b),b) for p,a,b in r],O
if __name__=='__main__':
    ar=sys.argv[1:]; v=ar.index('-v') if '-v' in ar else None; only=ar[v+1:] if v is not None else []; ar=ar[:v]
    R=Ref(ar[0]); T=G=0
    for m in R.P.mods:
        if len(ar)>1 and m['name']!=ar[1]: continue
        t=open(H+'/work/gen/%s/%s.BAS'%(ar[0],m['name']),encoding='cp437').read()
        try: r,O=compare(R,m,t)
        except pds.BCError as e: print(m['name'],str(e)[:int(os.environ.get('E','1500'))]); continue
        print(m['name'],'procs %d/%d'%(len(O.heads),len(m['procs'])),'code %x'%len(O.d),{k:'%x'%g['len'] for k,g in O.seg.items() if k[:3] in('BC_','COM')})
        end=min([x['data']+4 for x in R.P.mods if x['data']>m['data']]+[m['ft']-(2 if m['flags']&0x40 else 0)])-4
        if m['data']+O.seg['BC_DATA']['len']!=end: print('  BC_DATA length %x/%x'%(O.seg['BC_DATA']['len'],end-m['data']))
        for p,A,B in r:
            if os.environ.get('MASK'): A,B=[[(a,re.sub(r'\[bp - 0x[0-9a-f]+\]','[L]',t)) for a,t in q if not t.startswith('nop')] for q in(A,B)]
            D=diff(A,B); T+=1; G+=not D; nm=R.names.get(p.a,p.name) if not p.main else 'main'
            if D and (not only or nm in only):
                print(' ',nm,'%x'%p.a,'diffs',len(D),'lines %d/%d'%(len(A),len(B)))
                if v is not None:
                    for tag,i1,i2,j1,j2 in D[:int(os.environ.get('N','12'))]:
                        print('    %x orig: %s\n          ours: %s'%(A[i1][0] if i1<len(A) else p.e,' ; '.join(x[1] for x in A[i1:i2])[:400],' ; '.join(x[1] for x in B[j1:j2])[:400]))
    print('match',G,'of',T)
