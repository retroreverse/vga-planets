import sys,json,io,contextlib; sys.path.insert(0,'tools/gen')
with contextlib.redirect_stdout(io.StringIO()): import hf
C={a:n for a,n in hf.N.items()}; C[0xac]='Long_Waypoints'; C[0xb4]='Mine_Field_Friendly_Codes'
L='''MB_OK MB_OKCANCEL MB_ABORTRETRYIGNORE MB_YESNOCANCEL MB_YESNO MB_RETRYCANCEL MB_ICONSTOP MB_ICONQUESTION MB_ICONEXCLAMATION MB_ICONINFORMATION MB_APPLMODAL MB_DEFBUTTON1 MB_DEFBUTTON2 MB_DEFBUTTON3 MB_SYSTEMMODAL
SND_SYNC SND_ASYNC SND_NODEFAULT SND_LOOP SND_NOSTOP IDOK IDCANCEL IDABORT IDRETRY IDIGNORE IDYES IDNO SWP_NOMOVE SWP_NOSIZE FLAGS HWND_TOPMOST HWND_NOTOPMOST GWW_HWNDPARENT KEY_PAGEUP KEY_PAGEDOWN'''.split()
C.update({0x138+2*i:n for i,n in enumerate(L)}); assert 0x138+2*len(L)==0x17e,hex(0x138+2*len(L))
C.update({0x1d9e+2*i:n for i,n in enumerate('HELP_CONTEXT HELP_QUIT HELP_HELPONHELP HELP_CONTEXTPOPUP HELP_FORCEFILE HELP_KEY HELP_PARTIALKEY'.split())})
print(0x342b+sum(len(C[a])+4 for a in range(6,0x138,2))+sum(len(n)+4 for n in L)==0x41d4)
B={n:a for a,n in C.items()}
import vbemit
V={}
for a in range(6,0x138,2): V[hf.W(hf.E.r,hf.g+a)]=C[a]
K={'11c8:98':'HWND_NOTOPMOST','11c8:9a':'FLAGS','11c8:a0':'HWND_TOPMOST','11c8:1b0':'SND_ASYNC','11c8:1b2':'SND_NODEFAULT','acf0:44':'GWW_HWNDPARENT','c360:1dc':'SND_NODEFAULT','c360:1e4':'SND_ASYNC'}
for k,v in (x.split('=') for x in '22f8:94=149 26b8:4c=10 3038:5e=60 36d0:de=67 40b0:8c=12 4978:10e=66 5d78:118=84 6218:3c=30 6b60:44=23 6f98:40=60 8428:fa=84 92c8:3a=9 9738:a8=9 9738:aa=123 9b68:7a=2 a1d0:46=2 a760:4c=27 a9d0:5e=4 b828:1a=84 e0a8:c0=68 e708:40=68 f4c0:20=159 f618:f2=84'.split()): K[k]=V[int(v)]
for k in '26b8:fe 36d0:2fe 40b0:21a 4978:262 6b60:114 8b00:134'.split(): K[k]='KEY_PAGEUP'
for k in '26b8:106 36d0:306 40b0:21c 4978:26a 6b60:10e 8b00:12c'.split(): K[k]='KEY_PAGEDOWN'
X={'108':'c8|Function WinHelp Lib "User" (ByVal h As Integer, ByVal f As String, ByVal w As Integer, ByVal d As Any) As Integer',
'890':'850|Sub GetCursorPos Lib "User" (lpPoint As POINTAPI)',
'8c8':'850|Function sndPlaySound Lib "MMSYSTEM.DLL" (ByVal lpszSoundName As String, ByVal wFlags As Integer) As Integer',
'900':'850|Function SetWindowPos Lib "User" (ByVal h1 As Integer, ByVal h2 As Integer, ByVal X As Integer, ByVal Y As Integer, ByVal cx As Integer, ByVal cy As Integer, ByVal f As Integer) As Integer',
'938':'850|Function TextOut Lib "GDI" (ByVal hDC, ByVal X, ByVal Y, ByVal lpString$, ByVal nCount)',
'970':'850|Function FindWindow Lib "User" (ByVal lpClassName As Any, ByVal lpWindowName As Any) As Integer',
'9a8':'850|Function GetModuleUsage Lib "Kernel" (ByVal hModule As Integer) As Integer',
'9e0':'850|Function WindowFromPoint Lib "User" (ByVal ptY As Integer, ByVal ptX As Integer) As Integer',
'a18':'850|Function SetWindowWord Lib "User" (ByVal hWnd As Integer, ByVal nIndex As Integer, ByVal wNewWord As Integer) As Integer',
'a50':'850|Function SendMessage Lib "User" (ByVal hWnd As Integer, ByVal wMsg As Integer, ByVal wParam As Integer, ByVal lParam As Long) As Long',
'a88':'850|Function GetFocus Lib "User" () As Integer',
'ac0':'850|Function ellipse Lib "GDI" (ByVal hDC, ByVal X1, ByVal Y1, ByVal X2, ByVal Y2)',
'af8':'850|Function SetPixel& Lib "GDI" (ByVal hDC, ByVal X, ByVal Y, ByVal crColor&)',
'b30':'850|Function GetVersion Lib "Kernel" () As Long',
'5398':'5358|Function GetDC Lib "User" (ByVal hWnd As Integer) As Integer',
'53d0':'5358|Function ReleaseDC Lib "User" (ByVal hWnd As Integer, ByVal hDC As Integer) As Integer',
'5408':'5358|Function GetDeviceCaps Lib "GDI" (ByVal hDC As Integer, ByVal nIndex As Integer) As Integer'}
J={'consts':{'%x'%a:n for a,n in C.items()},'K':K,'X':X,'T%x'%0xa5a:'POINTAPI','N34cf':'Climate','N364c':'Factories','N3afc':'Mines'}
import os
if os.path.exists('tools/gen/wnames.txt'):
    for l in open('tools/gen/wnames.txt'):
        l=l.split('#')[0].split()
        for q in l: k,v=q.split('=',1); J[k]=v
o=0x342b
for a in range(6,0x138,2): J['N%x'%o]=C[a]; o+=len(C[a])+4
for k,v in J.items():
    if k[0]=='N' and k!='N34cf' and hf.E.nlen.get(int(k[1:],16)) not in(None,len(v)) and int(k[1:],16)>0x3fd0: print('LENGTH',k,v,hf.E.nlen[int(k[1:],16)])
    if k[0]=='T' and hf.E.nlen[[t for t in hf.E.T if '%x'%t['p']==k[1:]][0]['name']] not in(None,len(v)): print('LENGTH',k,v)
J['noicon']=1; J['small']='7bb8 7cd8 8970 e708 ea30 79b8 7d88'.split(); J.update({'G12a0':'Ans','G12a2':'NumV','G12a6':'MsgTxt','G1d94':'FormActive','G12aa':'DefText','G1206':'Stat','Gc68':'Base1','G12a4':'W2','Gbb8':'Plan1','G12c6':'SelP','G12ca':'SelE','G12ce':'SelS','G12d2':'SelM','G12d6':'SelX','G12da':'SelU','G1202':'Obj','G121c':'Px','G1232':'Py','G1204':'PickB','G100a':'Objs','G1d6a':'ObjN','G12be':'Cx','G12c2':'Cy','G130a':'Cnt13A'}); J['segs']=[('140','2d0'),('2d0','460'),('460','ac0'),('ba8','1a28',('12b0','e80'))]; J['Udf18:20']=J['Uacf0:1a']=J['Uacf0:1e']='Long'; J['opt5358']=J['optb628']='DefLng A-Z'; J['=']={'FLAGS':'SWP_NOMOVE Or SWP_NOSIZE','GWW_HWNDPARENT':'(-8)','SND_SYNC':'&H0','SND_ASYNC':'&H1','SND_NODEFAULT':'&H2','SND_LOOP':'&H8'}; J['Dc8']=['WinHelp']; J['D850']=['Windows constants']; J['D48']=['Context numbers of the help file']; J['L7a30:50']='flg'; J['E11c8']=['1278>1240']; J['E1748']=['16a0','15f8']
J['bas']=dict(x.split('=') for x in '48=VPLHELP c8=WINHELP 290=UNPACK 420=MAKETURN 850=GLOBDATA b68=STARMAPS 11c8=SHIPDATA 1748=LOADDATA 2080=PLANDATA'.split())
if os.path.exists('tools/gen/w.json'): J['W']=json.load(open('tools/gen/w.json'))
json.dump(J,open('tools/names/WINPLAN.json','w'),indent=1)
