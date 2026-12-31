"""fit2.py PROG [MODULE] [proc...]: try the uncertain decisions of the decompiler on every procedure that does not match yet
and keep those that move the first difference back.  Results go to flips_PROG.json"""
import sys,os,re,json,multiprocessing as mp,signal
import qbout,qbgen,mc,qblib,pds
from qbgen import S
def key(k): return '%s %x'%k
def mask(l): return [re.sub(r'\[bp - 0x[0-9a-f]+\]','[L]',re.sub(r'mov cx, 0x[0-9a-f]+$','mov cx, N',x) if n<1 else x) for n,x in enumerate(l)]
def norm(L): return [x[1] for x in L if not x[1].startswith('nop')]
def first(a,b):
    for k,(x,y) in enumerate(zip(a,b)):
        if x!=y: return k
    return min(len(a),len(b)) if len(a)!=len(b) else 1<<20
def render(G,O,M,p):
    G.flips.log={}; O.let.pop(p.a,None); O.nm.clear(); p.dimat={}
    x=S(G,p); G.result[p.a]=(x,x.start(),None)
    if not p.main: M.bodies[p.a]=O.proc(p.a)
    if p.main: M.main=O.proc(p.a)
    else:
        d=M.dims(p,M.bodies[p.a])
        if d: p.dimat=d; x=S(G,p); G.result[p.a]=(x,x.start(),None); M.bodies[p.a]=O.proc(p.a)
    G.flips.log,l=None,G.flips.log
    return qbout.final(G,M.m,'\n'.join(M.text(only=p.a))+'\n'),l
def score(R,m,p,t):
    T=mc.Obj(R,m,mc.comp(t,m['name'],mc.opts(m)))
    A=R.listing(p); B=T.listing(0x30,T.heads[0]-3 if T.heads else len(T.d)) if p.main else T.listing(T.heads[0],T.ends[T.heads[0]])
    A=mc.alt(R,A,B); a,b=norm(A),norm(B); ma,mb=mask(a),mask(b); D=mc.difflib.SequenceMatcher(None,ma,mb,autojunk=False).get_opcodes()
    nd=sum(max(i2-i1,j2-j1) for t_,i1,i2,j1,j2 in D if t_!='equal')
    fm=first(ma,mb); fm=first(a,b) if fm==1<<20 else fm; L=[x for x in A if not x[1].startswith('nop')]; ad=L[min(fm,len(L)-1)][0]
    return (first(ma,mb),first(a,b),-nd),ad
def work(a):
    f,p=a; p=C['G'].procs[p]
    signal.alarm(60)
    try:
        for k,v in f: C['G'].flips[k]=v
        t,l=render(C['G'],C['O'],C['M'],p)
        if '??' in t.replace('"??"',''): return f,None,None,None
        return (f,)+score(C['R'],p.m,p,t)+(l,)
    except Exception as e: return f,None,None,repr(e)
    finally: signal.alarm(0)
def alarm(*a): raise TimeoutError
C={}
def attempt(p,F):
    """evaluate flip sets in forked children"""
    with mp.Pool(16,maxtasksperchild=1) as P: return P.map(work,[(f,p.a) for f in F],chunksize=1)
def fit(p,maxit=30,N=64):
    G=C['G']; acc=[]
    r=attempt(p,[()])[0]
    if r[1] is None: print(p.name,'fails',r[3]); return
    best,ad,log=r[1:]; print(p.name,'start',best,'%x'%ad,len(log),flush=True)
    done=1<<20
    while best[0]<done or best[1]<done:
        ka=lambda k:k[1]>>4 if k[0]=='inl' else k[1]; c=sorted(((abs(ka(k)-ad)+(200 if ka(k)>ad+8 else 0),k) for k in log if k not in dict(acc) or True))[:N]
        F=[tuple(acc)+((k,not log[k] if k not in dict(acc) else not dict(acc)[k]),) for _,k in c]
        R=[z for z in attempt(p,F) if z[1] is not None]
        if not R: break
        z=max(R,key=lambda z:z[1])
        if z[1]<=best: 
            break
        acc=list(dict(z[0]).items()); best,ad,log=z[1:]; print('  ',[(key(k),v) for k,v in acc[-1:]],best,'%x'%ad,flush=True)
        if len(acc)>maxit: break
    print(p.name,'end',best,'%x'%ad,flush=True)
    return acc
if __name__=='__main__':
    signal.signal(signal.SIGALRM,alarm)
    ar=sys.argv[1:]; prog=ar[0]; mod=ar[1] if len(ar)>1 and not ar[1][0]=='-' else None; only=[int(x,16) for x in ar[2:]]
    G,O=qbout.make(prog); R=mc.Ref(prog); fn=qblib.H+'/tools/flips_%s.json'%prog
    for m in G.mods:
        if mod and m['name']!=mod: continue
        M=qbout.Mod(O,m); M.render(); rm=[x for x in R.P.mods if x['name']==m['name']][0]
        try: res,_=mc.compare(R,rm,qbout.final(G,m,'\n'.join(M.text())+'\n')); bad=[p.a for p,A,B in res if norm(A)!=norm(B)]
        except pds.BCError as e: print('whole module:',str(e)[:300]); bad=[p.a for p in m['procs']]+[m['main'].a]
        print(m['name'],'open',len(bad),flush=True)
        for a in bad:
            if only and a not in only: continue
            C.update(G=G,O=O,M=M,R=R)
            acc=fit(G.procs[a])
            if acc:
                d=json.load(open(fn)) if os.path.exists(fn) else {}
                d.update({key(k):v for k,v in acc}); json.dump(d,open(fn,'w'),indent=0,sort_keys=True); G.flips.update(dict(acc))
