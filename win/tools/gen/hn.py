import sys,re; sys.path.insert(0,'tools/gen'); sys.path.insert(0,'tools')
import io,contextlib
with contextlib.redirect_stdout(io.StringIO()): import hlp
import vbemit
def tab(c):
    if '1'<=c<='9': return ord(c)-48
    if c=='0': return 10
    if c=='.': return 12
    if c=='_': return 13
    if c.isalpha(): return ord(c.upper())-65+17
def H(s):
    h=0
    for c in s: h=(h*43+tab(c))&0xffffffff
    return h
def cands(t):
    t0=t; S=set()
    ws=re.findall(r'[A-Za-z0-9]+',t)
    for sep in('','_'):
        S.add(sep.join(ws)); S.add('HELP_'+sep.join(ws)); S.add('H_'+sep.join(ws))
        for i in range(1,len(ws)): S.add(sep.join(ws[:i])); S.add(sep.join(ws[-i:]))
        for i in range(len(ws)): S.add(sep.join(ws[:i]+ws[i+1:]))
        for w in ws: S.add(w); S.add(w.rstrip('s')); S.add(w+'s')
    return S
E=vbemit.Emit('ref/WINPLAN.EXE',{}); D=E.D; W=vbemit.W; g=D.gb
if __name__=='__main__':
    n=0
    for a in range(6,0x138,2):
        v=W(E.r,g+a); t=hlp.CT.get(v)
        if not t: print('%x'%a,v,None); continue
        h=t[1] or []
        m=[c for c in cands(t[0]) if H(c) in h]; n+=bool(m)
        print('%x'%a,v,t[0],h,m)
    print(n)
