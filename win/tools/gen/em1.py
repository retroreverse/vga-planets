import sys,json; sys.path.insert(0,'tools'); import vbemit


E=vbemit.Emit('ref/VSHIP.EXE',json.load(open('tools/names/VSHIP.json'))); E.project('build/g/VSHIP',[('VSHIP.BAS',0x48),('VSHIP.FRM',0x1a8)],'VSHIP','VSHIP'); print(E.warn,E.gmod)
