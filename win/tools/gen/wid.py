"""measure the missing identifier letters per module (word 17) and add them to tools/gen/w.json"""
import sys,json,os; sys.path.insert(0,'tools'); import vbx3
A,B=vbx3.Exe('build/WPNT.exe'),vbx3.Exe('ref/WINPLAN.EXE'); W=json.load(open('tools/gen/w.json')) if os.path.exists('tools/gen/w.json') else {}
n=0
for a,b in zip(A.mods,B.mods):
    d=b.w[17]-a.w[17]
    if d: W['%x'%b.o]=W.get('%x'%b.o,0)+d; n+=1; print('%x:%d'%(b.o,d),end=' ')
json.dump(W,open('tools/gen/w.json','w')); print(n)
