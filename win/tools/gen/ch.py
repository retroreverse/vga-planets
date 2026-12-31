import sys,json; sys.path.insert(0,'tools'); import vbx3,vbemit
N=json.load(open('tools/names/WINPLAN.json'))
E=vbemit.Emit('ref/WINPLAN.EXE',N); D=E.D
for o,x in D.ext.items(): E.pn.setdefault(o,'decl')
def chain(f):
    X=vbx3.Exe(f); P={o:(p.w[13],p.w[10]) for o,p in X.procs.items()}
    import struct
    for t,n in enumerate(X.tabs):
        for o in D.ext: pass
    P.update({o:(x['w'][13],x['w'][10]) for o,x in vbemit.vbdec.run(f).ext.items()})
    heads=set(P)-{a for a,_ in P.values()}; return P,heads
if __name__=='__main__':
    for f in('ref/WINPLAN.EXE','build/WPNT.exe'):
        P,h=chain(f); print(f,['%x'%x for x in h],len(P))
        for o in sorted(h):
            run=[]; last=None; n=0
            while o in P and n<2000:
                nx,m=P[o]
                if m!=last: print('\n[%x]'%m,end=' '); last=m
                print('%x:%s'%(o,E.pn.get(o,'?')),end=' ') if m in(0xc8,0x290,0x420,0x850,0xb68,0x11c8,0x1748,0x2080) else print('.',end='')
                o=nx; n+=1
            print('END %x'%o)
