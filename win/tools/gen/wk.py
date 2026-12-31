import sys; sys.path.insert(0,'tools')
import vbemit,vbblk; W=vbblk.W
E=vbemit.Emit(__import__('os').environ.get('X','ref/WINPLAN.EXE'),{}); D=E.D
for a in sys.argv[1:]:
    m=int(a,16); b=D.base[m]; print('\nMOD',a,'lines',D.mod[m].w[27],'size %x'%D.size[m]); 
    pn={p.o:i for i,p in enumerate(D.mprocs.get(m,[]))}
    print([('%x'%p.o,p.lines,'f' if p.w[6]&255==2 else 's',p.w[7]>>9) for p in D.mprocs.get(m,[])])
    o=[]
    for t in vbblk.walk(E,m):
        k=t[1]; own=None
        if k in('loc','glob','marr','mvar') and t[3] is not None: own=t[3].ops.get(m,{}).get(t[0]); own=pn.get(own,own)
        if k=='obj': own=pn.get(D.descown.get((m,t[0]+2)))
        if k=='proc': own=pn.get(D.refown.get((m,t[0])))
        if k=='loc': own='%s%s'%(pn.get(t[3].key[1]),'p' if hasattr(t[3],'param') else '')
        v=t[3].name if k in('loc','glob','mvar','marr') else '%x'%t[3] if k=='?' else ''
        if k=='mvar': v+='=%x'%int.from_bytes(E.r[b+t[0]:b+t[0]+min(t[2],8)],'little')
        if k in('marr','marr?') and t[4]: v=str(v)+str(t[4]['D'])+'e%d t%x k%x'%(t[4]['el'],t[4]['t'],t[4]['kind'])
        o.append('%x%s:%s@%s'%(t[0],{'loc':'L','glob':'G','mvar':'M','marr':'A','marr?':'A?','obj':'o','proc':'P','?':'?','type':'T'}.get(k,k),v,own))
    print(' '.join(o))
