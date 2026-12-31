VERSION 2.00
Begin Form frmRace 
   BackColor       =   &H00808080&
   Caption         =   "VGA Planets 3.52.007"
   ClientHeight    =   5865
   ClientLeft      =   75
   ClientTop       =   345
   ClientWidth     =   6975
   ClipControls    =   0
   ForeColor       =   &H00000080&
   Height          =   6270
   Icon            =   RACE.FRX:0000
   KeyPreview      =   -1
   Left            =   15
   LinkMode        =   1
   LinkTopic       =   "WINPLANRACE"
   ScaleMode       =   3
   Top             =   0
   Width           =   7095
   Begin VideoSoftElastic VSElastic1 
      Align           =   5
      AutoSizeChildren =   7
      BackColor       =   &H00C0C0C0&
      ConvInfo        =   RACE.FRX:0302
      Height          =   5865
      Left            =   0
      TabIndex        =   19
      Top             =   0
      Width           =   6975
      Begin TextBox txtLINK 
         Height          =   285
         Left            =   3900
         LinkTimeout     =   500
         TabIndex        =   29
         Text            =   "Text1"
         Top             =   5460
         Visible         =   0
         Width           =   1095
      End
      Begin CommandButton cmdResize 
         Height          =   255
         Left            =   120
         TabIndex        =   27
         Top             =   1800
         Visible         =   0
         Width           =   255
      End
      Begin SSCommand cmdBack 
         Height          =   495
         Left            =   5880
         Picture         =   RACE.FRX:0311
         TabIndex        =   26
         Top             =   5280
         Width           =   975
      End
      Begin CommandButton cmdOptions 
         Caption         =   "Opt&ions"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   12
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   375
         Left            =   3960
         TabIndex        =   25
         Top             =   4920
         Width           =   1095
      End
      Begin Timer server 
         Interval        =   550
         Left            =   120
         Top             =   120
      End
      Begin SSCommand cmdNorm 
         Height          =   495
         Left            =   6360
         Picture         =   RACE.FRX:051B
         TabIndex        =   22
         Top             =   4560
         Width           =   495
      End
      Begin VideoSoftElastic VSElastic2 
         AutoSizeChildren =   7
         BackColor       =   &H00808080&
         BevelInnerWidth =   0
         BevelOuter      =   4
         BevelOuterWidth =   4
         BorderWidth     =   8
         ConvInfo        =   RACE.FRX:0685
         Height          =   3720
         IntBkg          =   &H00808080&
         Left            =   2280
         TabIndex        =   0
         Top             =   120
         Width           =   4575
         Begin SSCommand cmdRAW 
            Caption         =   "RAW!"
            Height          =   375
            Left            =   1320
            Picture         =   RACE.FRX:0694
            TabIndex        =   28
            Top             =   2100
            Visible         =   0
            Width           =   1815
         End
         Begin sivbLB lblName 
            Alignment       =   1
            BackColor       =   &H00808080&
            BackgroundStyle =   1
            BorderEffect    =   0
            BorderStyle     =   0
            ChiselColor     =   &H00000000&
            ChiselText      =   2
            FontBold        =   -1
            FontItalic      =   -1
            FontName        =   "Arial"
            FontSize        =   15.75
            FontStrikethru  =   0
            FontUnderline   =   0
            ForeColor       =   &H0000FFFF&
            Height          =   495
            LabelStyle      =   0
            Left            =   120
            TabIndex        =   14
            Top             =   120
            Width           =   4335
            WordWrap        =   0
         End
         Begin SSCommand cmdTacCom 
            Caption         =   "TacCom"
            FontBold        =   -1
            FontItalic      =   0
            FontName        =   "Times New Roman"
            FontSize        =   9.75
            FontStrikethru  =   0
            FontUnderline   =   0
            Height          =   375
            Left            =   2400
            Picture         =   RACE.FRX:0698
            TabIndex        =   24
            Top             =   1680
            Visible         =   0
            Width           =   1815
         End
         Begin SSCommand cmdMFORCES 
            Caption         =   "Market Forces"
            FontBold        =   -1
            FontItalic      =   0
            FontName        =   "Times New Roman"
            FontSize        =   9.75
            FontStrikethru  =   0
            FontUnderline   =   0
            Height          =   375
            Left            =   360
            Picture         =   RACE.FRX:069C
            TabIndex        =   23
            Top             =   1680
            Visible         =   0
            Width           =   1815
         End
         Begin Label lblMess 
            BackColor       =   &H00400000&
            FontBold        =   -1
            FontItalic      =   0
            FontName        =   "Times New Roman"
            FontSize        =   15
            FontStrikethru  =   0
            FontUnderline   =   0
            ForeColor       =   &H0000FF00&
            Height          =   375
            Left            =   120
            TabIndex        =   15
            Top             =   720
            Width           =   4335
         End
         Begin Label lblVCR 
            BackColor       =   &H00400000&
            FontBold        =   -1
            FontItalic      =   0
            FontName        =   "Times New Roman"
            FontSize        =   15
            FontStrikethru  =   0
            FontUnderline   =   0
            ForeColor       =   &H0000FF00&
            Height          =   375
            Left            =   120
            TabIndex        =   16
            Top             =   1200
            Width           =   4335
         End
         Begin Label Label1 
            BackStyle       =   0
            Caption         =   "This program is registered to:"
            FontBold        =   -1
            FontItalic      =   0
            FontName        =   "Times New Roman"
            FontSize        =   9.75
            FontStrikethru  =   0
            FontUnderline   =   0
            Height          =   255
            Left            =   360
            TabIndex        =   18
            Top             =   2580
            Width           =   3615
         End
         Begin Label lblRegAddress 
            BackColor       =   &H00808080&
            FontBold        =   -1
            FontItalic      =   0
            FontName        =   "Times New Roman"
            FontSize        =   9.75
            FontStrikethru  =   0
            FontUnderline   =   0
            ForeColor       =   &H00000080&
            Height          =   255
            Left            =   240
            TabIndex        =   20
            Top             =   3300
            Width           =   4095
         End
         Begin Label lblRegName 
            BackColor       =   &H00808080&
            FontBold        =   -1
            FontItalic      =   0
            FontName        =   "Times New Roman"
            FontSize        =   9.75
            FontStrikethru  =   0
            FontUnderline   =   0
            ForeColor       =   &H00000080&
            Height          =   255
            Left            =   240
            TabIndex        =   21
            Top             =   2940
            Width           =   4095
         End
      End
      Begin CommandButton cmdShip 
         Caption         =   "&Starships"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   12
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   375
         Left            =   120
         TabIndex        =   1
         Top             =   3945
         Width           =   1575
      End
      Begin CommandButton cmdPlanet 
         Caption         =   "&Planets"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   12
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   375
         Left            =   120
         TabIndex        =   2
         Top             =   4410
         Width           =   1575
      End
      Begin CommandButton cmdBase 
         Caption         =   "Star&bases"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   12
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   375
         Left            =   120
         TabIndex        =   3
         Top             =   4920
         Width           =   1575
      End
      Begin CommandButton cmdChart 
         Caption         =   "Star &Charts"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   12
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   375
         Left            =   120
         TabIndex        =   4
         Top             =   5370
         Width           =   1575
      End
      Begin CommandButton cmdWrite 
         Caption         =   "&Write Message"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   12
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   375
         Left            =   1920
         TabIndex        =   6
         Top             =   4410
         Width           =   1935
      End
      Begin CommandButton cmdScore 
         Caption         =   "Sc&ores"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   12
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   375
         Left            =   5160
         TabIndex        =   11
         Top             =   3945
         Width           =   1095
      End
      Begin CommandButton cmdPassword 
         Caption         =   "PASSWOR&D"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   375
         Left            =   1920
         TabIndex        =   8
         Top             =   5370
         Width           =   1815
      End
      Begin CommandButton cmdRead 
         Caption         =   "&Read Messages"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   12
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   375
         Left            =   1920
         TabIndex        =   5
         Top             =   3945
         Width           =   1935
      End
      Begin SSCommand cmdFlip 
         Height          =   480
         Left            =   6360
         Picture         =   RACE.FRX:06A0
         TabIndex        =   13
         Top             =   3945
         Width           =   495
      End
      Begin CommandButton cmdHelp 
         Caption         =   "&Help"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   12
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   375
         Left            =   5160
         TabIndex        =   12
         Top             =   4410
         Width           =   1095
      End
      Begin CommandButton cmdFind 
         Caption         =   "&Find Object"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   12
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   375
         Left            =   1920
         TabIndex        =   7
         Top             =   4890
         Width           =   1815
      End
      Begin CommandButton cmdAuto 
         Caption         =   "Au&to"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   12
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   375
         Left            =   3960
         TabIndex        =   9
         Top             =   3945
         Width           =   1095
      End
      Begin CommandButton cmdVCR 
         Caption         =   "&VCR"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   12
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   375
         Left            =   3960
         TabIndex        =   10
         Top             =   4410
         Width           =   1095
      End
      Begin Image imgSim 
         Height          =   1455
         Left            =   360
         Stretch         =   -1
         Top             =   240
         Width           =   1695
      End
      Begin Image imgLeader 
         Height          =   1455
         Left            =   360
         Stretch         =   -1
         Top             =   2040
         Width           =   1695
      End
   End
   Begin MMControl MCI 
      BackVisible     =   0
      BorderStyle     =   0
      EjectVisible    =   0
      Enabled         =   0
      Height          =   375
      Left            =   -240
      NextVisible     =   0
      PauseVisible    =   0
      PlayVisible     =   0
      PrevVisible     =   0
      RecordVisible   =   0
      StepVisible     =   0
      StopVisible     =   0
      TabIndex        =   17
      Top             =   240
      Visible         =   0
      Width           =   420
   End
End
' --------------------------------------------------------------------------
' RACE.FRM - Race command center and main session hub
' --------------------------------------------------------------------------
DefInt A-Z
Dim mVa1A As Integer
Sub cmdAuto_Click ()
   frmAuto.Show
End Sub

Sub cmdBack_Click ()
   If WindowState = 0 Then
      Px(21) = frmRace.Left
      Py(21) = frmRace.Top
      glGa1248(21) = frmRace.Width
      glGa125E(21) = frmRace.Height
   End If
   giGa1274(21) = frmRace.WindowState
   frmShip.picmap.Cls
   frmShip.lblID.Caption = "X"
   frmShip.lblName.Caption = "Unknown"
   frmShip.lblClass.Caption = "?"
   frmShip.imgShip.Picture = LoadPicture("")
   Unload frmRace
   frmRacePick.Show
End Sub

Sub cmdBase_Click ()
   BindSbaseF
End Sub

Sub cmdChart_Click ()
   BindStarmap
End Sub

Sub cmdFind_Click ()
   frmFind.Show
   Stat(15) = 1
End Sub

Sub cmdFlip_Click ()
   frmbutbar.Show
   frmRace.Hide
   DoEvents
   FixWinCap
End Sub

Sub cmdHelp_Click ()
   DoHp Main_Contents
End Sub

Sub cmdMFORCES_Click ()
   sT1$ = gsGa11F2 + "mforces " + gs11F6 + " /" + Trim$(Str$(gi10EA))
   iV1 = Shell(sT1$, 1)
End Sub

Sub cmdNorm_Click ()
   WindowState = 0
   mVa1A = 1
   Height = 6270
   Width = 7095
   mVa1A = 0
   cmdResize_Click
End Sub

Sub cmdOptions_Click ()
   frmOptions.Show
End Sub

Sub cmdPassword_Click ()








   PopForms
   frmNewPass.Show 1
   Unload frmNewPass
   If Ans = 0 Then
      MsgTxt = "Password remains the same"
      frmWarning.Move frmRace.Left, frmRace.Top
      frmWarning.Show 1
   End If
   If Ans = 1 Then
      MsgTxt = "Password has been changed" + Chr(13)
      MsgTxt = MsgTxt + "It will take effect next turn"
      frmWarning.Move frmRace.Left, frmRace.Top
      frmWarning.Show 1
   End If
   If Ans = 2 Then
      MsgTxt = "Password has been removed" + Chr(13)
      MsgTxt = MsgTxt + "There will be no password next turn"
      frmWarning.Move frmRace.Left, frmRace.Top
      frmWarning.Show 1
   End If
   Unload frmWarning
End Sub

Sub cmdPlanet_Click ()
   BindWorldFrm
End Sub

Sub cmdRAW_Click ()
   sT1$ = gsGa11F2 + "vgapraw " + gs11F6 + " /" + Trim$(Str$(gi10EA))
   iV1 = Shell(sT1$, 1)
End Sub

Sub cmdRead_Click ()
   If Stat(16) = -1 Then
      frmReadMess.Show
      frmReadMess.SetFocus
   Else
      frmReadMess.Show
      frmReadMess.cmdRefresh.Value = True
   End If
   Stat(16) = 1
End Sub

Sub cmdScore_Click ()
   frmScore.Show
End Sub

Sub cmdShip_Click ()
   CallShipFm
End Sub

Sub cmdTacCom_Click ()
   sT1$ = gsGa11F2 + "taccom " + gs11F6 + " /" + Trim$(Str$(gi10EA))
   iV1 = Shell(sT1$, 1)
End Sub

Sub cmdVCR_Click ()
   Stat(18) = 1
   frmVCR.Show
End Sub

Sub cmdWrite_Click ()
   Sig 7
   Stat(17) = 1
   frmSendMess.Show
End Sub

Sub Form_Activate ()
   imgSim.Visible = True
   imgLeader.Visible = True
   If frmMain.Visible = True Then frmRace.Hide
   If frmRacePick.Visible = True Then frmRace.Hide
   FormActive = 1
End Sub

Sub Form_Deactivate ()
   imgSim.Visible = False
   imgLeader.Visible = False
End Sub

Sub Form_KeyDown (KeyCode As Integer, Shift As Integer)

   If KeyCode = &H1B Then
      cmdBack = True
   End If
End Sub

Sub Form_KeyPress (KeyAscii As Integer)
   sT1$ = LCase(Chr$(KeyAscii))
   Select Case sT1$
      Case "s"
         If cmdShip.Enabled = True Then cmdShip = True
      Case "p"
         If cmdPlanet.Enabled = True Then cmdPlanet = True
      Case "b"
         If cmdBase.Enabled = True Then cmdBase = True
      Case "c", "z"
         If cmdChart.Enabled = True Then cmdChart = True
      Case "r"
         If cmdRead.Enabled = True Then cmdRead = True
      Case "w"
         cmdWrite = True
      Case "-", "f", "*"
         cmdFind = True
      Case "d"
         cmdPassword = True
      Case "t"
         cmdAuto = True
      Case "v"
         cmdVCR = True
      Case "o"
         cmdScore = True
      Case "h"
         cmdHelp = True
      Case "g"
         cmdBack = True
      Case "a"
         cmdNorm = True
      Case "l"
         cmdFlip = True
      Case "i"
         cmdOptions = True
   End Select
End Sub

Sub Form_Load ()
   If giGa1274(21) = 0 Then
      frmRace.Move Px(21), Py(21)
      If glGa125E(21) > 100 And glGa1248(21) > 100 Then
         iV1 = 0
         If Height <> glGa125E(21) Then iV1 = 1
         If Width <> glGa1248(21) Then iV1 = 1
         mVa1A = 1
         frmRace.Height = glGa125E(21)
         frmRace.Width = glGa1248(21)
         mVa1A = 0
         If iV1 = 1 Then cmdResize_Click
      End If
   Else
      WindowState = 2
   End If
   If Len(Dir$(gsGa11F2 + "mforces.exe")) > 0 Then
      cmdMFORCES.Visible = True
   End If
   If Len(Dir$(gsGa11F2 + "taccom.exe")) > 0 Then
      cmdTacCom.Visible = True
      frmbutbar.cmdTac.Visible = True
   End If
   If Len(Dir$(gsGa11F2 + "vgapraw.exe")) > 0 Then
      cmdRAW.Visible = True
   End If
End Sub

Sub Form_Resize ()
   If mVa1A = 0 Then cmdResize = True
End Sub

Sub Form_Unload (Cancel As Integer)
   PopForms
   If gi10EA > 0 Then DumpPref
   If WindowState = 0 Then
      Px(21) = Left
      Py(21) = Top
      glGa1248(21) = frmRace.Width
      glGa125E(21) = frmRace.Height
   End If
   giGa1274(21) = WindowState
   frmRacePick.Show
End Sub

Sub server_Timer ()
   If Stat(5) = 1 Then WRefreshShipF "X", 2
   If Stat(1) = 1 Then RefreshPlanFm "X", 2
   If Stat(9) = 1 Then SurveyLoadImage "X", "X", 2
   If Stat(2) = 1 Then BindBuildSurvy "X", 2
End Sub

Sub txtLINK_Change ()

   ChkCheat
End Sub

Sub cmdResize_Click ()


   If frmRace.WindowState = 1 Then PopForms
    Static mVa8E As Integer
   If mVa8E = 0 Then
      mVa8E = 1
      Exit Sub
   End If
   giG1D96 = 0
   If Height < glGa125E(21) Then giG1D96 = 1
   If Width < glGa1248(21) Then giG1D96 = 1
   VSElastic1.Visible = False
   f1! = frmRace.ScaleHeight
   f2! = frmRace.ScaleWidth
   f3! = f1! / 390
   f4! = f2! / 450
   f3! = Int(f3! * 4) / 4
   f4! = Int(f4! * 4) / 4
   If f3! < f4! Then
      f5! = f3!
   Else
      f5! = f4!
   End If
   f6! = giG16C8(1)
   f6! = f6! / 100
   f5! = f5! * f6!
   If f5! < .1 Then f5! = .1
   If giG1D98 = 1 Then
      If f5! < 1 Then f5! = 1
   End If
   f7! = f5! * 9.75
   f8! = f5! * 12
   f9! = f5! * 8.25
   f10! = f5! * 15.75
   lblName.FontSize = f10!
   lblMess.FontSize = f10!
   lblVCR.FontSize = f10!
   lblRegName.FontSize = f7!
   lblRegAddress.FontSize = f7!
   Label1.FontSize = f9!
   cmdShip.FontSize = f8!
   cmdPlanet.FontSize = f8!
   cmdBase.FontSize = f8!
   cmdChart.FontSize = f8!
   cmdRead.FontSize = f8!
   cmdWrite.FontSize = f8!
   cmdFind.FontSize = f8!
   cmdPassword.FontSize = f8!
   cmdAuto.FontSize = f8!
   cmdVCR.FontSize = f8!
   cmdScore.FontSize = f8!
   cmdHelp.FontSize = f8!
   cmdBack.FontSize = f8!
   cmdTacCom.FontSize = f7!
   cmdMFORCES.FontSize = f7!
   cmdOptions.FontSize = f8!
   VSElastic1.Visible = True
   If Stat(7) = 1 And giG1D96 = 1 Then
      gi1D92 = 1
   End If
End Sub

