"""lk.py PROG: link the objects of work/b_PROG with other library orders, options and stubs; image size and differences"""
import sys,itertools,pds,unexepack
from qbdec import Prog
H=pds.H; n=sys.argv[1]; mx=int(sys.argv[2]) if len(sys.argv)>2 else 1; base=sys.argv[3].split(',') if len(sys.argv)>3 else []; extra=sys.argv[4].split() if len(sys.argv)>4 else ['']
wd=H+'/work/b_'+n; M=[m['name'] for m in Prog(n).mods]
def im(d): h=int.from_bytes(d[8:10],'little')*16; return d[h:]
r=im(open(H+'/work/unp/%s.UNP'%n,'rb').read()); best=[]
c=['NOCGA','NOCOM','NOEDIT','NOEGA','NOEMS','NOEVENT','NOFLTIN','NOGRAPH','NOHERC','NOISAM','NOLPT','NOOGA','NOVGA','OVLDOS21','SMALLERR','TSCNIOFR']; c=[x for x in c if x not in base]
for k in range(mx+1):
    for s in itertools.combinations(c,k):
        for x in extra:
            for l in (['BCL71EFR.LIB'],['BCL71EFR.LIB','QBX.LIB'],['QBX.LIB','BCL71EFR.LIB']):
                for o in ('/EX','/EX /NOE'):
                    st=base+list(s)
                    try:
                        for q in st: pds.put(wd,q+'.OBJ')
                        f,out=pds.link(wd,M+st,'LK',o+' '+x,l)
                    except pds.BCError: continue
                    if 'nresolved' in out: continue
                    a=unexepack.unpack(open(f,'rb').read())[0]; e=sum(p!=q for p,q in zip(a,r))
                    if len(a)==len(r) or k==0: print(st,l,o,x,len(a),len(r),e,flush=True)
                    if a==r: sys.exit(0)
