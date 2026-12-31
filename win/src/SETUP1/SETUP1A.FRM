VERSION 2.00
Begin Form Setup1 
   AutoRedraw      =   -1  'True
   BackColor       =   &H00400000&
   Caption         =   "Test App Setup"
   ClientHeight    =   2130
   ClientLeft      =   -255
   ClientTop       =   5895
   ClientWidth     =   5640
   ControlBox      =   0   'False
   FillColor       =   &H00FF0000&
   FontBold        =   -1  'True
   FontItalic      =   -1  'True
   FontName        =   "Times New Roman"
   FontSize        =   30
   FontStrikethru  =   0   'False
   FontUnderline   =   0   'False
   ForeColor       =   &H00000000&
   Height          =   2535
   Icon            =   SETUP1A.FRX:0000
   Left            =   -315
   LinkMode        =   1  'Source
   LinkTopic       =   "Form3"
   MaxButton       =   0   'False
   MinButton       =   0   'False
   ScaleHeight     =   142
   ScaleMode       =   3  'Pixel
   ScaleWidth      =   376
   Top             =   5550
   Width           =   5760
   Begin Label Label2 
      BorderStyle     =   1  'Fixed Single
      Caption         =   "To customize this setup program, modify the FORM_LOAD event procedure in this form."
      Height          =   435
      Left            =   15
      TabIndex        =   1
      Top             =   15
      Visible         =   0   'False
      Width           =   5625
   End
   Begin Label Label1 
      BorderStyle     =   1  'Fixed Single
      Caption         =   "This label used for DDE connection to the Program Manager"
      Height          =   390
      Left            =   15
      TabIndex        =   0
      Top             =   525
      Visible         =   0   'False
      Width           =   5610
   End
End
' --------------------------------------------------------------------------
' SETUP1A.FRM - WinPlan installer main background and setup driver
' --------------------------------------------------------------------------

Const APPNAME = "WINPLAN"
Const APPDIR = "C:\PLAN1"    ' The default install directory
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

' Sub DrawBackground - Draw Background
Sub DrawBackground ()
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
End Sub

Sub Form_Load ()
    
    '----------
    ' Initialize
    '----------
    dialogCaption$ = APPNAME + " Setup"
    ShowMainForm dialogCaption$

    winDir$ = UCase$(GetWindowsDir$())
    winDrive$ = UCase$(Left$(winDir$, 1))
    winSysDir$ = UCase$(GetWindowsSysDir$())
    
    '----------------------------------------------------
    ' Get Window version
    '----------------------------------------------------
    TheVerInfo& = GetVersion()
    WinVer& = TheVerInfo& And &HFFFF&
    If Val(Format$(WinVer& Mod 256) + "." + Format$(WinVer& \ 256)) >= 3.1 Then
        gfWin31% = True
    End If
    
    '----------------------------------------------------
    ' OLE 2.0 requires Win 3.1 or greater
    '----------------------------------------------------
    If fOLE2% And Not gfWin31% Then
        MsgBox "This application requires Windows 3.1 or later"
        GoTo ErrorSetup
    End If

    DrawBackground

    '----------------------------------------------------
    ' SETUP.EXE passes the source drive in a command
    ' argument.  If it is empty,  that means the user
    ' executed this .exe directly.  In that case, show
    ' a dialog to get the desired source directory.
    '----------------------------------------------------
    SourcePath$ = Command$
    If SourcePath$ = "" Then
        title$ = dialogCaption$
        caption1$ = "Please enter the drive or path containing the " + APPNAME + " source files."
        caption2$ = "Install From:"
        defaultDrive$ = Left$(App.Path, 2)
        defaultText$ = App.Path

        ShowPathDialog title$, caption1$, caption2$, defaultDrive$, defaultText$, SourcePath$, outButton$

        If outButton$ = "exit" Then GoTo ErrorSetup
    Else
        If Right$(SourcePath$, 1) <> "\" Then
            SourcePath$ = SourcePath$ + "\"
        End If
    End If


    '--------------------
    ' Get Destination Path
    '--------------------
    title$ = dialogCaption$
    caption1$ = "If you want to install the " & APPNAME & " in a different directory and/or drive, type the name of the directory."
    caption2$ = "Install To:"
    defaultDrive$ = "C:"
    defaultText$ = APPDIR

    ShowPathDialog title$, caption1$, caption2$, defaultDrive$, defaultText$, destPath$, outButton$

    If outButton$ = "exit" Then GoTo ErrorSetup
    
    '---------------------
    ' Sample Option Dialog
    '---------------------
'    ReDim Caption(1 To 4) As String
'    ReDim choice(1 To 4) As Integer
'
'    title$ = dialogCaption$
'    numOptions = 4
'    Caption(1) = "Sample Option 1"
'    Caption(2) = "Sample Option 2"
'    Caption(3) = "Sample Option 3"
'    Caption(4) = "Sample Option 4"
'    helpTxt$ = "Choose your options!   These options are not actually used by this setup program, but by looking in the SETUP1.FRM code you can see how to implement your own option dialogs."

'    ShowOptionDialog title$, numOptions, Caption$(), helpTxt$, choice(), outButton$

'    If outButton$ = "exit" Then
'        GoTo ErrorSetup
'    Else
'        If choice(1) Then MsgBox "Option #1 Selected", 48, "SETUP"
'        If choice(2) Then MsgBox "Option #2 Selected", 48, "SETUP"
'        If choice(3) Then MsgBox "Option #3 Selected", 48, "SETUP"
'        If choice(4) Then MsgBox "Option #4 Selected", 48, "SETUP"
'    End If


    '-----------------------------------------
    ' Dim disk space variables as Long Integers
    '-----------------------------------------
    Dim winSpaceFree As Long
    Dim sourceSpaceFree As Long
    Dim destSpaceFree As Long
    Dim totalNeeded As Long

    '---------------------------------------------------------
    ' If the Windows \SYSTEM directory is a subdirectory
    ' of the Windows directory, the proper place for
    ' installation of .VBXs and shared .DLLs is the
    ' Windows \SYSTEM directory.
    '
    ' If the Windows \SYSTEM directory is *not* a subdirectory
    ' of the Windows directory, then the user is running a
    ' shared version of Windows, and the proper place for
    ' installation of .VBXs and shared .DLLs is the
    ' Windows directory.
    '---------------------------------------------------------
    If InStr(winSysDir$, winDir$) = 0 Then
        winSysDir$ = winDir$
    End If

    
    '---------------------------------
    ' Get Drive Letters of directories
    '---------------------------------
    destDrive$ = UCase$(Left$(destPath$, 1))
    sourceDrive$ = UCase$(Left$(SourcePath$, 1))

    '---------------------------------
    ' Compute free disk space variables
    '---------------------------------
    winSpaceFree = GetDiskSpaceFree(winDrive$)
    destSpaceFree = GetDiskSpaceFree(destDrive$)
    
    '-----------------------------------------
    ' Check for enough disk space.
    '
    ' Some components are being installed into the
    ' Windows\SYSTEM directory.
    '
    ' So if the main destination path is on a
    ' different drive than the drive with
    ' the Windows \SYSTEM directory, we have to
    ' check both drives.
    '
    ' An example of this is when the user is installing
    ' the main product to drive D:, but the Windows
    ' directory is on drive c:
    ' -----------------------------------------
    totalNeeded = WINSYSNEEDED + OTHERNEEDED
    
    If winDrive$ = destDrive$ Then
        If destSpaceFree < totalNeeded Then
            MsgBox "There is not enough disk space on drive " + destDrive$ + ":   An estimated" + Str$(totalNeeded - destSpaceFree) + " additional bytes are needed.", 16, dialogCaption$
            GoTo ErrorSetup
        End If
    Else
        If winSpaceFree < WINSYSNEEDED Then
            MsgBox "There is not enough disk space on drive " + winDrive$ + ":  An estimated" + Str$(WINSYSNEEDED - winSpaceFree) + " additional bytes are needed.", 16, dialogCaption$
            GoTo ErrorSetup
        End If
        If destSpaceFree < OTHERNEEDED Then
            MsgBox "There is not enough disk space on drive " + destDrive$ + ":  An estimated" + Str$(OTHERNEEDED - destSpaceFree) + " additional bytes are needed.", 16, dialogCaption$
            GoTo ErrorSetup
        End If
        
    End If



    '----------------------------
    ' Create destination directory
    '----------------------------
    If Not CreatePath(destPath$) Then GoTo ErrorSetup
    

    '-----------------------------------------------------------
    ' Show Status Dialog -- This stays up while copying files
    ' It is required by the CopyFile routine
    '-----------------------------------------------------------
    ShowStatusDialog dialogCaption$, totalNeeded
    
    
    '-----------
    ' Copy Files
    '-----------

DiskSize = 144
If DiskSize = 144 Then
   If Not PromptForNextDisk(1, SourcePath$ + "WINPLAN.EX_") Then GoTo ErrorSetup
   If Not CopyFile(SourcePath$, winSysDir$, "GAUGE.VB_", "GAUGE.VBX") Then GoTo ErrorSetup
   If Not CopyFile(SourcePath$, winSysDir$, "SPIN.VB_", "SPIN.VBX") Then GoTo ErrorSetup
   If Not CopyFile(SourcePath$, winSysDir$, "THREED.VB_", "THREED.VBX") Then GoTo ErrorSetup
   If Not CopyFile(SourcePath$, winSysDir$, "MMSYSTEM.DL_", "MMSYSTEM.DLL") Then GoTo ErrorSetup
   If Not CopyFile(SourcePath$, winSysDir$, "CSSPIN.VB_", "CSSPIN.VBX") Then GoTo ErrorSetup
   If Not CopyFile(SourcePath$, winSysDir$, "CSTEXT.VB_", "CSTEXT.VBX") Then GoTo ErrorSetup
   If Not CopyFile(SourcePath$, winSysDir$, "MCI.VB_", "MCI.VBX") Then GoTo ErrorSetup
   If Not CopyFile(SourcePath$, destPath$, "WINPLAN.EX_", "WINPLAN.EXE") Then GoTo ErrorSetup
   If Not CopyFile(SourcePath$, destPath$, "VSHIP.EX_", "VSHIP.EXE") Then GoTo ErrorSetup
   If Not CopyFile(SourcePath$, winSysDir$, "TIPS1.VB_", "TIPS1.VBX") Then GoTo ErrorSetup
      F$ = winSysDir$
      If Right$(F$, 1) <> "\" Then F$ = F$ + "\"
      F$ = F$ + "DDEML.DLL"
      If Len(Dir$(F$)) = 0 Then
         If Not CopyFile(SourcePath$, winSysDir$, "DDEML.DL_", "DDEML.DLL") Then GoTo ErrorSetup
      End If
   If Not CopyFile(SourcePath$, destPath$, "BEAMSPEC.DA_", "BEAMSPEC.DAT") Then GoTo ErrorSetup
   If Not CopyFile(SourcePath$, destPath$, "ENGSPEC.DA_", "ENGSPEC.DAT") Then GoTo ErrorSetup
   If Not CopyFile(SourcePath$, destPath$, "PLANET.NM_", "PLANET.NM") Then GoTo ErrorSetup
   If Not CopyFile(SourcePath$, destPath$, "RACE.NM_", "RACE.NM") Then GoTo ErrorSetup
   If Not CopyFile(SourcePath$, destPath$, "SHIPS.EX_", "SHIPS.EXE") Then GoTo ErrorSetup
   If Not CopyFile(SourcePath$, destPath$, "SNOOKER.DA_", "SNOOKER.DAT") Then GoTo ErrorSetup
   If Not CopyFile(SourcePath$, destPath$, "STORM.NM_", "STORM.NM") Then GoTo ErrorSetup
   If Not CopyFile(SourcePath$, destPath$, "TORPSPEC.DA_", "TORPSPEC.DAT") Then GoTo ErrorSetup
   If Not CopyFile(SourcePath$, destPath$, "TRUEHULL.DA_", "TRUEHULL.DAT") Then GoTo ErrorSetup
   If Not CopyFile(SourcePath$, destPath$, "VPLHELP.HL_", "VPLHELP.HLP") Then GoTo ErrorSetup
   If Not CopyFile(SourcePath$, destPath$, "VPLOGO.IC_", "VPLOGO.ICO") Then GoTo ErrorSetup
   If Not CopyFile(SourcePath$, destPath$, "XYPLAN.DA_", "XYPLAN.DAT") Then GoTo ErrorSetup
   If Not CopyFile(SourcePath$, destPath$, "HULLSPEC.DA_", "HULLSPEC.DAT") Then GoTo ErrorSetup
   If Not CopyFile(SourcePath$, winSysDir$, "VPH35.DL_", "VPH35.DLL") Then GoTo ErrorSetup
   If Not CopyFile(SourcePath$, winSysDir$, "VSVBX.VB_", "VSVBX.VBX") Then GoTo ErrorSetup
   If Not CopyFile(SourcePath$, destPath$, "SORT.BA_", "SORT.BAT") Then GoTo ErrorSetup
   If Not PromptForNextDisk(2, SourcePath$ + "VPBMP2.XX_") Then GoTo ErrorSetup
   If Not CopyFile(SourcePath$, destPath$, "VPBMP2.XX_", "VPBMP2.XXX") Then GoTo ErrorSetup
   If Not CopyFile(SourcePath$, destPath$, "VPBMP3.XX_", "VPBMP3.XXX") Then GoTo ErrorSetup
   If Not CopyFile(SourcePath$, destPath$, "VPBMP4.XX_", "VPBMP4.XXX") Then GoTo ErrorSetup
   If Not PromptForNextDisk(3, SourcePath$ + "VPBMP5.XX_") Then GoTo ErrorSetup
   If Not CopyFile(SourcePath$, destPath$, "VPBMP5.XX_", "VPBMP5.XXX") Then GoTo ErrorSetup
   If Not CopyFile(SourcePath$, destPath$, "VPBMP1.XX_", "VPBMP1.XXX") Then GoTo ErrorSetup
   If Not CopyFile(SourcePath$, destPath$, "VPBMP6.XX_", "VPBMP6.XXX") Then GoTo ErrorSetup
Else
   If Not PromptForNextDisk(1, SourcePath$ + "WINPLAN.EX_") Then GoTo ErrorSetup
   If Not CopyFile(SourcePath$, winSysDir$, "GAUGE.VB_", "GAUGE.VBX") Then GoTo ErrorSetup
   If Not CopyFile(SourcePath$, winSysDir$, "SPIN.VB_", "SPIN.VBX") Then GoTo ErrorSetup
   If Not CopyFile(SourcePath$, winSysDir$, "THREED.VB_", "THREED.VBX") Then GoTo ErrorSetup
   If Not CopyFile(SourcePath$, winSysDir$, "MMSYSTEM.DL_", "MMSYSTEM.DLL") Then GoTo ErrorSetup
   If Not CopyFile(SourcePath$, winSysDir$, "CSSPIN.VB_", "CSSPIN.VBX") Then GoTo ErrorSetup
   If Not CopyFile(SourcePath$, winSysDir$, "CSTEXT.VB_", "CSTEXT.VBX") Then GoTo ErrorSetup
   If Not CopyFile(SourcePath$, winSysDir$, "MCI.VB_", "MCI.VBX") Then GoTo ErrorSetup
   If Not CopyFile(SourcePath$, destPath$, "WINPLAN.EX_", "WINPLAN.EXE") Then GoTo ErrorSetup
      F$ = winSysDir$
      If Right$(F$, 1) <> "\" Then F$ = F$ + "\"
      F$ = F$ + "DDEML.DLL"
      If Len(Dir$(F$)) = 0 Then
         If Not CopyFile(SourcePath$, winSysDir$, "DDEML.DL_", "DDEML.DLL") Then GoTo ErrorSetup
      End If
   If Not CopyFile(SourcePath$, destPath$, "BEAMSPEC.DA_", "BEAMSPEC.DAT") Then GoTo ErrorSetup
   If Not CopyFile(SourcePath$, destPath$, "ENGSPEC.DA_", "ENGSPEC.DAT") Then GoTo ErrorSetup
   If Not CopyFile(SourcePath$, destPath$, "PLANET.NM_", "PLANET.NM") Then GoTo ErrorSetup
   If Not CopyFile(SourcePath$, destPath$, "RACE.NM_", "RACE.NM") Then GoTo ErrorSetup
   If Not CopyFile(SourcePath$, destPath$, "SHIPS.EX_", "SHIPS.EXE") Then GoTo ErrorSetup
   If Not CopyFile(SourcePath$, destPath$, "SNOOKER.DA_", "SNOOKER.DAT") Then GoTo ErrorSetup
   If Not CopyFile(SourcePath$, destPath$, "STORM.NM_", "STORM.NM") Then GoTo ErrorSetup
   If Not CopyFile(SourcePath$, destPath$, "TORPSPEC.DA_", "TORPSPEC.DAT") Then GoTo ErrorSetup
   If Not CopyFile(SourcePath$, destPath$, "TRUEHULL.DA_", "TRUEHULL.DAT") Then GoTo ErrorSetup
   If Not CopyFile(SourcePath$, destPath$, "VPLHELP.HL_", "VPLHELP.HLP") Then GoTo ErrorSetup
   If Not CopyFile(SourcePath$, destPath$, "VPLOGO.IC_", "VPLOGO.ICO") Then GoTo ErrorSetup
   If Not CopyFile(SourcePath$, destPath$, "XYPLAN.DA_", "XYPLAN.DAT") Then GoTo ErrorSetup
   If Not CopyFile(SourcePath$, destPath$, "HULLSPEC.DA_", "HULLSPEC.DAT") Then GoTo ErrorSetup
   If Not CopyFile(SourcePath$, destPath$, "VPBMP4.XX_", "VPBMP4.XXX") Then GoTo ErrorSetup
   If Not CopyFile(SourcePath$, destPath$, "VPBMP6.XX_", "VPBMP6.XXX") Then GoTo ErrorSetup
   If Not CopyFile(SourcePath$, winSysDir$, "VPH35.DL_", "VPH35.DLL") Then GoTo ErrorSetup
   If Not CopyFile(SourcePath$, destPath$, "SCRAM21.OL_", "SCRAM21.OLE") Then GoTo ErrorSetup
   If Not CopyFile(SourcePath$, destPath$, "REG.KE_", "REG.KEY") Then GoTo ErrorSetup
   If Not PromptForNextDisk(2, SourcePath$ + "VPBMP1.XX_") Then GoTo ErrorSetup
   If Not CopyFile(SourcePath$, destPath$, "VPBMP1.XX_", "VPBMP1.XXX") Then GoTo ErrorSetup
   If Not CopyFile(SourcePath$, destPath$, "VPBMP2.XX_", "VPBMP2.XXX") Then GoTo ErrorSetup
   If Not PromptForNextDisk(3, SourcePath$ + "VPBMP3.XX_") Then GoTo ErrorSetup
   If Not CopyFile(SourcePath$, destPath$, "VPBMP3.XX_", "VPBMP3.XXX") Then GoTo ErrorSetup
   If Not CopyFile(SourcePath$, destPath$, "VPBMP5.XX_", "VPBMP5.XXX") Then GoTo ErrorSetup
   If Not CopyFile(SourcePath$, winSysDir$, "VSVBX.VB_", "VSVBX.VBX") Then GoTo ErrorSetup
End If
    '--------------------------------------------------
    ' File Copying is over, so unload the status dialog
    '--------------------------------------------------
    Unload StatusDlg


    '-----------------------------------------------------------
    ' Show static message while working on DDE to Program Manager
    '-----------------------------------------------------------
    ShowStaticMessageDialog dialogCaption$, "Creating Program Manager Icon..."


    '--------------------------------------
    ' Create program manager group and icon
    '--------------------------------------
CreateProgManGroup Setup1, "WINPLAN", "PLAN1.GRP"
CreateProgManItem Setup1, destPath$ + "WINPLAN.EXE", "WINPLAN"
CreateProgManItem Setup1, destPath$ + "SHIPS.EXE", " SHIPS.EXE"
CreateProgManItem Setup1, destPath$ + "VPLHELP.HLP", " VPLHELP.HLP"


    '-------------------------------------------------
    ' Since SETUP.EXE copies your setup program to the Windows
    ' directory, it is possible for your user to
    ' execute this program directly.
    '
    ' As a usability feature, you may wish to insert code
    ' here to install a program manager icon that executes
    ' your setup program in the windows drive.  This
    ' allows th user to re-run setup at a later time to
    ' install options that were not installed the first
    ' time.
    '-------------------------------------------------

    '-------------------
    ' Hide Static Message
    '-------------------
    MessageDlg.Hide
    

    '--------------------------------------------------------------
    ' If OLE2.DLL already exists, then ignore the OLE 2 flag.
    ' Otherwise, if we are installing an application that uses
    ' OLE 2.0, we need to register the OLE 2 DLL's via REGEDIT.EXE.
    '
    ' Do not copy OLE dlls unless you check the versions and assure
    ' that the versions you plan to install postdate the ones on
    ' the users machine.
    '
    '
    ' The data access engine and OLE 2.0 need to have SHARE.EXE
    ' loaded. Check AUTOEXEC.BAT and add if needed.  NOTE: If
    ' running Window For WorkGroup, then do not add SHARE.  WFW
    ' use its own sharing mechanism, VSHARE.386.
    '----------------------------------------------------------
    If fDataAccess% Or fOLE2% And Not FileExists(winSysDir$ + "\" + "OLE2.DLL") Then
        ret$ = Space$(255)
        x% = GetPrivateProfileString("BOOT", "NETWORK.DRV", "", ret$, Len(ret$), "SYSTEM.INI")
        If x% Then ret$ = Left(ret$, x%)
        If InStr(1, UCase$(ret$), "WFWNET.DRV") = 0 Then
            AddShareIfNeeded winSysDir$, "SHARE.EXE"
        End If
    End If

    '----------------------------
    ' Need to register OLE 2.0 dlls
    '----------------------------
    If fOLE2% And Not FileExists(winSysDir$ + "\" + "OLE2.DLL") Then
        x% = Shell("regedit /s ole2.reg")
    End If

    '-------------------------------------------------------
    ' Do not change this if statement.  Used by Setup Wizard
    '-------------------------------------------------------
    If fODBC% Then
CreateProgManItem Setup1, destPath$ + "WINPLAN.EXE", "WINPLAN"
CreateProgManItem Setup1, destPath$ + "SHIPS.EXE", " SHIPS.EXE"
CreateProgManItem Setup1, destPath$ + "VPLHELP.HLP", " VPLHELP.HLP"
        MsgBox "Before you can run a Visual Basic ODBC application using the SQL Server driver, you must first update the ODBC catalog of stored procedures.  These procedures are provided in the INSTCAT.SQL file.  Typically, the system administrator for SQL Server should install these procedures, using the SQL Server ISQL utility."
    End If

    '-------------------------------------------------------
    ' Do not change this if statement.  Used by Setup Wizard
    '-------------------------------------------------------
    If fBtrieve% Then
        ' See notes in Appendix C
        retstr$ = String$(255, 32)
        x% = GetPrivateProfileString%("BTRIEVE", "OPTIONS", "1", retstr$, Len(retstr$), "WIN.INI")
        If x% <= 1 Then
            x% = WritePrivateProfileString%("BTRIEVE", "OPTIONS", "/m:64 /p:4096 /b:16 /f:20 /l:40 /n:12 /t:" + destPath$ + "BTRIEVE.TRN", "WIN.INI")
        End If
    End If

    InstBMP destPath$

    '------------------
    ' Show Final message
    '------------------
    MsgBox APPNAME + " Installation is Complete!", 48, dialogCaption$
   
ExitSetup:
    Setup1.Hide
    RestoreProgMan         'Show the program manager
    End
    Exit Sub

ErrorSetup:
    MsgBox APPNAME + " is not properly installed.  Please re-run setup at a later time to install the " & APPNAME & " properly.", 48, dialogCaption$
    ChDrive winDrive$   ' Set back to hard disk
    ChDir Left$(winDir$, Len(winDir$) - 1)
    End
    Exit Sub
    
End Sub

Sub Form_Paint ()
'    DrawBackground
End Sub

'---------------------------------------------------------------
' Sets the form's caption, Paints 3-D Background Text, Shows Form
'---------------------------------------------------------------
Sub ShowMainForm (Caption$)
    Screen.MousePointer = 11
    Setup1.Caption = Caption$
    Setup1.Move 0, 0, Screen.Width, Screen.Height * .85
    Setup1.Show
    Setup1.Refresh

    Setup1.ScaleMode = 2
    Setup1.FontSize = 24
    Setup1.FontBold = True
    Setup1.FontItalic = True
    
    DoEvents

End Sub

' Sub ShowPathDialog - Show Path Dialog
Sub ShowPathDialog (title$, caption1$, caption2$, defaultDrive$, defaultText$, SourcePath$, outButton$)
        Screen.MousePointer = 11
        Load PathDlg
        PathDlg.Caption = title$
        PathDlg.Label1.Caption = caption1$
        PathDlg.Label2.Caption = caption2$
        PathDlg.inDrive.Tag = defaultDrive$
        PathDlg.Text1.Text = defaultText$
        PathDlg.Text1.SelStart = 0
        PathDlg.Text1.SelLength = Len(defaultText$)
        CenterForm PathDlg
        Screen.MousePointer = 0

        PathDlg.Show 1
        
        SourcePath$ = PathDlg.outPath.Tag
        outButton$ = PathDlg.outButton.Tag
        Unload PathDlg
End Sub

' Sub ShowStaticMessageDialog - Show Static Message Dialog
Sub ShowStaticMessageDialog (title$, Caption$)

    Load MessageDlg
    CenterForm MessageDlg
    MessageDlg.Caption = title$
    MessageDlg.Label.Caption = Caption$
    MessageDlg.Show
    MessageDlg.Refresh

End Sub

' Sub ShowStatusDialog - Show Status Dialog
Sub ShowStatusDialog (title$, totalBytes As Long)

    Load StatusDlg
    StatusDlg.Caption = title$
    StatusDlg.total.Tag = Str$(totalBytes)
    CenterForm StatusDlg
    StatusDlg.Show

End Sub

