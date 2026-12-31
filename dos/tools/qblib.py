"""Common helpers: image loading, runtime entry names, disassembly."""
import struct,os,sys,pickle
H=os.path.dirname(os.path.dirname(os.path.abspath(__file__))); sys.path.insert(0,H+'/tools')
import omf,libscan
class Img:
    def __init__(s,n,libs=('toolchain/pds71/BCL71EFR.LIB','toolchain/pds71/QBX.LIB','toolchain/pds71/TSCNIOFR.OBJ')):
        d=open(n if '/' in n else H+'/work/unp/%s.UNP'%n,'rb').read(); h=struct.unpack_from('<14H',d); s.im=d[h[4]*16:]
        s.rel={struct.unpack_from('<HH',d,h[12]+4*i) for i in range(h[3])}; s.rel={o+g*16 for o,g in s.rel}; s.near=()
        c=H+'/work/syms_%s.pkl'%os.path.basename(n)
        if os.path.exists(c): s.sym,s.mods=pickle.load(open(c,'rb')); return
        s.sym={};s.mods=[]; weak={}
        for l in libs:
            for m in omf.lib(open(H+'/'+l,'rb').read()):
                for i,g in enumerate(m.segs):
                    if not g or g['len']<8 or g['name'] in('_BSS','_DATA','STACK','CONST') or g['cls'] not in('CODE',) and 'TEXT' not in g['name']: continue
                    r=libscan.find(s.im,g)
                    if not r: continue
                    if sum(libscan.pat(g))<16:
                        r=[x for x in r if all((x+f[0]+2 in s.rel) for f in g['fix'] if f[1] in(3,11))]
                        if not any(f[1] in(3,11) for f in g['fix']): continue
                    if len(r)!=1: continue
                    s.mods.append((r[0],g['len'],m.name,len(r)))
                    for f in g['fix']:
                        if f[1]==3 and f[4][0]==2 and r[0]+f[0]+2 in s.rel:
                            oo,ss=struct.unpack_from('<HH',s.im,r[0]+f[0]); weak.setdefault(ss*16+oo-f[5],m.ext[f[4][1]])
                    for n2,k,o in m.pub:
                        if k==i and (n2[:2]=='B$' or r[0]+o not in s.sym): s.sym[r[0]+o]=n2
        import re
        for m in re.finditer(rb'\xe8..\xe8..\x72\x05\xea....',s.im,re.S):
            if m.start()+11 in s.rel or m.start()+11 in s.rel: s.sym.setdefault(m.start(),'B$CSCN')
        for a,n2 in weak.items(): s.sym.setdefault(a,n2)
        pickle.dump((s.sym,s.mods),open(c,'wb'))
def md():
    import capstone; m=capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_16); m.detail=False; return m
