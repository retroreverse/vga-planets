import sys,difflib; sys.path.insert(0,'tools')
import vbemit,vbblk
def toks(E,m):
    D=E.D; b=D.base[m]; pn={p.o:i for i,p in enumerate(D.mprocs.get(m,[]))}; o=[]
    nm=[D.e.procs[p.o].name for p in D.mprocs.get(m,[])]
    for t in vbblk.walk(E,m):
        k=t[1]; own=None
        if k in('loc','glob','marr','mvar') and t[3] is not None: own=t[3].ops.get(m,{}).get(t[0]); own=pn.get(own,own)
        if k=='obj': own=pn.get(D.descown.get((m,t[0]+2)))
        if k=='proc': own=pn.get(D.refown.get((m,t[0])))
        if k=='loc': own='%s%s'%(pn.get(t[3].key[1]),'p' if hasattr(t[3],'param') else '')
        v=''
        if k=='loc': v=E.vtype(t[3])
        if k=='glob': v=E.vtype(t[3])
        if k=='mvar': v=('=%x'%int.from_bytes(E.r[b+t[0]:b+t[0]+min(t[2],8)],'little'))
        if k in('marr','marr?') and t[4]: v=str(t[4]['D'])+'t%x'%t[4]['t']
        if k=='?': v='%x'%t[3] if t[3]<0x10 or t[3]>0xfe00 else 'x'
        o.append((t[0],t[2],(k,str(v),str(own)))) 
    return o
A=vbemit.Emit(sys.argv[1],{}); B=vbemit.Emit('ref/WINPLAN.EXE',{})
ma=[m for m in A.D.mod if m in A.D.base]; mb=[m for m in B.D.mod if m in B.D.base]
want=[int(x,16) for x in sys.argv[2:]]; tot=0
for x,y in zip(ma,mb):
    if want and y not in want: continue
    p,q=toks(A,x),toks(B,y); s=difflib.SequenceMatcher(None,[t[1:] for t in p],[t[1:] for t in q],autojunk=False)
    ops=[o for o in s.get_opcodes() if o[0]!='equal']
    print('mod %x size %x/%x seg%s lines %d/%d diffs %d'%(y,A.D.size[x],B.D.size[y],B.D.segof.get(y) if isinstance(B.D.segof,dict) else '',A.D.mod[x].w[27],B.D.mod[y].w[27],len(ops)))
    f=lambda L:' '.join('%x:%s'%(t[0],'/'.join(t[2])) for t in L[:8])+(' …%d'%len(L) if len(L)>8 else '')
    for o,i,j,k,l in ops[:200 if want else 5]: print('   ours',f(p[i:j]),'\n   ref ',f(q[k:l]))
