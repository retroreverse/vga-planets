"""derive src/SETUP1 from the VB3 Setup Kit sources by the edits the reference shows"""
import re,os,shutil
K='toolchain/setupkit/'; O='src/SETUP1/'; os.makedirs(O,exist_ok=True)
rd=lambda f:open(K+f,'rb').read().decode('latin1').replace('\r\n','\n')
def wr(f,t): open(O+f,'wb').write(t.replace('\n','\r\n').encode('latin1'))
def sub(t,a,b,n=1):
    assert t.count(a)==n,(a,t.count(a)); return t.replace(a,b)
wr('SETUP1.GLB',rd('SETUP1.GLB'))
b=rd('SETUP1.BAS')
i=b.index('Sub AddShareIfNeeded')
assert i==1; b='Dim SavedGroup$\n'+b
b=sub(b,'outfileLen& Mod 10\n','outfileLen& Mod 100\n'); b=sub(b,'CopyLeftOver&) / 10\n','CopyLeftOver&) / 100\n'); b=sub(b,'iFileMax% = 10\n','iFileMax% = 100\n')
b=sub(b,'If InFileVer$ <= OutFileVer$ Then','If InFileVer$ <= OutFileVer$ And SourcePath <> DestinationPath Then')
b=sub(b,'\tElseIf (Result& And VIF_WRITEPROT&) = VIF_WRITEPROT& Then\n','''\tElseIf (Result& And VIF_DIFFTYPE&) = VIF_DIFFTYPE& Then
\t    ' Same treatment when the file type differs
\t    Result& = VerInstallFile&(VIFF_FORCEINSTALL%, SrcFilename$, DestFileName$, SourcePath$, DestinationPath$, CurrDir$, TmpFile$, lpwTempFileLen%)
\t    CopyFile = True
\n'''+'\tElseIf (Result& And VIF_WRITEPROT&) = VIF_WRITEPROT& Then\n')
b=sub(b,'Chr$(44) + GroupPath$ + ")]"\n','Chr$(44) + GroupPath$ + ")]"\n\n    \' Remember the group for CreateProgManItem\n    SavedGroup = GroupName\n')
b=sub(b,'"[ShowGroup(groupname, 1)]"         ','"[ShowGroup(" + SavedGroup + ", 1)]"')
wr('SETUP1.BAS',b)
for f in('PATH.FRM','PATH.FRX','STATUS.FRM','MESSAGE.FRM','SETUP1.FRX'): shutil.copy(K+f,O+(f if f!='SETUP1.FRX' else 'SETUP1A.FRX'))
def geom(f,**kw):
    p=O+f; t=open(p,'rb').read().decode('latin1')
    h,s,r=t.partition('\n   Begin ')
    for k,v in kw.items():
        h,n=re.subn(r'(?m)^(   %s +=   )[^\s]+'%k,lambda m:m[1]+str(v),h); assert n==1 or k[:6]=='Client',(f,k,n)
        if not n: h=h.replace('   ControlBox ','   %-16s=   %s\r\n   ControlBox '%(k,v),1)
    open(p,'wb').write((h+s+r).encode('latin1'))
geom('PATH.FRM',ClientLeft=3105,ClientTop=6900,Left=3045,Top=6555)
geom('STATUS.FRM',ScaleWidth=4860,ScaleHeight=1935,ClientLeft=2520,ClientTop=4620,ClientWidth=4860,ClientHeight=1935,Left=2460,Top=4275,Width=4980,Height=2340)
geom('MESSAGE.FRM',ClientLeft=4620,ClientTop=5010,ClientWidth=4050,ClientHeight=1455,Left=4560,Top=4665,Width=4170,Height=1860)
f=rd('SETUP1.FRM')
f=f.replace('SETUP1.FRX','SETUP1A.FRX')
def pr(t,k,v): 
    t,n=re.subn(r'(?m)^(   %s +=   ).*$'%k,lambda m:m[1]+v,t,count=1); assert n==1,k; return t
for k,v in dict(ClientLeft='-255',ClientTop='5895',Left='-315',Top='5550',FontName='"Times New Roman"',FontSize='30').items(): f=pr(f,k,v)
f=sub(f,'   BackColor  ',"   AutoRedraw      =   -1  'True\n   BackColor  ")
f=sub(f,"   FillStyle       =   0  'Solid\n","   FillColor       =   &H00FF0000&\n")
i=f.index('\nConst APPNAME'); j=f.index('Sub DrawBackground')
D='''
Const APPNAME = "WINPLAN"
Const APPDIR = "C:\\PLAN1"    ' The default install directory
Const fDataAccess% = False
Const fODBC% = False
Const fBtrieve% = False
Const fOLE2% = False

' Set the total uncompressed file sizes
' by adding the sizes of the files
'
' WINPLAN itself, the ship list, the data files and
' the six bitmap libraries go into the install directory;
' the .VBX controls and support .DLLs go into SYSTEM.
'
Const WINSYSNEEDED = 857981  ' Files that go into WINDOWS and SYSTEM directory
Const OTHERNEEDED = 3997934   ' Files that don't go into the WINDOWS or SYSTEM directory

'''
ref=open('tools/gen/SETUP1.src',encoding='latin1').read()
k=f[j:]
k=sub(k,'''Sub DrawBackground ()
    Setup1.CurrentY = 5
    Setup1.CurrentX = 5
    Setup1.ForeColor = QBColor(15)
    Print APPNAME + " Setup"
''','''Sub DrawBackground ()
    Setup1.Cls
    Setup1.CurrentY = 5
    Setup1.CurrentX = 5
    Setup1.ForeColor = QBColor(12)
    DoEvents
    Print APPNAME + " Setup"
    Setup1.Circle (300, 240), 100, QBColor(14)
    For x! = .1 To 4 Step .1
       Setup1.Circle (300, 240), 100, QBColor(13), , , x!
    Next x!
''')
k=sub(k,'''        GoTo ErrorSetup
    End If

    '----------------------------------------------------
    ' SETUP.EXE passes''','''        GoTo ErrorSetup
    End If

    DrawBackground

    '----------------------------------------------------
    ' SETUP.EXE passes''')
k=sub(k,'defaultDrive$ = "A:"\n','defaultDrive$ = Left$(App.Path, 2)\n'); k=sub(k,'defaultText$ = "A:\\"\n','defaultText$ = App.Path\n')
k=sub(k,'install the test application in','install the " & APPNAME & " in'); k=sub(k,'install the Test Application properly','install the " & APPNAME & " properly')
a=k.index("    ' Test to see if loan.exe"); z=k.index("    '--------------------------------------------------\n    ' File Copying is over")
r=ref[ref.index('\nv1 = 144')+1:ref.index('    Unload StatusDlg')]
for x,y in (('v1','DiskSize'),('L_27f6','ErrorSetup'),('P7d0xxxxxxxxxxxxx','PromptForNextDisk'),('P4f8xxxx','CopyFile'),('s3$','SourcePath$'),('gsA$','winSysDir$'),('s10$','destPath$'),('s13$','F$')): r=r.replace(x,y)
k=k[:a]+r+k[z:]
I='''CreateProgManItem Setup1, destPath$ + "WINPLAN.EXE", "WINPLAN"
CreateProgManItem Setup1, destPath$ + "SHIPS.EXE", " SHIPS.EXE"
CreateProgManItem Setup1, destPath$ + "VPLHELP.HLP", " VPLHELP.HLP"
'''
k=sub(k,'    CreateProgManGroup Setup1, "My Loan Application", "LOAN.GRP"\n    CreateProgManItem Setup1, destPath$ + "LOAN.EXE", "My Loan Application"\n','CreateProgManGroup Setup1, "WINPLAN", "PLAN1.GRP"\n'+I)
k=sub(k,'        CreateProgManItem Setup1, destPath$ + "ODBCADM.EXE", "ODBC Administrator"\n',I)
k=sub(k,"    '------------------\n    ' Show Final message","    InstBMP destPath$\n\n    '------------------\n    ' Show Final message")
k=sub(k,'Sub Form_Paint ()\n    DrawBackground\n',"Sub Form_Paint ()\n'    DrawBackground\n")
k=sub(k,'FontItalic = True\n    \n    DrawBackground\n','FontItalic = True\n    \n    DoEvents\n\n')
k=sub(k,'''    winDrive$ = UCase$(Left$(winDir$, 1))
    winDir$ = UCase$(GetWindowsDir$())
''','''    winDir$ = UCase$(GetWindowsDir$())
    winDrive$ = UCase$(Left$(winDir$, 1))
''')
wr('SETUP1A.FRM',f[:i]+D+k)
wr('SETUP2.BAS','''Declare Function GetModuleUsage Lib "Kernel" (ByVal hModule As Integer) As Integer
' InstBMP joins the split bitmap libraries with SORT.BAT; PctBar draws a percentage bar

Sub InstBMP (destPath$)
Dim batchDir As String
Dim r As Integer
   StatusDlg.Show
   StatusDlg.Label1 = "Installing BMP files"

   batchDir = destPath$
   If Right$(batchDir, 1) <> "\\" Then batchDir = batchDir + "\\"
   batchFile$ = batchDir + "SORT.BAT"
   x% = Shell(batchFile$, 3)
   While GetModuleUsage(x%) > 0
      z% = DoEvents()
   Wend

   DoEvents
   MsgBox msg + "Ready to continue", 48, title$
   StatusDlg.Hide
End Sub

Sub PctBar (pos As Integer)
    percent = pos \\ 6
    If percent > 100 Then
        percent = 100
    End If
    StatusDlg.Picture2.Cls
    StatusDlg.Picture2.Line (0, 0)-((percent * (StatusDlg.Picture2.ScaleWidth / 100)), StatusDlg.Picture2.ScaleHeight), QBColor(4), BF

    Txt$ = Format$(CLng(percent)) + "%"
    StatusDlg.Picture2.CurrentX = (StatusDlg.Picture2.ScaleWidth - StatusDlg.Picture2.TextWidth(Txt$)) \\ 2
    StatusDlg.Picture2.CurrentY = (StatusDlg.Picture2.ScaleHeight - StatusDlg.Picture2.TextHeight(Txt$)) \\ 2
    StatusDlg.Picture2.Print Txt$

    r = BitBlt(StatusDlg.Picture1.hDC, 0, 0, StatusDlg.Picture2.ScaleWidth, StatusDlg.Picture2.ScaleHeight, StatusDlg.Picture2.hDC, 0, 0, SRCCOPY)

End Sub
''')
wr('SETUP1.MAK','''SETUP1A.FRM
SETUP1.GLB
SETUP1.BAS
SETUP2.BAS
PATH.FRM
STATUS.FRM
MESSAGE.FRM
ProjWinSize=88,412,224,215
ProjWinShow=2
Title="WINPLAN"
ExeName="SETUP1.EXE"
''')
