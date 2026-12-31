#!/usr/bin/env python3
"""mkconv.py : learn typed opcodes (conversions, operators) by compiling a probe; writes build/typed.json"""
import sys,os,json; H=os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0,H)
import probe
T=[('ia%',1),('la&',2),('fa!',3),('da#',4),('ca@',5),('sa$',7),('va',0)]
U=[('ib%',1),('lb&',2),('fb!',3),('db#',4),('cb@',5),('sb$',7),('vb',0)]
L=['Sub Main ()','ia%=1']; tests=[]
for a,x in T:
    for b,y in U:
        if (x==7)!=(y==7) and 0 not in(x,y): continue
        L.append(f'{a} = {b}'); tests.append(('conv',y,x))
for op in '+ - * / \\ Mod ^ = <> < > <= >= And Or Xor Eqv Imp & Like'.split():
    for a,x in T:
        if x==7 and op in('-','*','/','\\','Mod','^','And','Or','Xor','Eqv','Imp'): continue
        b=[k for k,y in U if y==x][0]
        L.append(f'va = {a} {op} {b}'); tests.append(('bin',op,x))
for op in('-','Not '):
    for a,x in T:
        if x==7: continue
        L.append(f'va = {op}{a}'); tests.append(('un',op.strip(),x))
for fn in('Abs(','Sgn(','Int(','Fix(','Str$(','Hex$(','Oct$(','Len(','If '):
    for a,x in T:
        if x==7 and fn not in('Len('): continue
        L.append(f'If {a} Then vb = 1' if fn=='If ' else f'va = {fn}{a})'); tests.append(('fn',fn.strip('('),x))
L.append('End Sub')
o=probe.build('\n'.join(L)); st=[]
for n,x in probe.segs(o): st+=probe.stm(x)
st=st[1:]; R={}
for t,s,l in zip(tests,st,L[2:]):
    b=[(q[1],q[2]) for q in s[1:]]
    if t[0]=='conv': R.setdefault('conv',{}).update({f'{t[1]},{t[2]}':['%x'%q[0] for q in b[1:-1]]}); print(l,[probe.fmt(q) for q in s[1:]])
    else: print(l,'|',' '.join(probe.fmt(q) for q in s[1:]))
