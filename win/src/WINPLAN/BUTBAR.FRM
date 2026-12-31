VERSION 2.00
Begin Form frmbutbar 
   BackColor       =   &H00808080&
   BorderStyle     =   1
   Caption         =   "Planets 3.5"
   ClientHeight    =   480
   ClientLeft      =   60
   ClientTop       =   345
   ClientWidth     =   7590
   ClipControls    =   0
   ControlBox      =   0
   Height          =   885
   Icon            =   BUTBAR.FRX:0000
   KeyPreview      =   -1
   Left            =   0
   LinkTopic       =   "Form1"
   MaxButton       =   0
   MinButton       =   0
   ScaleMode       =   1
   Top             =   0
   Width           =   7710
   Begin SSCommand cmdTac 
      Height          =   495
      Left            =   4650
      Picture         =   BUTBAR.FRX:0302
      TabIndex        =   14
      Top             =   0
      Visible         =   0
      Width           =   495
   End
   Begin MabryTips Tips1 
      BackColor       =   &H0080FFFF&
      Caption         =   "Tips1"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   270
      Interval        =   750
      Interval2       =   165
      Left            =   6120
      TipAlignment    =   0
      Top             =   480
      UseTag          =   -1
      Width           =   540
      XOffset         =   4
      YOffset         =   16
   End
   Begin SSCommand cmdOPT 
      Height          =   495
      Left            =   6120
      Picture         =   BUTBAR.FRX:050E
      TabIndex        =   13
      Top             =   0
      Width           =   540
   End
   Begin SSCommand cmdPlanet 
      Height          =   495
      Left            =   510
      Picture         =   BUTBAR.FRX:0710
      TabIndex        =   12
      Top             =   0
      Width           =   540
   End
   Begin SSCommand cmdSbase 
      Height          =   495
      Left            =   1035
      Picture         =   BUTBAR.FRX:091A
      TabIndex        =   11
      Top             =   0
      Width           =   525
   End
   Begin SSCommand cmdShip 
      Height          =   495
      Left            =   0
      Picture         =   BUTBAR.FRX:0B24
      TabIndex        =   10
      Top             =   0
      Width           =   525
   End
   Begin SSCommand cmdScore 
      Height          =   495
      Left            =   3090
      Picture         =   BUTBAR.FRX:0D2E
      TabIndex        =   9
      Top             =   0
      Width           =   525
   End
   Begin SSCommand cmdRMess 
      Height          =   495
      Left            =   2055
      Picture         =   BUTBAR.FRX:0F38
      TabIndex        =   8
      Top             =   0
      Width           =   540
   End
   Begin SSCommand cmdChart 
      Height          =   495
      Left            =   1545
      Picture         =   BUTBAR.FRX:1142
      TabIndex        =   7
      Top             =   0
      Width           =   525
   End
   Begin SSCommand cmdExit 
      Height          =   495
      Left            =   7080
      Picture         =   BUTBAR.FRX:134C
      TabIndex        =   6
      Top             =   0
      Width           =   525
   End
   Begin SSCommand cmdVCR 
      Height          =   495
      Left            =   3600
      Picture         =   BUTBAR.FRX:1556
      TabIndex        =   5
      Top             =   0
      Width           =   555
   End
   Begin SSCommand cmdWmess 
      Height          =   495
      Left            =   2580
      Picture         =   BUTBAR.FRX:1760
      TabIndex        =   4
      Top             =   0
      Width           =   525
   End
   Begin SSCommand cmdFlip 
      Height          =   495
      Left            =   6600
      Picture         =   BUTBAR.FRX:196A
      TabIndex        =   3
      Top             =   0
      Width           =   525
   End
   Begin SSCommand cmdFind 
      Height          =   495
      Left            =   4125
      Picture         =   BUTBAR.FRX:1B74
      TabIndex        =   2
      Top             =   0
      Width           =   525
   End
   Begin SSCommand cmdAuto 
      Height          =   495
      Left            =   5150
      Picture         =   BUTBAR.FRX:1D7E
      TabIndex        =   1
      Top             =   0
      Width           =   525
   End
   Begin SSCommand cmdHelp 
      Height          =   495
      Left            =   5640
      Picture         =   BUTBAR.FRX:1F88
      TabIndex        =   0
      Top             =   0
      Width           =   540
   End
End
' --------------------------------------------------------------------------
' BUTBAR.FRM - Floating main toolbar with quick-launch buttons
' --------------------------------------------------------------------------
Sub cmdAuto_Click ()
   Sig 2
   frmAuto.Show
End Sub

Sub cmdChart_Click ()
   BindStarmap
End Sub

Sub cmdExit_Click ()
   Px(22) = frmbutbar.Left
   Py(22) = frmbutbar.Top
   Unload frmRace
   frmRacePick.Show
   Unload frmbutbar
End Sub

Sub cmdFind_Click ()
   Sig 2
   frmFind.Show
   Stat(15) = 1
End Sub

Sub cmdFlip_Click ()
   Sig 3
   frmRace.Show
   frmbutbar.Hide
End Sub

Sub cmdHelp_Click ()
   DoHp Main_Contents
End Sub

Sub cmdOPT_Click ()
   frmOptions.Show
End Sub

Sub cmdPlanet_Click ()
   BindWorldFrm
End Sub

Sub cmdRMess_Click ()
   Sig 2
   If Stat(16) = -1 Then
      frmReadMess.Show
      frmReadMess.SetFocus
   Else
      frmReadMess.Show
      frmReadMess.cmdRefresh.Value = True
   End If
   Stat(16) = 1
End Sub

Sub cmdSbase_Click ()
   BindSbaseF
End Sub

Sub cmdScore_Click ()
   Sig 2
   frmScore.Show
End Sub

Sub cmdShip_Click ()
   CallShipFm
End Sub

Sub cmdTac_Click ()
   sText1$ = gsGa11F2 + "taccom " + gs11F6 + " /" + Trim$(Str$(gi10EA))
   vItem1 = Shell(sText1$, 1)
End Sub

Sub cmdVCR_Click ()
   Sig 2
   Stat(18) = 1
   frmVCR.Show
End Sub

Sub cmdWmess_Click ()
   Sig 7
   Stat(17) = 1
   frmSendMess.Show
End Sub

Sub Form_Activate ()
   If frmRace.Visible = True Then Unload frmbutbar
   If frmRacePick.Visible = True Then Unload frmbutbar
   If frmBye.Visible = True Then Unload frmbutbar
   If frmMain.Visible = True Then Unload frmbutbar
   FormActive = 1
End Sub

Sub Form_Deactivate ()
    ' no action



End Sub

Sub Form_GotFocus ()
   If frmRace.Visible = True Then frmbutbar.Hide
   If frmRacePick.Visible = True Then frmbutbar.Hide
   If frmBye.Visible = True Then frmbutbar.Hide
   If frmMain.Visible = True Then frmbutbar.Hide
End Sub

Sub Form_KeyDown (KeyCode As Integer, Shift As Integer)


   If frmRace.Visible = True Then frmbutbar.Hide
   If frmRacePick.Visible = True Then frmbutbar.Hide
   If frmBye.Visible = True Then frmbutbar.Hide
   If frmMain.Visible = True Then frmbutbar.Hide
   sText1$ = LCase(Chr$(KeyCode))
   Select Case sText1$
      Case "s"
         If cmdShip.Enabled = True Then cmdShip = True
      Case "p"
         If cmdPlanet.Enabled = True Then cmdPlanet = True
      Case "b"
         If cmdSbase.Enabled = True Then cmdSbase = True
      Case "c", "z"
         If cmdChart.Enabled = True Then cmdChart = True
      Case "r"
         If cmdRMess.Enabled = True Then cmdRMess = True
      Case "w"
         cmdWmess = True
      Case "*", "f"
         cmdFind = True
      Case "i"
         cmdOPT = True
      Case "t"
         cmdAuto = True
      Case "v"
         cmdVCR = True
      Case "o"
         cmdScore = True
      Case "h", "?"
         cmdHelp = True
      Case "g"
         cmdExit = True
      Case "l"
         cmdFlip = True
   End Select
   If KeyCode = &H1B Then
      cmdExit = True
   End If
End Sub

Sub Form_Load ()







   frmbutbar.Move Px(22), Py(22)
   FixWinCap
   If Top < -10 Then Top = 0
   If Top > Screen.Height - 10 Then Top = 0
   If Left < -10 Then Left = 0
   If Left > Screen.Width - 10 Then Left = 0
   cmdShip.Tag = "Starship"
   cmdPlanet.Tag = "Planet"
   cmdSbase.Tag = "StarBase"
   cmdChart.Tag = "Starcharts"
   cmdRMess.Tag = "Read incoming messages"
   cmdWmess.Tag = "Write messages to other players"
   cmdScore.Tag = "Game score"
   cmdVCR.Tag = "Visual Combat Recorder"
   cmdFind.Tag = "Find object"
   cmdAuto.Tag = "Auto commands"
   cmdHelp.Tag = "Help"
   cmdOPT.Tag = "Options"
   cmdFlip.Tag = "Toggle between tool bar and main race window"
   cmdExit.Tag = "Good bye"
End Sub

