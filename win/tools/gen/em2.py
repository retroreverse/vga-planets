import sys,json; sys.path.insert(0,'tools'); import vbemit
E=vbemit.Emit('ref/SHIPS.EXE',json.load(open('tools/names/SHIPS.json'))); E.project('build/g/SHIPS',[('SHIPS.BAS',0x48),('SHIPS.FRM',0x1e0),('PATH.FRM',0x2c8),('SHIPSLST.FRM',0x420),('SHIPSSTA.FRM',0x578)],'SHIPS','SHIPS'); print(E.warn,E.gmod)
print([(hex(k),v) for k,v in E.nlen.items()]); print([hex(m.w[17]) for m in E.e.mods])
