"""etfit.py PROG: with /X BC writes a table with the address of every source statement.  Use it to recover the
line structure: one-line IFs, DEFINT lines in front of procedures, separate DIM statements."""
import sys,collections,re,qblib,mc,et2
H=qblib.H
def stmts(L):
    r=[];ty=False
    for k,l in enumerate(L):
        q=l.strip()
        if q.startswith('TYPE '): ty=True
        if q and q[0]!="'" and (not ty or q=='END TYPE'): r.append(k)
        if q=='END TYPE': ty=False
    return r
def split(t):
    """PRINT list -> items with their separators"""
    r=[];c='';d=0;s=False
    for ch in t:
        c+=ch
        if ch=='"': s=not s
        elif not s: d+=(ch=='(')-(ch==')')
        if ch in';,' and not s and not d: r.append(c); c=''
    return r+[c] if c.strip() else r
def parts(l):
    """number of statements in a line"""
    q=re.sub(r'"[^"]*"','',l.strip())
    if not re.match(r'IF .* THEN .',q): return 1
    return 1+len(re.split(r': | ELSE ',q[q.index(' THEN ')+6:]))+q.count(' ELSE ')*ELSEN
ELSEN=1
def fit(R,m,text,v=1):
    A=et2.reft(R,m)
    for rnd in range(5):
        L=text.split('\n'); S=[k for k in stmts(L) for _ in range(parts(L[k]))]; B=et2.ours(mc.comp(text,m['name'],mc.opts(m)))
        if v: print('  statements orig %d ours %d counted %d'%(len(A),len(B),len(S)))
        if A==B: return text,[]
        if len(B)!=len(S): print('  statement count and table differ'); return text,None
        a=collections.Counter(A);b=collections.Counter(B); at=dict(reversed(list(zip(S,B)))); S=stmts(L); drop=set(); new=dict(enumerate(L)); ins={}
        # block IF -> one line
        cand=[]
        st=[]
        for k in S:
            t=L[k].strip()
            if re.match(r'IF .* THEN$',t): st.append([k,None])
            elif t=='ELSE' and st: st[-1][1]=k
            elif t.startswith('ELSEIF') and st: st[-1][1]=-1
            elif t=='END IF' and st: x=st.pop(); cand.append((x[0],x[1],k))
        for i,el,e in cand:
            x=at[e]
            if b[x]<=a[x] or el==-1: continue
            body=[L[q].strip() for q in range(i+1,e) if L[q].strip()]
            if any(re.match(r'(IF .*THEN$|FOR |DO\b|NEXT|LOOP|SELECT|END IF|END SELECT|X[0-9A-F]+:$)',q) for q in body): continue
            if any(q in drop for q in range(i,e)): continue
            q=L[i]
            if el: t1=': '.join(L[z].strip() for z in range(i+1,el));t2=': '.join(L[z].strip() for z in range(el+1,e)); q+=' '+t1+' ELSE '+t2
            else: q+=' '+': '.join(body)
            if len(q)>250: continue
            new[i]=q; drop.update(range(i+1,e+1)); b[x]-=1
            if el and at[el]>=0: b[at[el]]-=1
        # DIM lines that stand in front of another statement
        for k in S:
            t=L[k].strip(); y=at[k]
            if not t.startswith('DIM ') or t.startswith('DIM SHARED') or b[y]<=a[y] or k in drop: continue
            q=[x for x in sorted(a) if a[x]>b[x]>0 and abs(x-y)<40]
            q=[z for x in q for z in S if at[z]==x and (z>k or z<k and k-z<4)][:1]
            if q: ins.setdefault(q[0],[]).append(L[k]); drop.add(k); b[y]-=1; b[at[q[0]]]+=1
        # statements without code that are missing
        for x in sorted(a):
            n=a[x]-b[x]
            if n<=0: continue
            if b[x]==0:         # PRINT a; and PRINT b were separate statements
                k=[k for k in S if at[k]<x and k not in drop]
                if k and new[k[-1]].strip().startswith('PRINT ') and '\n' not in new[k[-1]]:
                    k=k[-1]; y=at[k]; c=0; R.P.fct=False if not R.P.name.startswith('HOST') else True
                    while y<x+m['a']-m['a']:
                        i=R.P.dis(y+m['a']); c+=i.op=='callf' and R.syms.get(i.t,'')[:4] in('B$PS','B$PC','B$PE'); y=i.end-m['a']
                    q=split(new[k].strip()[6:]); 
                    if 0<c<len(q): new[k]=re.match(' *',new[k]).group()+'PRINT '+''.join(q[:c]).strip()+'\n'+re.match(' *',new[k]).group()+'PRINT '+''.join(q[c:]).strip(); b[x]+=1
                continue
            if any(q.strip().startswith('DIM ') for k in S if at[k]==x for q in ins.get(k,())): continue
            c=[k for k in S if at[k]==x and k not in drop]; sub=[k for k in c if re.match(r'(SUB|FUNCTION) ',L[k])]
            if x==0x30:
                for k in c:         # one DIM SHARED statement for each variable
                    q=re.split(r', (?![^()]*\))',L[k][11:]) if L[k].startswith('DIM SHARED ') else []
                    z=min(n,len(q)-1)
                    if z>0: new[k]='\n'.join(['DIM SHARED '+w for w in q[:z]]+['DIM SHARED '+', '.join(q[z:])]); n-=z; b[x]+=z
                if n<=0: continue
                k=[k for k in S if L[k].startswith('DECLARE')]; ins.setdefault(k[0] if k else S[0],[]).extend(defs(n)); b[x]+=n
            elif sub: ins.setdefault(sub[0],[]).extend(defs(n)); b[x]+=n
            elif c and L[c[0]-1].startswith(('SUB','FUNCTION')) or c and L[c[0]].strip().startswith('DIM'):
                d=[k for k in c if L[k].strip().startswith('DIM ') and ', ' in L[k]]; z=[]
                for k in d:
                    q=re.split(r', (?![^()]*\))',L[k].strip()[4:])
                    while n and len(q)>1: z.append('  DIM '+q.pop(0)); n-=1; b[x]+=1
                    new[k]='\n'.join(z+['  DIM '+', '.join(q)]); z=[]
                if n: ins.setdefault(c[0],[]).extend('  DIM Z%d%%'%q for q in range(n)) ; b[x]+=n
        out=[]
        for k in range(len(L)):
            out+=ins.get(k,[])
            if k not in drop: out.append(new[k])
        t2='\n'.join(out)
        if t2==text: break
        text=t2
    left=[(x,a[x],b[x],[L[k].strip()[:60] for k in S if at[k]==x]) for x in sorted(set(a)|set(b)) if a[x]!=b[x]]
    return text,left
def defs(n):
    if n>26: return ['DEFINT A-Z']*n
    return ['DEFINT %s-%s'%(chr(65+k*26//n),chr(64+(k+1)*26//n)) for k in range(n)] if n>1 else ['DEFINT A-Z']*n
if __name__=='__main__':
    R=mc.Ref(sys.argv[1])
    for m in R.P.mods:
        if len(sys.argv)>2 and m['name']!=sys.argv[2]: continue
        f=H+'/work/gen/%s/%s.BAS'%(sys.argv[1],m['name']); t,left=fit(R,m,open(f,encoding='cp437').read())
        open(f,'w',encoding='cp437').write(t)
        for x in left or (): print('  %x: orig %d ours %d'%x[:3],x[3])
