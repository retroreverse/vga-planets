python3 tools/gen/em3.py > build/em3.log; tail -n +2 build/em3.log | grep -v "^untyped\|unused param" | head -${1:-5}
D=build/g/WPNT; mkdir -p $D; cp build/g/WINPLAN/* src/vbx/* $D/; python3 - <<'P'
import re,glob
for f in glob.glob('build/g/WPNT/*.FRM')+['build/g/WPNT/WINPLAN.MAK']:
    t=open(f,'rb').read().decode('latin1')
    u=re.sub(r'(?ms)^( *)Begin MabryTips (\w+) .*?^\1End\r\n',lambda m:f'{m[1]}Begin Timer {m[2]} \r\n{m[1]}   Interval = 0\r\n{m[1]}   Left = 0\r\n{m[1]}   Top = 0\r\n{m[1]}End\r\n',t).replace('TIPS1.VBX\r\n','')
    if u!=t: open(f,'wb').write(u.encode('latin1'))
P
rm -f build/WPNT.exe; tools/vbmake.sh $D WINPLAN.MAK build/WPNT.exe ${2:-90} 'PLANETS/WINPLAN' || python3 tools/err.py
