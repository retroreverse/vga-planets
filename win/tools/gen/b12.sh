for i in 1:VSHIP 2:SHIPS; do n=${i#*:}; python3 tools/gen/em${i%:*}.py; tools/vbmake.sh build/g/$n $n.MAK build/$n.exe 40 'PLANETS/VB/SHIP' || python3 tools/err.py; python3 tools/cmpx.py build/$n.exe ref/$n.EXE 12 | grep -v '^ .*[BR] ';
python3 - $n <<'P'
import sys; sys.path.insert(0,'tools'); import vbx3
n=sys.argv[1]; a,b=vbx3.Exe(f'build/{n}.exe'),vbx3.Exe(f'ref/{n}.EXE'); print([('%x'%m.o,'%x'%m.w[17],q.w[17]-m.w[17],'%x %x'%(m.w[11],q.w[11]),m.w[27],q.w[27]) for m,q in zip(a.mods,b.mods)])
P
done
