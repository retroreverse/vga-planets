python3 tools/gen/s1.py && tools/vbmake.sh src/SETUP1 SETUP1.MAK build/SETUP1.exe 40 'PLANETS/VB/SETUPKIT/SETUP1' || python3 tools/err.py; python3 tools/cmpx.py build/SETUP1.exe ref/SETUP1.EXE 12 | cut -c1-200
python3 - <<'P'
import sys; sys.path.insert(0,'tools'); import vbx3
a,b=vbx3.Exe('build/SETUP1.exe'),vbx3.Exe('ref/SETUP1.EXE')
print([('%x'%m.o,q.w[17]-m.w[17],'%x %x'%(m.w[11],q.w[11]),m.w[27],q.w[27]) for m,q in zip(a.mods,b.mods)])
print([('%x'%p.o,p.lines,q.lines,p.name) for p,q in zip(sorted(a.procs.values(),key=lambda p:p.o),sorted(b.procs.values(),key=lambda p:p.o)) if p.lines!=q.lines])
P
