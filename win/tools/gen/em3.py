import sys,json,os; sys.path.insert(0,'tools'); import vbemit
N=json.load(open('tools/names/WINPLAN.json')) if os.path.exists('tools/names/WINPLAN.json') else {}
E=vbemit.Emit('ref/WINPLAN.EXE',N); D=E.D
F='MAIN RACEPICK BUILD ERR RETINA RACE SHIP PLANET SBASE CHART NOTE PTRAN FCODE PICKSHIP VSCAN SURVEY BUILDSB BUTBAR WAYPNT MISSION GETINT WARNING TASK XY STRAN GETSTR MDETECT WARP NOTES PENEMY LOADTORP SBMIS MAKETORP MAKESHIP PICKENG MAKEHULL PICKBEAM PICKTORP MAKEWEAP MAKEENG CANSHIP CHARTPAN PICKOBJ PLOTMIN FIND READMESS SENDMESS AUTO VCR SCORE NEWPASS GLIST FPATH UNPACK MAKETURN SIM SETREG BYEBYE JETTISON HYPER OPTIONS FLEET OPTMAP COLOR INFO'.split()
B=N.get('bas') or {}
bas=[(m.o,m) for m in D.e.mods if m.o!=0x88 and m.o not in D.modform]
fr=[m.o for m in D.e.mods if m.o in D.modform]
nl=lambda m:E.nlen[D.mod[m].w[2]]
print([('%x'%m,nl(m)) for m,_ in bas],[(f,nl(m)-len(f)) for f,m in zip(F,fr) if nl(m)-len(f)!=nl(fr[0])-4][:5],len(fr),len(F))
files=[(B.get('%x'%m,'MOD%X'%m)+'.BAS',m) for m,_ in bas]+[(f+'.FRM',m) for f,m in zip(F,fr)]
E.project('build/g/WINPLAN',files,'WINPLAN','WINPLAN',extra=['GAUGE.VBX','SPIN.VBX','THREED.VBX','CSTEXT.VBX','MCI.VBX','VSVBX.VBX','TIPS1.VBX'])
for w in E.warn: print(w)
