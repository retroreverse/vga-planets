VERSION 2.00
Begin Form frmMain 
   BackColor       =   &H00FFFFFF&
   BorderStyle     =   3
   Caption         =   "VGA Planets"
   ClientHeight    =   5940
   ClientLeft      =   1410
   ClientTop       =   510
   ClientWidth     =   6945
   ClipControls    =   0
   ControlBox      =   0
   Height          =   6345
   Icon            =   MAIN.FRX:0000
   KeyPreview      =   -1
   Left            =   1350
   LinkMode        =   1
   LinkTopic       =   "Main"
   ScaleMode       =   3
   Top             =   165
   Width           =   7065
   Begin sivbLB csLabel1 
      Alignment       =   1
      BackColor       =   &H00000000&
      BackgroundStyle =   1
      BorderEffect    =   1
      BorderStyle     =   1
      Caption         =   "VGA Planets 3.5"
      ChiselColor     =   &H00FF0000&
      ChiselText      =   2
      FontBold        =   -1
      FontItalic      =   -1
      FontName        =   "Arial"
      FontSize        =   30
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   855
      LabelStyle      =   0
      Left            =   120
      TabIndex        =   0
      Top             =   120
      Width           =   6735
      WordWrap        =   0
   End
   Begin TextBox Text1 
      Height          =   285
      Left            =   240
      TabIndex        =   7
      Text            =   "Text1"
      Top             =   2160
      Visible         =   0
      Width           =   1215
   End
   Begin CommandButton cmdStart 
      Caption         =   "&Start"
      Height          =   495
      Left            =   240
      TabIndex        =   4
      Top             =   5280
      Width           =   1215
   End
   Begin CommandButton cmdExit 
      BackColor       =   &H008080FF&
      Caption         =   "E&xit"
      Height          =   495
      Left            =   5520
      TabIndex        =   3
      Top             =   5280
      Width           =   1215
   End
   Begin Label Label2 
      Alignment       =   2
      BackColor       =   &H00000000&
      Caption         =   "Deutsche Übersetzung: STC Computerservice"
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   0
      TabIndex        =   8
      Top             =   4320
      Visible         =   0
      Width           =   6855
   End
   Begin Label Label1 
      Alignment       =   2
      BackColor       =   &H00000000&
      Caption         =   "Version 3.52.007"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   375
      Left            =   2040
      TabIndex        =   6
      Top             =   1680
      Width           =   3135
   End
   Begin Label lblLoading 
      BackColor       =   &H00000000&
      Caption         =   "Loading Data .   .   ."
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FFFF&
      Height          =   375
      Left            =   2640
      TabIndex        =   5
      Top             =   3840
      Width           =   2175
   End
   Begin Image imgBMP 
      Height          =   1575
      Left            =   2760
      Top             =   2160
      Width           =   1695
   End
   Begin Label lbl1 
      Alignment       =   2
      BackColor       =   &H00000000&
      Caption         =   "For Windows"
      FontBold        =   -1
      FontItalic      =   -1
      FontName        =   "Arial"
      FontSize        =   19.5
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   495
      Left            =   1080
      TabIndex        =   2
      Top             =   1080
      Width           =   4935
   End
   Begin Label lbl2 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H000000FF&
      Height          =   855
      Left            =   1680
      TabIndex        =   1
      Top             =   4680
      Width           =   3735
   End
End
' --------------------------------------------------------------------------
' MAIN.FRM - WinPlan startup splash screen and initialization entry point
' --------------------------------------------------------------------------
DefInt A-Z
Sub cmdExit_Click ()
   End
End Sub

Sub cmdStart_Click ()
   Sig 5
   frmGLIST.Show
   frmMain.Hide
   frmMain.Tag = "X"
End Sub

Sub Form_KeyPress (KeyAscii As Integer)
   sTe1$ = LCase(Chr$(KeyAscii))
   If sTe1$ = "s" Then cmdStart = True
   If sTe1$ = "x" Then cmdExit = True
End Sub

Sub Form_Load ()
    Dim lV3 As Long









   If App.PrevInstance Then
       sTe1$ = App.Title
       App.Title = "... duplicate instance."
       frmMain.Caption = "... duplicate instance."
       AppActivate sTe1$
       SendKeys "% R", True
       End
   End If
   lVa1& = GetVersion()
   If lbl1.Caption = "Für Windows" Then Label2.Visible = True
   lVa2& = lVa1& And &HFFFF&
   sTe2$ = Str$(lVa2& And &HFF)
   sT3$ = LTrim$(Str$((lVa2& And &HFF00) / 256))
   Debug.Print "Windows Version: " + sTe2$ + "." + sT3$
   If (lVa2& And &HFF) = 3 And ((lVa2& And &HFF00) / 256) < 95 Then
      giG1D98 = 1
   Else
      giG1D98 = 0
   End If
   iV1 = Screen.Width / 2 - .5 * frmMain.Width
   iV2 = Screen.Height / 2 - .5 * frmMain.Height
   frmMain.Move iV1, iV2
   frmMain.Show
   cmdStart.Enabled = False
   cmdStart.Visible = False
   cmdExit.Enabled = False
   cmdExit.Visible = False
   gsGa11F2 = App.Path
   If Right$(gsGa11F2, 1) <> "\" Then gsGa11F2 = gsGa11F2 + "\"
   frmMain.BackColor = &H0&
   lbl2.Caption = "Copyright 1991 - 1996" + Chr(13) + "By Tim Wisseman"
   sT4$ = gsGa11F2 + "bmp\VPL14.BMP"
   If Len(Dir$(gsGa11F2 + "bmp", 16)) = 0 Then
      ListErrM "BMP Files missing"
   Else
      If Len(Dir$(sT4$)) = 0 Then
         ListErrM "BMP Files not installed"
      End If
   End If
   sT4$ = gsGa11F2 + "SCRAM21.OLE"
   If Len(Dir$(sT4$)) = 0 Then
     ListErrM "Registration Error!"
   End If
   sT4$ = gsGa11F2 + "REG.KEY"
   If Len(Dir$(sT4$)) = 0 Then
      ListErrM "Registration Key Error!"
   End If
   iV3 = 0
   iV4 = FreeFile
   Open sT4$ For Binary As #iV4
      Get #iV4, 151, lV3
   Close #iV4
   If lV3 = 666771 Then
      frmSetReg.Show 1
   Else
      If lV3 <> 13 Then
         ListErrM "Bad Registration Key!"
      End If
   End If
   DoEvents
   Randomize Timer
   iV5 = Rnd * 500
   iV5 = WrapCoordVal(iV5)
   sT4$ = gsGa11F2 + "BMP\VPL" + Trim(Str$(iV5)) + ".bmp"
   If giG1B06 = False Then imgBMP.Picture = LoadPicture(sT4$)
   ReadData
   Ans = -999
   Load frmPlanet
   Load frmShip
   Load frmSbase
   Load frmRace
   Ans = 0
   cmdStart.Enabled = True
   cmdStart.Visible = True
   cmdExit.Enabled = True
   cmdExit.Visible = True
   lblLoading.Visible = False
   cmdStart.SetFocus
End Sub

Sub Form_QueryUnload (Cancel As Integer, UnloadMode As Integer)
    ' no action



End Sub

