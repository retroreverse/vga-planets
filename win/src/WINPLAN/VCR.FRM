VERSION 2.00
Begin Form frmVCR 
   AutoRedraw      =   -1
   BackColor       =   &H00000000&
   BorderStyle     =   3
   Caption         =   "Video Combat Recorder"
   ClientHeight    =   6600
   ClientLeft      =   75
   ClientTop       =   345
   ClientWidth     =   9510
   Height          =   7005
   Icon            =   VCR.FRX:0000
   KeyPreview      =   -1
   Left            =   15
   LinkTopic       =   "Form1"
   MaxButton       =   0
   MinButton       =   0
   ScaleMode       =   3
   Top             =   0
   Width           =   9630
   Begin PictureBox picRed2 
      AutoRedraw      =   -1
      BackColor       =   &H00FFFFFF&
      BorderStyle     =   0
      Height          =   735
      Left            =   600
      ScaleMode       =   3
      TabIndex        =   45
      Top             =   3000
      Visible         =   0
      Width           =   735
   End
   Begin PictureBox picRed1 
      AutoRedraw      =   -1
      BackColor       =   &H00FFFFFF&
      BorderStyle     =   0
      FillColor       =   &H00FFFFFF&
      Height          =   735
      Left            =   600
      ScaleMode       =   3
      TabIndex        =   44
      Top             =   3000
      Visible         =   0
      Width           =   735
   End
   Begin Frame Frame1 
      BackColor       =   &H00000000&
      ForeColor       =   &H00000000&
      Height          =   735
      Left            =   3840
      TabIndex        =   43
      Top             =   3000
      Width           =   2295
      Begin Label Label9 
         BackColor       =   &H00000000&
         Caption         =   "Microns"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FFFF&
         Height          =   255
         Left            =   1320
         TabIndex        =   47
         Top             =   360
         Width           =   855
      End
      Begin Label Label4 
         BackColor       =   &H00000000&
         Caption         =   "Kellicams"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FFFF&
         Height          =   255
         Left            =   1320
         TabIndex        =   46
         Top             =   120
         Width           =   855
      End
      Begin Label lblClock 
         BackStyle       =   0
         ForeColor       =   &H000000FF&
         Height          =   255
         Left            =   240
         TabIndex        =   25
         Top             =   360
         Width           =   855
      End
      Begin Label lblDist 
         BackStyle       =   0
         ForeColor       =   &H0000FF00&
         Height          =   255
         Left            =   240
         TabIndex        =   42
         Top             =   120
         Width           =   855
      End
   End
   Begin Timer timVCR 
      Left            =   0
      Top             =   3240
   End
   Begin ListBox lstVCR 
      BackColor       =   &H0000FF00&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00000000&
      Height          =   2025
      Left            =   1200
      TabIndex        =   16
      Top             =   120
      Width           =   7215
   End
   Begin SSPanel panVCR 
      BevelInner      =   2
      Height          =   2775
      Left            =   0
      TabIndex        =   11
      Top             =   3840
      Width           =   9495
      Begin SSCheck chkChatter 
         Caption         =   "Cha&tter"
         Height          =   255
         Left            =   3960
         TabIndex        =   53
         Top             =   2400
         Value           =   -1
         Width           =   1095
      End
      Begin SSCommand cmdClose 
         Height          =   450
         Left            =   5400
         Picture         =   VCR.FRX:0302
         TabIndex        =   52
         Top             =   1920
         Width           =   975
      End
      Begin SSCheck chkHitsounds 
         Caption         =   "&Hit Sounds"
         Height          =   255
         Left            =   5160
         TabIndex        =   7
         Top             =   2400
         Value           =   -1
         Width           =   1335
      End
      Begin SSCheck chkSilly 
         Caption         =   "Sill&y"
         Height          =   255
         Left            =   6600
         TabIndex        =   8
         Top             =   2400
         Width           =   855
      End
      Begin CommandButton cmdSIM 
         Caption         =   "S&IM"
         Height          =   375
         Left            =   6480
         TabIndex        =   3
         Top             =   1920
         Width           =   855
      End
      Begin CommandButton cmdShowBattle 
         Height          =   255
         Left            =   2280
         TabIndex        =   51
         Top             =   1920
         Visible         =   0
         Width           =   375
      End
      Begin SSCheck chkCharge 
         Caption         =   "&Charge"
         Height          =   255
         Left            =   7440
         TabIndex        =   9
         Top             =   2400
         Width           =   1095
      End
      Begin SSCheck chkSound 
         Caption         =   "S&ound"
         Height          =   255
         Left            =   8520
         TabIndex        =   10
         Top             =   2400
         Value           =   -1
         Width           =   855
      End
      Begin SSOption optVSlow 
         Caption         =   "&Very Slow"
         Height          =   255
         Left            =   2280
         TabIndex        =   6
         TabStop         =   0
         Top             =   2295
         Width           =   1575
      End
      Begin SSOption optSlow 
         Caption         =   "&Slow"
         Height          =   255
         Left            =   1200
         TabIndex        =   5
         TabStop         =   0
         Top             =   2280
         Width           =   1095
      End
      Begin SSOption optFast 
         Caption         =   "&Fast"
         Height          =   255
         Left            =   120
         TabIndex        =   4
         Top             =   2290
         Value           =   -1
         Width           =   1095
      End
      Begin SSCommand cmdPause 
         Caption         =   "P&ause"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   375
         Left            =   3600
         Picture         =   VCR.FRX:050C
         TabIndex        =   1
         Top             =   1920
         Width           =   735
      End
      Begin SSCommand cmdStop 
         Caption         =   "S&top"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   375
         Left            =   4440
         Picture         =   VCR.FRX:0510
         TabIndex        =   2
         Top             =   1920
         Width           =   855
      End
      Begin SSCommand cmdPlay 
         Caption         =   "&Play"
         Height          =   375
         Left            =   2640
         Picture         =   VCR.FRX:0514
         TabIndex        =   0
         Top             =   1920
         Width           =   855
      End
      Begin Label lblID2 
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   255
         Left            =   8760
         TabIndex        =   49
         Top             =   120
         Width           =   735
      End
      Begin Label lblID1 
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   255
         Left            =   3960
         TabIndex        =   48
         Top             =   120
         Width           =   735
      End
      Begin Label lblBeamType2 
         BackStyle       =   0
         Height          =   255
         Left            =   6000
         TabIndex        =   41
         Top             =   1440
         Width           =   1575
      End
      Begin Label lblTorpType2 
         BackStyle       =   0
         Height          =   255
         Left            =   6240
         TabIndex        =   40
         Top             =   1680
         Width           =   1455
      End
      Begin Label lblBeamType1 
         BackStyle       =   0
         Height          =   255
         Left            =   3120
         TabIndex        =   39
         Top             =   1440
         Width           =   1695
      End
      Begin Label lblTorpType1 
         BackStyle       =   0
         Height          =   255
         Left            =   3240
         TabIndex        =   38
         Top             =   1680
         Width           =   1455
      End
      Begin Label lblBeam2 
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   255
         Left            =   5640
         TabIndex        =   37
         Top             =   1440
         Width           =   375
      End
      Begin Label Label8 
         BackStyle       =   0
         Caption         =   "Beams:"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   255
         Left            =   4920
         TabIndex        =   36
         Top             =   1440
         Width           =   855
      End
      Begin Label lblBeam1 
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   255
         Left            =   2760
         TabIndex        =   35
         Top             =   1440
         Width           =   375
      End
      Begin Label Label3 
         BackStyle       =   0
         Caption         =   "Beams:"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   255
         Left            =   2040
         TabIndex        =   34
         Top             =   1440
         Width           =   735
      End
      Begin Label lblRace2 
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   255
         Left            =   5160
         TabIndex        =   33
         Top             =   360
         Width           =   3975
      End
      Begin Label lblRace1 
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   255
         Left            =   360
         TabIndex        =   32
         Top             =   360
         Width           =   4095
      End
      Begin Label lblFish1 
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   255
         Left            =   2040
         TabIndex        =   14
         Top             =   1680
         Width           =   735
      End
      Begin Label Label7 
         BackStyle       =   0
         Caption         =   "Crew:"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   255
         Left            =   2040
         TabIndex        =   15
         Top             =   1200
         Width           =   855
      End
      Begin Label Label6 
         BackStyle       =   0
         Caption         =   "Shields:"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   255
         Left            =   2040
         TabIndex        =   31
         Top             =   960
         Width           =   735
      End
      Begin Label Label5 
         BackStyle       =   0
         Caption         =   "Damage:"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   255
         Left            =   2040
         TabIndex        =   30
         Top             =   720
         Width           =   735
      End
      Begin Label lblFish2 
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   255
         Left            =   4920
         TabIndex        =   29
         Top             =   1680
         Width           =   855
      End
      Begin Label lblCrew 
         BackStyle       =   0
         Caption         =   "Crew:"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   255
         Left            =   4920
         TabIndex        =   28
         Top             =   1200
         Width           =   735
      End
      Begin Label Label2 
         BackStyle       =   0
         Caption         =   "Shields:"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   255
         Left            =   4920
         TabIndex        =   27
         Top             =   960
         Width           =   735
      End
      Begin Label Label1 
         BackStyle       =   0
         Caption         =   "Damage:"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   255
         Left            =   4920
         TabIndex        =   26
         Top             =   720
         Width           =   855
      End
      Begin Label lblTorp2 
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   255
         Left            =   5880
         TabIndex        =   24
         Top             =   1680
         Width           =   375
      End
      Begin Label lblTorp1 
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   255
         Left            =   2880
         TabIndex        =   23
         Top             =   1680
         Width           =   375
      End
      Begin Label lblCrew2 
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   255
         Left            =   5760
         TabIndex        =   22
         Top             =   1200
         Width           =   1095
      End
      Begin Label lblS2 
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   255
         Left            =   5760
         TabIndex        =   21
         Top             =   960
         Width           =   1095
      End
      Begin Label lblDam2 
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   255
         Left            =   5760
         TabIndex        =   20
         Top             =   720
         Width           =   1095
      End
      Begin Label lblCrew1 
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   255
         Left            =   3000
         TabIndex        =   19
         Top             =   1200
         Width           =   855
      End
      Begin Label lblS1 
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   255
         Left            =   3000
         TabIndex        =   18
         Top             =   960
         Width           =   1095
      End
      Begin Label lblDam1 
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   255
         Left            =   3000
         TabIndex        =   17
         Top             =   720
         Width           =   1095
      End
      Begin Line Line1 
         X1              =   4800
         X2              =   4800
         Y1              =   360
         Y2              =   1920
      End
      Begin Label lblName2 
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   255
         Left            =   5040
         TabIndex        =   13
         Top             =   120
         Width           =   3615
      End
      Begin Label lblName1 
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00000000&
         Height          =   255
         Left            =   240
         TabIndex        =   12
         Top             =   120
         Width           =   3495
      End
      Begin Image imgShip2 
         Height          =   1575
         Left            =   7680
         Stretch         =   -1
         Top             =   600
         Width           =   1695
      End
      Begin Image imgShip1 
         Height          =   1575
         Left            =   240
         Stretch         =   -1
         Top             =   600
         Width           =   1695
      End
   End
   Begin Image imgLittleBoom1 
      Height          =   480
      Left            =   1800
      Picture         =   VCR.FRX:0518
      Top             =   3120
      Visible         =   0
      Width           =   480
   End
   Begin Label lblMessage 
      Alignment       =   2
      BackStyle       =   0
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   13.5
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H000000FF&
      Height          =   375
      Left            =   1320
      TabIndex        =   50
      Top             =   120
      Width           =   7215
   End
   Begin Image imgLittleBoom2 
      Height          =   480
      Left            =   120
      Picture         =   VCR.FRX:081A
      Top             =   2520
      Visible         =   0
      Width           =   480
   End
   Begin Image imgShield2 
      Height          =   975
      Left            =   1680
      Top             =   2400
      Visible         =   0
      Width           =   975
   End
   Begin Image imgShield1 
      Height          =   975
      Left            =   6720
      Top             =   2880
      Visible         =   0
      Width           =   1095
   End
   Begin Image imgIcon2 
      Height          =   735
      Left            =   120
      Stretch         =   -1
      Top             =   960
      Visible         =   0
      Width           =   735
   End
   Begin Image imgIcon1 
      Height          =   735
      Left            =   8280
      Stretch         =   -1
      Top             =   360
      Visible         =   0
      Width           =   735
   End
End
' --------------------------------------------------------------------------
' VCR.FRM - Visual Combat Recorder (VCR) battle playback window
' --------------------------------------------------------------------------
DefInt A-Z
Dim mVarL1C As Long
Dim mVarI020 As Integer
Dim mVarI022 As Integer
Dim mVarI024 As Integer
Dim mVarI026 As Integer
Dim mVarI28 As Integer
Dim mVarI02A(10) As Integer
Dim mVarI040(10) As Integer
Dim mVarI56(10) As Integer
Dim mVarI6C(10) As Integer
Dim mVarI082(20) As Integer
Dim mVarI098(20) As Integer
Dim mVarI0AE(20) As Integer
Dim mVarI0C4(20) As Integer
Dim mVarI0DA As Integer
Dim mVarI0DC As Integer
Dim mVarI0DE As Integer
Dim mVarI0E0 As Integer
Dim mVarI0E2 As Integer
Dim mVarL0E4(119) As Long
Dim mVarIFA As Integer
Dim mVarI0FC As Integer
Dim mVarI0FE As Integer
Dim mVarI100 As Integer
Dim mVarI102 As Integer
Dim mVarI0104 As Integer
Dim mVarI0106 As Integer
Dim mVarI0108 As Integer
Dim mVarI010A As Integer
Dim mVarI010C As Integer
Dim mVarI010E As Integer
Dim mVarI0110 As Integer
Dim mVarI0112 As Integer
Dim mVarI0114 As Integer
Dim mVarI0116 As Integer
Dim mVarI0118 As Integer
Dim mVarI011A As Integer
Dim mVarI011C As Integer
Dim mVarI011E As Integer
Dim mVarI0120 As Integer
' Sub AnimateBattle - Animate Battle
Sub AnimateBattle ()
   iValu1 = 0
   If mVarI011A = 1 Then iValu1 = 1
   If mVarI011A = 2 And (mVarI011C = 1 Or mVarI011C = 3) Then iValu1 = 1
   If mVarI011A = 3 And mVarI011C = 5 Then iValu1 = 1
   If gu14FE.BeamNo1 > 0 Then
      For iValu2 = 1 To gu14FE.BeamNo1
         mVarI02A(iValu2) = mVarI02A(iValu2) + Rand(0, 1)
         If mVarI02A(iValu2) > 100 Then mVarI02A(iValu2) = 100
         If mVarI0108 = True And iValu1 = 1 Then
            frmVCR.Line (100, 219 + iValu2 * 3)-(201, 220 + iValu2 * 3), QBColor(12), BF
            frmVCR.Line (100, 219 + iValu2 * 3)-(100 + mVarI02A(iValu2), 220 + iValu2 * 3), QBColor(10), BF
         End If
      Next iValu2
   End If
End Sub

' Sub BeamFireStep1 - Beam Fire Step1
Sub BeamFireStep1 ()
   iValu1 = 0
   If mVarI011A = 1 Then iValu1 = 1
   If mVarI011A = 2 And (mVarI011C = 1 Or mVarI011C = 3) Then iValu1 = 1
   If mVarI011A = 3 And mVarI011C = 5 Then iValu1 = 1
   If gu14FE.BeamNo2 > 0 Then
      For iValu2 = 1 To gu14FE.BeamNo2
         mVarI040(iValu2) = mVarI040(iValu2) + Rand(0, 1)
         If mVarI040(iValu2) > 100 Then mVarI040(iValu2) = 100
         If mVarI0108 = True And iValu1 = 1 Then
            frmVCR.Line (420, 219 + iValu2 * 3)-(521, 220 + iValu2 * 3), QBColor(12), BF
            frmVCR.Line (420, 219 + iValu2 * 3)-(420 + mVarI040(iValu2), 220 + iValu2 * 3), QBColor(10), BF
         End If
      Next iValu2
   End If
End Sub

Sub chkCharge_Click (Value As Integer)
   mVarI0108 = chkCharge.Value
End Sub

Sub chkChatter_Click (Value As Integer)
   mVarI011E = Value
End Sub

Sub chkHitsounds_Click (Value As Integer)
   mVarI010A = Value
End Sub

Sub chkSound_Click (Value As Integer)
   giG14E4 = Value
End Sub

Sub cmdClose_Click ()
   timVCR.Enabled = False
   If Stat(20) <> 0 Then Unload frmSIM
   Stat(20) = 0
   Stat(18) = 0
   If Stat(7) = 1 Then gi1D92 = 1
   Unload frmVCR
End Sub

Sub cmdPause_Click ()
   If mVarI0E2 = 1 Then
      timVCR.Interval = 0
      timVCR.Enabled = False
   End If
   imgShip1.Visible = True
   lblRace1.Visible = True
   lblName1.Visible = True
   lblDam1.Visible = True
   lblS1.Visible = True
   lblCrew1.Visible = True
   lblBeamType1.Visible = True
   lblBeam1.Visible = True
   lblTorpType1.Visible = True
   lblTorp1.Visible = True
   lblFish1.Visible = True
   imgShip2.Visible = True
   lblRace2.Visible = True
   lblName2.Visible = True
   lblDam2.Visible = True
   lblS2.Visible = True
   lblCrew2.Visible = True
   lblBeamType2.Visible = True
   lblBeam2.Visible = True
   lblTorpType2.Visible = True
   lblTorp2.Visible = True
   lblFish2.Visible = True
   imgIcon1.Visible = False
   imgIcon2.Visible = False
   imgShield1.Visible = False
   imgShield2.Visible = False
   picRed1.Visible = False
   picRed2.Visible = False
   lstVCR.Visible = True
   timVCR.Enabled = False
   SfxP 0
End Sub

Sub cmdPlay_Click ()
   mVarI0E0 = 0
   If mVarI0E2 = 1 Then
      timVCR.Interval = 1
      timVCR.Enabled = True
      lstVCR.Visible = False
      If mVarI0114 = 0 Then imgIcon1.Visible = True
      If mVarI0116 = 0 Then imgIcon2.Visible = True
      SfxP 0
      SfxP mVarI0118
   End If
   If optFast.Value = True Then mVarI011A = 3
   If optSlow.Value = True Then mVarI011A = 2
   If optVSlow.Value = True Then mVarI011A = 1
   mVarI011E = chkChatter.Value
End Sub

Sub cmdShowBattle_Click ()
   mVarI0E0 = 0
   mVarI0DE = 0
   ShowShipSt
   timVCR.Enabled = True
   cmdPlay = True
End Sub

Sub cmdSIM_Click ()
   frmSIM.Show
   Stat(20) = 1
End Sub

Sub cmdStop_Click ()
   imgShip1.Visible = True
   lblRace1.Visible = True
   lblName1.Visible = True
   lblDam1.Visible = True
   lblS1.Visible = True
   lblCrew1.Visible = True
   lblBeamType1.Visible = True
   lblBeam1.Visible = True
   lblTorpType1.Visible = True
   lblTorp1.Visible = True
   lblFish1.Visible = True
   imgShip2.Visible = True
   lblRace2.Visible = True
   lblName2.Visible = True
   lblDam2.Visible = True
   lblS2.Visible = True
   lblCrew2.Visible = True
   lblBeamType2.Visible = True
   lblBeam2.Visible = True
   lblTorpType2.Visible = True
   lblTorp2.Visible = True
   lblFish2.Visible = True
   imgIcon1.Visible = False
   imgIcon2.Visible = False
   imgShield1.Visible = False
   imgShield2.Visible = False
   picRed1.Visible = False
   picRed2.Visible = False
   lstVCR.Visible = True
   timVCR.Enabled = False
   SfxP 0
End Sub

' Sub DrawExplode - Draw Explode
Sub DrawExplode (pArgI02 As Integer, pArgI03 As Integer)
   iValu1 = gu14FE.Shield1
   iValu1 = iValu1 - pArgI02 * (80 / (gu14FE.Mass1 + 1)) - 1
   If iValu1 < 0 Then
      gu14FE.Shield1 = 0
      iValu1 = Abs(iValu1)
      gu14FE.Damage1 = gu14FE.Damage1 + iValu1 * (80 / (gu14FE.Mass1 + 1)) + 1
      mVarI0104 = 1
      picRed1.Move mVarI024 - 20, 100
      imgIcon1.Visible = False
      picRed1.Visible = True
      iValu1 = 0
      If mVarI010A = True And pArgI02 > 3 And Rnd < .2 Then
         If Rnd < .15 Then
            Tone 21
         Else
            Tone 33
         End If
      End If
   End If
   If gu14FE.Shield1 = 0 Then
      gu14FE.Crew1 = gu14FE.Crew1 - pArgI03 * (80 / (gu14FE.Mass1 + 1))
      If gu14FE.Crew1 < 0 Then gu14FE.Crew1 = 0
      iValu4 = gu14FE.Race1
      If Rnd > .95 And pArgI03 > 0 And mVarI010A = True Then
         If Rnd > .6 Then
            Tone 29
         Else
            If Rnd > .5 Then
               Tone 30
            Else
               Tone 31
            End If
         End If
      End If
   End If
   gu14FE.Shield1 = iValu1
End Sub

' Sub DrawFighter - Draw Fighter
Sub DrawFighter (pArgI02 As Integer, pArgI04 As Integer)
   iValu1 = gu14FE.Shield2
   iValu1 = iValu1 - pArgI02 * (80 / (gu14FE.Mass2 + 1)) - 1
   If iValu1 < 0 Then
      gu14FE.Shield2 = 0
      iValu1 = Abs(iValu1)
      gu14FE.Damage2 = gu14FE.Damage2 + iValu1 * (80 / (gu14FE.Mass2 + 1)) + 1
      If gu14FE.Alt = 0 Then
         mVarI0106 = 1
         picRed2.Move mVarI026 - 20, 100
         imgIcon2.Visible = False
         picRed2.Visible = True
      Else
         If gu14FE.BeamTy2 > 0 And pArgI02 > 1 Then
            iValu3 = 10 - gu14FE.Damage2 \ 10
            If gu14FE.BeamTy2 > iValu3 Then gu14FE.BeamTy2 = iValu3
         End If
      End If
      iValu1 = 0
      If mVarI010A = True And pArgI02 > 3 And Rnd < .1 Then
         If Rnd < .15 Then
            Tone 21
         Else
            Tone 33
         End If
      End If
   End If
   If gu14FE.Shield2 = 0 Then
      If gu14FE.Alt = 0 Then gu14FE.Crew2 = gu14FE.Crew2 - pArgI04 * (80 / (gu14FE.Mass2 + 1))
      If gu14FE.Crew2 < 0 Then gu14FE.Crew2 = 0
      iValu5 = gu14FE.Race2
      If Rnd > .95 And pArgI04 > 0 And mVarI010A = True Then
         If Rnd > .6 Then
            Tone 29
         Else
            If Rnd > .5 Then
               Tone 30
            Else
               Tone 31
            End If
         End If
      End If
   End If
   gu14FE.Shield2 = iValu1
End Sub

' Sub EndBattle - End Battle
Sub EndBattle ()







  timVCR.Enabled = False
  picRed1.Visible = False
  picRed2.Visible = False
  imgIcon1.Visible = True
  imgIcon2.Visible = True
  imgShield1.Visible = False
  imgShield2.Visible = False
  lblMessage = "The Battle is Over"
  SfxP 0
  If (gu14FE.Crew1 < 1 And gu14FE.Damage1 < mVarI0DA) Or (gu14FE.Crew2 < 1 And gu14FE.Damage2 < mVarI0DC) Then
      frmVCR.Line (mVarI024 - 20, 110)-(mVarI026 - 20, 110), QBColor(15)
      frmVCR.Refresh
      Tone 6
      frmVCR.Line (mVarI024 - 20, 110)-(mVarI026 - 20, 110), QBColor(0)
   End If
   For iValu1 = 1 To 20
      If gu14FE.Bays1 > 0 And mVarI098(iValu1) > 0 Then gu14FE.Tube1 = gu14FE.Tube1 + 1
      If gu14FE.Bays2 > 0 And mVarI0C4(iValu1) > 0 Then gu14FE.Tube2 = gu14FE.Tube2 + 1
   Next iValu1
   StepTick
   If gu14FE.Damage2 >= mVarI0DC Then
      GoSub L_18a2
      If gu14FE.Alt = 0 Then
         iValu2 = Int(Rnd * 7)
         sText1$ = gsGa11F2 + "bmp\expl" + Trim(Str(iValu2)) + ".bmp"
         If iValu2 = 0 Then sText1$ = gsGa11F2 + "bmp\vpl51.bmp"
         imgIcon2 = LoadPicture("")
         imgIcon2.Top = 85
         imgIcon2 = LoadPicture(sText1$)
         imgShip2 = imgIcon2
         DoEvents
         Tone 9
         imgIcon2.Visible = False
         Tone 45
         iValu3 = gu14FE.Race1
         iValu3 = iValu3 + 54
         Tone iValu3
      Else
         imgLittleBoom2.Move mVarI026 - 50, 107
         imgLittleBoom2.Visible = True
         frmVCR.Refresh
         DoEvents
         Tone 9
         Tone 45
         iValu3 = gu14FE.Race1
         iValu3 = iValu3 + 54
         Tone iValu3
         imgLittleBoom2.Visible = False
      End If
   End If
   If gu14FE.Damage1 >= mVarI0DA Then
      GoSub L_169e
      iValu2 = Int(Rnd * 7)
      sText1$ = gsGa11F2 + "bmp\expl" + Trim(Str(iValu2)) + ".bmp"
      If iValu2 = 0 Then sText1$ = gsGa11F2 + "bmp\vpl51.bmp"
      imgIcon1 = LoadPicture("")
      imgIcon1.Top = 85
      imgIcon1 = LoadPicture(sText1$)
      imgShip1 = imgIcon1
      DoEvents
      Tone 9
      imgIcon1.Visible = False
      Tone 45
      iValu3 = gu14FE.Race2
      iValu3 = iValu3 + 54
      Tone iValu3
   End If
   If gu14FE.Crew1 < 1 And gu14FE.Damage1 < 100 Then
      If gu14FE.Race1 = gi10EA Then
         lblMessage = "We have been captured!!!"
      Else
         lblMessage = "We have captured the enemy!!!"
      End If
   End If
   If gu14FE.Crew2 < 1 And gu14FE.Damage2 < 100 Then
      If gu14FE.Race2 = gi10EA Then
         lblMessage = "We have been captured!!!"
      Else
         lblMessage = "We have captured the enemy!!!"
      End If
   End If
   frmVCR.Cls
   For iValu1 = 1 To 100
      frmVCR.PSet (Rnd * 640, Rnd * 210), QBColor(15)
   Next iValu1
   mVarI0E2 = 0
   imgLittleBoom2.Move 1, 200
   imgLittleBoom1.Move 1, 200
   picRed1.Move 1, 200
   picRed2.Move 1, 200
   SfxP 0
   Exit Sub

L_169e:
   For iValu4 = 1 To 20
      If mVarI098(iValu4) > 0 Then
         iValu5 = 20 + iValu4 * 8
         frmVCR.Line (mVarI026, 135)-(mVarI082(iValu4), iValu5), QBColor(10)
         frmVCR.Line (mVarI026, 115)-(mVarI082(iValu4), iValu5), QBColor(10)
         iValu6 = mVarI082(iValu4)
         iValu7 = 20 + iValu4 * 8
         frmVCR.Line (iValu6 - 23, iValu7)-(iValu6 + 17, iValu7 + 6), QBColor(0), BF
         imgLittleBoom1.Move mVarI082(iValu4) - 23, iValu5 - 15
         imgLittleBoom1.Visible = True
         frmVCR.Refresh
         mVarI0110 = 1
         Sig 53
         frmVCR.Line (mVarI026, 135)-(mVarI082(iValu4), iValu5), QBColor(0)
         frmVCR.Line (mVarI026, 115)-(mVarI082(iValu4), iValu5), QBColor(0)
         mVarI098(iValu4) = 0
      End If
   Next iValu4
   imgLittleBoom1.Visible = False
Return

L_18a2:
   For iValu4 = 1 To 20
      If mVarI0C4(iValu4) > 0 Then
         iValu5 = 20 + iValu4 * 8
         frmVCR.Line (mVarI024, 135)-(mVarI0AE(iValu4), iValu5), QBColor(10)
         frmVCR.Line (mVarI024, 115)-(mVarI0AE(iValu4), iValu5), QBColor(10)
         iValu6 = mVarI0AE(iValu4)
         iValu7 = 20 + iValu4 * 8
         frmVCR.Line (iValu6 - 23, iValu7)-(iValu6 + 17, iValu7 + 6), QBColor(0), BF
         imgLittleBoom2.Move mVarI0AE(iValu4) - 30, iValu5 - 15
         imgLittleBoom2.Visible = True
         frmVCR.Refresh
         mVarI0112 = 1
         Sig 53
         frmVCR.Line (mVarI024, 135)-(mVarI0AE(iValu4), iValu5), QBColor(0)
         frmVCR.Line (mVarI024, 115)-(mVarI0AE(iValu4), iValu5), QBColor(0)
         mVarI0C4(iValu4) = 0
      End If
   Next iValu4
   imgLittleBoom2.Visible = False
Return
End Sub

' Sub EraseSprite - Erase Sprite
Sub EraseSprite (pArgI02 As Integer)
   If mVarI010C = 0 Then
      If chkSilly.Value <> 0 Then
         iValu1 = gu14FE.Race1 + 66
         Tone iValu1
      Else
         iValu1 = gu14FE.Race1 + 33
         If iValu1 = 45 Then iValu1 = 54
         Tone iValu1
      End If
      mVarI010C = 1
   End If
   If gu14FE.BeamTy1 > 0 Then mVarI0120 = gu14FE.BeamTy1
   If mVarI0120 > 10 Then mVarI0120 = 0
   If mVarI0120 < 1 Then Exit Sub
   frmVCR.Line (mVarI024 + 15, 135)-(mVarI026 + 10, 125), QBColor(12)
   frmVCR.Line (mVarI024 + 15, 115)-(mVarI026 + 10, 125), QBColor(12)
   frmVCR.Refresh
   If gu14FE.Shield2 > 0 Then
      SetBars
   End If
   frmVCR.Line (mVarI024 + 15, 135)-(mVarI026 + 10, 125), QBColor(0)
   frmVCR.Line (mVarI024 + 15, 115)-(mVarI026 + 10, 125), QBColor(0)
   frmVCR.Refresh
   Select Case mVarI0120
      Case 1, 2, 3
         Sig 17
      Case 4, 5, 6, 7
         Sig 18
      Case 8, 9, 10
         Sig 19
   End Select
   iValu3 = gu11BE(mVarI0120).Destr * (mVarI02A(pArgI02) / 100)
   iValu4 = gu11BE(mVarI0120).Kill * (mVarI02A(pArgI02) / 100)
   If gu14FE.Race1 = 5 Then iValu4 = iValu4 * 3
   DrawFighter iValu3, iValu4
   mVarI02A(pArgI02) = 0
   For iValu1 = 1 To gu14FE.BeamNo1
      frmVCR.Line (100, 219 + iValu1 * 3)-(201, 220 + iValu1 * 3), QBColor(12), BF
      frmVCR.Line (100, 219 + iValu1 * 3)-(100 + mVarI02A(iValu1), 220 + iValu1 * 3), QBColor(10), BF
   Next iValu1
End Sub

' Sub FireTorpedo - Fire Torpedo
Sub FireTorpedo (pArgI02 As Integer)
   If mVarI010E = 0 Then
      If chkSilly.Value <> 0 Then
         iValu1 = gu14FE.Race2 + 66
         Sig iValu1
      Else
         iValu1 = gu14FE.Race2 + 33
         If iValu1 = 45 Then iValu1 = 54
         Sig iValu1
      End If
      mVarI010E = 1
   End If
   If gu14FE.BeamTy2 > 0 Then mVarI0120 = gu14FE.BeamTy2
   If mVarI0120 > 10 Then mVarI0120 = 0
   If mVarI0120 < 1 Then Exit Sub
   frmVCR.Line (mVarI026 + 5, 135)-(mVarI024 + 17, 125), QBColor(12)
   frmVCR.Line (mVarI026 + 5, 115)-(mVarI024 + 17, 125), QBColor(12)
   frmVCR.Refresh
   If gu14FE.Shield1 > 0 Then
      RunStep
   End If
   frmVCR.Line (mVarI026 + 5, 135)-(mVarI024 + 17, 125), QBColor(0)
   frmVCR.Line (mVarI026 + 5, 115)-(mVarI024 + 17, 125), QBColor(0)
   frmVCR.Refresh
   Select Case mVarI0120
      Case 1, 2, 3
         Sig 17
      Case 4, 5, 6, 7
         Sig 18
      Case 8, 9, 10
         Sig 19
   End Select
   iValu3 = gu11BE(mVarI0120).Destr * (mVarI040(pArgI02) / 100)
   iValu4 = gu11BE(mVarI0120).Kill * (mVarI040(pArgI02) / 100)
   If gu14FE.Race2 = 5 Then iValu4 = iValu4 * 3
   DrawExplode iValu3, iValu4
   mVarI040(pArgI02) = 0
   For iValu1 = 1 To gu14FE.BeamNo2
      frmVCR.Line (420, 219 + iValu1 * 3)-(521, 220 + iValu1 * 3), QBColor(12), BF
      frmVCR.Line (420, 219 + iValu1 * 3)-(420 + mVarI040(iValu1), 220 + iValu1 * 3), QBColor(10), BF
   Next iValu1
End Sub

Sub Form_Activate ()
   FormActive = 1
End Sub

Sub Form_KeyDown (KeyCode As Integer, Shift As Integer)


   If KeyCode = &H24 Then
     If frmRace.Visible = True Then frmRace.SetFocus
     If frmbutbar.Visible = True Then frmbutbar.SetFocus
   End If
   If KeyCode = &H1B Then
      cmdClose = True
   End If
End Sub

Sub Form_KeyPress (KeyAscii As Integer)
   sText1$ = LCase(Chr$(KeyAscii))
   Select Case sText1$
      Case "p"
         cmdPlay = True
      Case "a"
         cmdPause = True
      Case "t"
         cmdStop = True
      Case "g"
         cmdClose = True
      Case "i"
         cmdSIM = True
      Case "f"
         optFast = True
      Case "s"
         optSlow = True
      Case "v"
         iValu2 = True
      Case "h"
         chkHitsounds.Value = Not (chkHitsounds.Value)
      Case "y"
         chkSilly.Value = Not (chkSilly.Value)
      Case "c"
         chkCharge.Value = Not (chkCharge.Value)
      Case "o"
         chkSound.Value = Not (chkSound.Value)
      Case "t"
         chkChatter.Value = Not (chkChatter.Value)
   End Select
End Sub

Sub Form_Load ()

   frmVCR.Move 0, 0
   lstVCR.Clear
   chkSound.Value = giG14E4
   If giG14E4 Then
     chkChatter.Value = True
     mVarI011E = 1
   End If
   mVarI0108 = chkCharge.Value
   mVarI010A = chkHitsounds.Value
    Dim lValu3 As Long
    Dim lValu1 As Long
   lValu1 = 100
   sText1$ = "VCR" + LTrim$(Str$(gi10EA)) + ".DAT"
   iValu1 = FreeFile
   Open gs11F6 + sText1$ For Binary As #iValu1
      Get #iValu1, 1, iValu2
      If iValu2 > 0 Then
         For lValu2& = 1 To iValu2
            lValu3 = (lValu2& - 1) * lValu1 + 3
            Get #iValu1, lValu3, gu14FE
            sText2$ = gu14FE.Nm1 + " versus "
            If iValu3 = 1 Then sText2$ = sText2$ + "The Planet "
            sText2$ = sText2$ + gu14FE.Nm2
            lstVCR.AddItem sText2$
         Next lValu2&
      End If
   Close #iValu1
   mVarL0E4(1) = 411
   mVarL0E4(2) = 357
   mVarL0E4(3) = 534
   mVarL0E4(4) = 387
   mVarL0E4(5) = 227
   mVarL0E4(6) = 197
   mVarL0E4(7) = 406
   mVarL0E4(8) = 449
   mVarL0E4(9) = 728
   mVarL0E4(10) = 39
   mVarL0E4(11) = 467
   mVarL0E4(12) = 133
   mVarL0E4(13) = 708
   mVarL0E4(14) = 893
   mVarL0E4(15) = 7
   mVarL0E4(16) = 693
   mVarL0E4(17) = 760
   mVarL0E4(18) = 826
   mVarL0E4(19) = 43
   mVarL0E4(20) = 154
   mVarL0E4(21) = 495
   mVarL0E4(22) = 632
   mVarL0E4(23) = 776
   mVarL0E4(24) = 866
   mVarL0E4(25) = 523
   mVarL0E4(26) = 468
   mVarL0E4(27) = 660
   mVarL0E4(28) = 327
   mVarL0E4(29) = 40
   mVarL0E4(30) = 367
   mVarL0E4(31) = 625
   mVarL0E4(32) = 607
   mVarL0E4(33) = 879
   mVarL0E4(34) = 280
   mVarL0E4(35) = 616
   mVarL0E4(36) = 580
   mVarL0E4(37) = 252
   mVarL0E4(38) = 604
   mVarL0E4(39) = 288
   mVarL0E4(40) = 665
   mVarL0E4(41) = 152
   mVarL0E4(42) = 12
   mVarL0E4(43) = 984
   mVarL0E4(44) = 782
   mVarL0E4(45) = 809
   mVarL0E4(46) = 57
   mVarL0E4(47) = 361
   mVarL0E4(48) = 459
   mVarL0E4(49) = 882
   mVarL0E4(50) = 138
   mVarL0E4(51) = 985
   mVarL0E4(52) = 764
   mVarL0E4(53) = 817
   mVarL0E4(54) = 752
   mVarL0E4(55) = 239
   mVarL0E4(56) = 958
   mVarL0E4(57) = 789
   mVarL0E4(58) = 682
   mVarL0E4(59) = 43
   mVarL0E4(60) = 712
   mVarL0E4(61) = 539
   mVarL0E4(62) = 243
   mVarL0E4(63) = 427
   mVarL0E4(64) = 867
   mVarL0E4(65) = 751
   mVarL0E4(66) = 166
   mVarL0E4(67) = 122
   mVarL0E4(68) = 572
   mVarL0E4(69) = 779
   mVarL0E4(70) = 955
   mVarL0E4(71) = 562
   mVarL0E4(72) = 870
   mVarL0E4(73) = 513
   mVarL0E4(74) = 622
   mVarL0E4(75) = 638
   mVarL0E4(76) = 357
   mVarL0E4(77) = 128
   mVarL0E4(78) = 43
   mVarL0E4(79) = 730
   mVarL0E4(80) = 223
   mVarL0E4(81) = 575
   mVarL0E4(82) = 280
   mVarL0E4(83) = 471
   mVarL0E4(84) = 262
   mVarL0E4(85) = 426
   mVarL0E4(86) = 765
   mVarL0E4(87) = 989
   mVarL0E4(88) = 945
   mVarL0E4(89) = 878
   mVarL0E4(90) = 562
   mVarL0E4(91) = 439
   mVarL0E4(92) = 582
   mVarL0E4(93) = 707
   mVarL0E4(94) = 730
   mVarL0E4(95) = 269
   mVarL0E4(96) = 269
   mVarL0E4(97) = 350
   mVarL0E4(98) = 837
   mVarL0E4(99) = 900
   mVarL0E4(90) = 840
   mVarL0E4(91) = 550
   mVarL0E4(92) = 9
   mVarL0E4(93) = 139
   mVarL0E4(94) = 566
   mVarL0E4(95) = 323
   mVarL0E4(96) = 608
   mVarL0E4(97) = 760
   mVarL0E4(98) = 208
   mVarL0E4(99) = 306
   mVarL0E4(100) = 604
   mVarL0E4(101) = 100
   mVarL0E4(102) = 121
   mVarL0E4(103) = 303
   mVarL0E4(104) = 699
   mVarL0E4(105) = 448
   mVarL0E4(106) = 918
   mVarL0E4(107) = 609
   mVarL0E4(108) = 103
   mVarL0E4(109) = 803
   mVarL0E4(110) = 706
   mVarL0E4(111) = 132
   mVarL0E4(112) = 612
   mVarL0E4(113) = 439
   mVarL0E4(114) = 696
   mVarL0E4(115) = 33
   mVarL0E4(116) = 395
   mVarL0E4(117) = 312
   mVarL0E4(118) = 167
   mVarL0E4(119) = 741
End Sub

Sub Form_Unload (Cancel As Integer)
   SfxP 0
   Set frmVCR = Nothing
End Sub

' Sub InitArena - Init Arena
Sub InitArena ()
   While iValu1 < 20 And iValu2 = 0
      iValu1 = iValu1 + 1
      If iValu1 = 9 Then iValu1 = 10
      If mVarI098(iValu1) = 0 Then
         gu14FE.Tube1 = gu14FE.Tube1 - 1
         mVarI098(iValu1) = 1
         mVarI082(iValu1) = mVarI020
         iValu2 = 1
         iValu3 = 20 + iValu1 * 8
         iValu4 = 90
         If iValu1 = 20 Then
            If gu14FE.Race1 = gi10EA Then
               Sig 32
            Else
               Sig 22
            End If
         End If
      End If
   Wend
End Sub

' Sub LoadFight - Load Fight
Sub LoadFight ()
   While iValu1 < 20 And iValu2 = 0
      iValu1 = iValu1 + 1
      If iValu1 = 9 Then iValu1 = 10
      If mVarI0C4(iValu1) = 0 Then
         gu14FE.Tube2 = gu14FE.Tube2 - 1
         mVarI0C4(iValu1) = 1
         mVarI0AE(iValu1) = mVarI022
         iValu2 = 1
         iValu3 = 20 + iValu1 * 8
         iValu4 = 90
         If iValu1 = 20 Then
            If gu14FE.Race1 = gi10EA Then
               Sig 32
            Else
               Sig 22
            End If
         End If
      End If
   Wend
End Sub

Sub lstVCR_Click ()
    Dim lValu3 As Long
    Dim lValu2 As Long
    Dim lValu1 As Long
   lValu1 = lstVCR.ListIndex + 1
   lValu2 = 100
   sText1$ = "VCR" + LTrim$(Str$(gi10EA)) + ".DAT"
   iValu1 = FreeFile
   Open gs11F6 + sText1$ For Binary As #iValu1
      Get #iValu1, 1, iValu2
      If iValu2 >= lValu1 Then
         lValu3 = (lValu1 - 1) * lValu2 + 3
         Get #iValu1, lValu3, gu14FE
      End If
   Close #iValu1
   mVarI0DE = 0
   mVarI0E0 = 0
   ShowShipSt
End Sub

' Sub MoveFtrPos - Move Ftr Pos
Sub MoveFtrPos ()





































   DoEvents
   mVarI011C = mVarI011C + 1
   If mVarI011C > 6 Then mVarI011C = 1
   If gu14FE.Damage1 < mVarI0DA And gu14FE.Damage2 < mVarI0DC And ((gu14FE.Crew1 > 0 And gu14FE.Crew2 > 0) Or gu14FE.Alt = 1) Then
      If mVarI0FE = 1 Then
         imgShield2.Visible = False
         imgIcon2.Visible = True
         mVarI0FE = 0
      End If
      If mVarI0FC = 1 Then
         imgShield1.Visible = False
         imgIcon1.Visible = True
         mVarI0FC = 0
      End If
      If mVarI0104 = 1 Then
         picRed1.Visible = False
         imgIcon1.Visible = True
         mVarI0104 = 0
      End If
      If mVarI0106 = 1 Then
         picRed2.Visible = False
         imgIcon2.Visible = True
         mVarI0106 = 0
      End If
      If mVarI0112 = 1 Then
         mVarI0112 = 0
         imgLittleBoom2.Visible = False
      End If
      If mVarI0110 = 1 Then
         mVarI0110 = 0
         imgLittleBoom1.Visible = False
      End If
      If mVarI28 > 30 Then
         mVarI020 = mVarI020 + 1
         If gu14FE.Alt = 0 Then mVarI022 = mVarI022 - 1
         If mVarI28 > 60 Then
            mVarI024 = mVarI020
            mVarI026 = mVarI022
         End If
      End If
      If mVarI0DE = 60 Then
         If mVarI0114 = 1 Then
            Tone 46
            For iValu1 = 1 To 8
               imgIcon1.Visible = False
               frmVCR.Refresh
               imgIcon1.Visible = True
               frmVCR.Refresh
            Next iValu1
            imgShip1.Visible = True
            lblRace1.Visible = True
            lblName1.Visible = True
            lblDam1.Visible = True
            lblS1.Visible = True
            lblCrew1.Visible = True
            lblBeamType1.Visible = True
            lblBeam1.Visible = True
            lblTorpType1.Visible = True
            lblTorp1.Visible = True
            lblFish1.Visible = True
         End If
      End If
      If mVarI0DE = 80 Then
         If mVarI0116 = 1 Then
            Sig 46
            For iValu1 = 1 To 8
               imgIcon2.Visible = False
               frmVCR.Refresh
               imgIcon2.Visible = True
               frmVCR.Refresh
            Next iValu1
            imgShip2.Visible = True
            lblRace2.Visible = True
            lblName2.Visible = True
            lblDam2.Visible = True
            lblS2.Visible = True
            lblCrew2.Visible = True
            lblBeamType2.Visible = True
            lblBeam2.Visible = True
            lblTorpType2.Visible = True
            lblTorp2.Visible = True
            lblFish2.Visible = True
         End If
      End If
      If mVarI011E Then
         If mVarI0DE = 4 Then
            iValu2 = 0
            For iValu1 = 1 To 20
               If mVarI098(iValu1) > 0 Then iValu2 = 1
               If mVarI0C4(iValu1) > 0 Then iValu2 = 1
            Next iValu1
            If iValu2 = 1 Then Tone 47
         End If
         If mVarI0DE = 176 Then
            iValu2 = 0
            For iValu1 = 1 To 20
               If mVarI098(iValu1) > 0 Then iValu2 = 1
               If mVarI0C4(iValu1) > 0 Then iValu2 = 1
            Next iValu1
            If iValu2 = 1 Then Tone 48
         End If
         If mVarI0DE = 110 Then
            iValu2 = 0
            For iValu1 = 1 To 20
               If mVarI098(iValu1) > 0 Then iValu2 = 1
               If mVarI0C4(iValu1) > 0 Then iValu2 = 1
            Next iValu1
            If iValu2 = 1 Then Tone 49
         End If
         If mVarI0DE = 150 Then
            iValu2 = 0
            For iValu1 = 1 To 20
               If mVarI098(iValu1) > 0 Then iValu2 = 1
               If mVarI0C4(iValu1) > 0 Then iValu2 = 1
            Next iValu1
            If iValu2 = 1 Then Tone 50
         End If
         If mVarI0DE = 200 Then
            iValu2 = 0
            For iValu1 = 1 To 20
               If mVarI098(iValu1) > 0 Then iValu2 = 1
               If mVarI0C4(iValu1) > 0 Then iValu2 = 1
            Next iValu1
            If iValu2 = 1 Then Tone 51
         End If
         If mVarI0DE = 220 Then
            iValu2 = 0
            For iValu1 = 1 To 20
               If mVarI098(iValu1) > 0 Then iValu2 = 1
               If mVarI0C4(iValu1) > 0 Then iValu2 = 1
            Next iValu1
            If iValu2 = 1 Then Tone 52
         End If
      End If
      StepTick
      mVarI28 = Abs(mVarI020 - mVarI022)
      If gu14FE.BeamNo1 > 0 And mVarI28 < 200 Then
         For iValu1 = 1 To gu14FE.BeamNo1
            iValu3 = Rand(1, 20)
            If mVarI02A(iValu1) > 50 Then
               If iValu3 < 7 Then
                  EraseSprite iValu1
               End If
            End If
         Next iValu1
      End If
      If gu14FE.BeamNo1 > 0 Then
         For iValu1 = 1 To gu14FE.BeamNo1
            iValu3 = Rand(1, 20)
            If mVarI02A(iValu1) > 40 Then
               If iValu3 < 5 Then
                  PlayBeamSound iValu1
               End If
            End If
         Next iValu1
      End If
      If gu14FE.BeamNo2 > 0 Then
         For iValu1 = 1 To gu14FE.BeamNo2
            iValu3 = Rand(1, 20)
            If mVarI040(iValu1) > 40 Then
               If iValu3 < 5 Then
                  PlayTorpSound iValu1
               End If
            End If
         Next iValu1
      End If
      If gu14FE.BeamNo2 > 0 And mVarI28 < 200 Then
         For iValu1 = 1 To gu14FE.BeamNo2
            iValu3 = Rand(1, 20)
            If mVarI040(iValu1) > 50 Then
               If iValu3 < 7 Then
                  FireTorpedo iValu1
               End If
            End If
         Next iValu1
      End If
      If mVarI28 < 300 And gu14FE.TorpNo1 > 0 Then
         If gu14FE.Tube1 > 0 Then
            For iValu1 = 1 To gu14FE.TorpNo1
               If gu14FE.Tube1 > 0 Then
                  iValu3 = Rand(1, 17)
                  If mVarI56(iValu1) > 40 Or (mVarI56(iValu1) > 30 And iValu3 < gu14FE.Torp1) Then
                     gu14FE.Tube1 = gu14FE.Tube1 - 1
                     mVarI56(iValu1) = 0
                     UpdShield
                  End If
                  mVarI56(iValu1) = mVarI56(iValu1) + 1
                  iValu2 = 0
                  If mVarI56(iValu1) = 1 Then iValu2 = 12
                  If mVarI56(iValu1) = 29 Then iValu2 = 10
                  If mVarI56(iValu1) = 15 Then iValu2 = 14
                  If iValu2 > 0 Then
                     For iValu3 = 1 To 5
                        frmVCR.Circle (100 + iValu1 * 13, 210), iValu3, QBColor(iValu2)
                     Next iValu3
                  End If
               End If
            Next iValu1
         End If
      End If
      If mVarI28 < 300 And gu14FE.TorpNo2 > 0 Then
         If gu14FE.Tube2 > 0 Then
            For iValu1 = 1 To gu14FE.TorpNo2
               If gu14FE.Tube2 > 0 Then
                  iValu3 = Rand(1, 17)
                  If mVarI6C(iValu1) > 40 Or (mVarI6C(iValu1) > 30 And iValu3 < gu14FE.Torp2) Then
                     gu14FE.Tube2 = gu14FE.Tube2 - 1
                     mVarI6C(iValu1) = 0
                     UpdStatus
                  End If
                  mVarI6C(iValu1) = mVarI6C(iValu1) + 1
                  iValu2 = 0
                  If mVarI6C(iValu1) = 1 Then iValu2 = 12
                  If mVarI6C(iValu1) = 29 Then iValu2 = 10
                  If mVarI6C(iValu1) = 15 Then iValu2 = 14
                  If iValu2 > 0 Then
                     For iValu3 = 1 To 5
                        frmVCR.Circle (400 + iValu1 * 13, 210), iValu3, QBColor(iValu2)
                     Next iValu3
                  End If
               End If
            Next iValu1
         End If
      End If
      If gu14FE.Bays1 > 0 Then
         iValu3 = Rand(1, 20)
         If iValu3 <= gu14FE.Bays1 And gu14FE.Tube1 > 0 Then
            InitArena
         End If
      End If
      If gu14FE.Bays2 > 0 Then
         iValu3 = Rand(1, 20)
         If iValu3 <= gu14FE.Bays2 And gu14FE.Tube2 > 0 Then
            LoadFight
         End If
      End If
      If gu14FE.Bays1 > 0 Or gu14FE.Bays2 > 0 Then
         NextVcrFrame
      End If
      AnimateBattle
      BeamFireStep1
   Else
      EndBattle
   End If
   mVarI28 = Abs(mVarI020 - mVarI022)
   sText1$ = "[" + Str$(mVarI28) + "00 ]"
   If mVarI28 > 30 Then lblDist = sText1$
End Sub

Sub optFast_Click (Value As Integer)
   mVarIFA = 0
   mVarI011A = 3
End Sub

Sub optSlow_Click (Value As Integer)
   mVarIFA = 3
   mVarI011A = 2
End Sub

Sub optVSlow_Click (Value As Integer)
   mVarIFA = 6
   mVarI011A = 1
End Sub

' Function Rand - Rand
Function Rand% (pArgI1 As Integer, pArgI02 As Integer)
   mVarL1C = mVarL1C + 1
   If mVarL1C > 119 Then mVarL1C = 1
    Dim lValu2 As Long
    Dim lValu1 As Long
   lValu1 = pArgI1
   lValu2 = pArgI02
   Rand = Int((((lValu2 - lValu1) * mVarL0E4(mVarL1C)) / 1000) + .5 + lValu1)
End Function

Sub timVCR_Timer ()

   If iValu1 = 1 Then Exit Sub
   iValu1 = 1
   mVarI0E0 = mVarI0E0 + 1
   If mVarI0E0 > mVarIFA Then
      mVarI0DE = mVarI0DE + 1
      lblClock = " [" + Str(mVarI0DE) + " ]"
      mVarI0E0 = 0
   End If
   If mVarI0E0 = 0 Then MoveFtrPos
   If mVarI0DE > 2000 Then EndBattle
   iValu1 = 0
End Sub

' Sub NextVcrFrame - Next Vcr Frame
Sub NextVcrFrame ()






   For iValu1 = 1 To 20
      If mVarI0C4(iValu1) = 1 Then
         iValu2 = mVarI0AE(iValu1)
         iValu3 = 20 + iValu1 * 8
         iValu4 = 1
         iValu5 = 0
         GoSub L_4ff6
      End If
      If mVarI098(iValu1) = 1 Then
         iValu2 = mVarI082(iValu1)
         iValu3 = 20 + iValu1 * 8
         iValu4 = 2
         iValu5 = 0
         GoSub L_4ff6
      End If
      If mVarI0C4(iValu1) = 2 Then
         iValu2 = mVarI0AE(iValu1)
         iValu3 = 20 + iValu1 * 8
         iValu4 = 2
         iValu5 = 0
         GoSub L_4ff6
      End If
      If mVarI098(iValu1) = 2 Then
         iValu2 = mVarI082(iValu1)
         iValu3 = 20 + iValu1 * 8
         iValu4 = 1
         iValu5 = 0
         GoSub L_4ff6
      End If
   Next iValu1
   For iValu1 = 1 To 20
      If mVarI098(iValu1) = 1 Then
         If mVarI082(iValu1) > (mVarI022 + 10) Then
            mVarI098(iValu1) = 2
         End If
      End If
      If mVarI0C4(iValu1) = 1 Then
         If mVarI0AE(iValu1) < (mVarI020 - 10) Then
            mVarI0C4(iValu1) = 2
         End If
      End If
      If mVarI098(iValu1) = 2 Then
         If mVarI082(iValu1) < mVarI020 Then
            mVarI098(iValu1) = 0
            gu14FE.Tube1 = gu14FE.Tube1 + 1
         End If
      End If
      If mVarI0C4(iValu1) = 2 Then
         If mVarI0AE(iValu1) > mVarI022 Then
            mVarI0C4(iValu1) = 0
            gu14FE.Tube2 = gu14FE.Tube2 + 1
         End If
      End If
      If mVarI098(iValu1) = 1 Then mVarI082(iValu1) = mVarI082(iValu1) + 4
      If mVarI098(iValu1) = 2 Then mVarI082(iValu1) = mVarI082(iValu1) - 4
      If mVarI0C4(iValu1) = 1 Then mVarI0AE(iValu1) = mVarI0AE(iValu1) - 4
      If mVarI0C4(iValu1) = 2 Then mVarI0AE(iValu1) = mVarI0AE(iValu1) + 4
      If mVarI0C4(iValu1) = 1 Then
         iValu4 = 1
         iValu5 = 14
         iValu2 = mVarI0AE(iValu1)
         iValu3 = 20 + iValu1 * 8
         GoSub L_4ff6
      End If
      If mVarI098(iValu1) = 1 Then
         iValu4 = 2
         iValu5 = 10
         iValu2 = mVarI082(iValu1)
         iValu3 = 20 + iValu1 * 8
         GoSub L_4ff6
      End If
      If mVarI0C4(iValu1) = 2 Then
         iValu4 = 2
         iValu5 = 14
         iValu2 = mVarI0AE(iValu1)
         iValu3 = 20 + iValu1 * 8
         GoSub L_4ff6
      End If
      If mVarI098(iValu1) = 2 Then
         iValu4 = 1
         iValu5 = 10
         iValu2 = mVarI082(iValu1)
         iValu3 = 20 + iValu1 * 8
         GoSub L_4ff6
      End If
   Next iValu1
   For iValu1 = 1 To 20
      If mVarI098(iValu1) = 1 Then
         If Abs(mVarI082(iValu1) - mVarI022) < 20 Then
            frmVCR.Line (mVarI082(iValu1) - 20, 20 + iValu1 * 8)-(mVarI026 - 20, 110), QBColor(12)
            frmVCR.Refresh
            If Rnd > .75 Then
               iValu6 = Int(Rnd * 5)
               If iValu6 = 5 Then iValu6 = 0
               Select Case iValu6
                  Case 1
                     Sig 24
                  Case 2
                     Sig 25
                  Case 3
                     Sig 26
                  Case 4
                     Sig 27
                  Case 5
                     Sig 28
               End Select
            End If
            DrawFighter 2, 2
            frmVCR.Line (mVarI082(iValu1) - 20, 20 + iValu1 * 8)-(mVarI026 - 20, 110), QBColor(0)
         End If
      End If
      If mVarI0C4(iValu1) = 1 Then
         If Abs(mVarI0AE(iValu1) - mVarI020) < 20 Then
            frmVCR.Line (mVarI0AE(iValu1) - 20, 20 + iValu1 * 8)-(mVarI020 - 20, 110), QBColor(12)
            frmVCR.Refresh
            If Rnd > .75 Then
               iValu6 = Int(Rnd * 5)
               If iValu6 = 5 Then iValu6 = 0
               Select Case iValu6
                  Case 1
                     Sig 24
                  Case 2
                     Sig 25
                  Case 3
                     Sig 26
                  Case 4
                     Sig 27
                  Case 5
                     Sig 28
               End Select
            End If
            DrawExplode 2, 2
            frmVCR.Line (mVarI0AE(iValu1) - 20, 20 + iValu1 * 8)-(mVarI020 - 20, 110), QBColor(0)
         End If
      End If
   Next iValu1
   For iValu1 = 1 To 20
      If mVarI098(iValu1) > 0 Then
         For iValu7 = 1 To 20
            If mVarI0C4(iValu7) > 0 Then
               If mVarI082(iValu1) = mVarI0AE(iValu7) Then
                  iValu6 = Rand(1, 200)
                  frmVCR.Line (mVarI082(iValu1) - 20, 20 + iValu1 * 8)-(mVarI0AE(iValu7) - 20, 20 + iValu7 * 8), QBColor(12)
                  frmVCR.Refresh
                  If iValu6 < 100 Then
                      frmVCR.Line (mVarI082(iValu1) - 20, 20 + iValu1 * 8)-(mVarI0AE(iValu7) - 20, 20 + iValu7 * 8), QBColor(12)
                      frmVCR.Refresh
                      If Rnd > .9 Then Sig 23
                      mVarI0110 = 1
                      imgLittleBoom1.Move mVarI082(iValu1) - 30, 20 + iValu1 * 8 - 15
                      imgLittleBoom1.Visible = True
                      frmVCR.Refresh
                      mVarI098(iValu1) = 0
                      iValu2 = mVarI082(iValu1)
                      iValu3 = 20 + iValu1 * 8
                      frmVCR.Line (iValu2 - 17, iValu3)-(iValu2 - 23, iValu3 + 6), QBColor(0), BF
                  Else
                      frmVCR.Line (mVarI082(iValu1) - 20, 20 + iValu1 * 8)-(mVarI0AE(iValu7) - 20, 20 + iValu7 * 8), QBColor(10)
                      frmVCR.Refresh
                      If Rnd > .9 Then Sig 23
                      mVarI0112 = 1
                      imgLittleBoom2.Move mVarI0AE(iValu7) - 30, 20 + iValu7 * 8 - 15
                      imgLittleBoom2.Visible = True
                      frmVCR.Refresh
                      mVarI0C4(iValu7) = 0
                      iValu2 = mVarI0AE(iValu7)
                      iValu3 = 20 + iValu7 * 8
                      frmVCR.Line (iValu2 - 23, iValu3)-(iValu2 - 17, iValu3 + 6), QBColor(0), BF
                  End If
                  frmVCR.Line (mVarI082(iValu1) - 20, 20 + iValu1 * 8)-(mVarI0AE(iValu7) - 20, 20 + iValu7 * 8), QBColor(0)
               End If
            End If
         Next iValu7
      End If
   Next iValu1
   Exit Sub

L_4ff6:
   If iValu4 = 1 Then
      frmVCR.Line (iValu2 - 20, iValu3)-(iValu2 - 20, iValu3 + 6), QBColor(iValu5)
      frmVCR.Line (iValu2 - 20, iValu3 + 6)-(iValu2 - 23, iValu3 + 3), QBColor(iValu5)
      frmVCR.Line (iValu2 - 23, iValu3 + 3)-(iValu2 - 20, iValu3), QBColor(iValu5)
   Else
      frmVCR.Line (iValu2 - 20, iValu3)-(iValu2 - 20, iValu3 + 6), QBColor(iValu5)
      frmVCR.Line (iValu2 - 20, iValu3 + 6)-(iValu2 - 17, iValu3 + 3), QBColor(iValu5)
      frmVCR.Line (iValu2 - 17, iValu3 + 3)-(iValu2 - 20, iValu3), QBColor(iValu5)
   End If
Return
End Sub

' Sub PlayBeamSound - Play Beam Sound
Sub PlayBeamSound (pArgI8 As Integer)
   iValu1 = 0
   iValu2 = 600
   For iValu3 = 1 To 20
      If mVarI0C4(iValu3) > 0 Then
         iValu4 = Abs(mVarI020 - mVarI0AE(iValu3))
         If iValu4 < iValu2 Then
            iValu1 = iValu3
            iValu2 = iValu4
         End If
      End If
   Next iValu3
   If iValu1 > 0 Then
      If mVarI0C4(iValu1) > 0 Then
         iValu5 = 20 + iValu1 * 8
         frmVCR.Line (mVarI024 - 20, 135)-(mVarI0AE(iValu1) - 20, iValu5), QBColor(12)
         frmVCR.Line (mVarI024 - 20, 115)-(mVarI0AE(iValu1) - 20, iValu5), QBColor(12)
         iValu6 = mVarI0AE(iValu1)
         iValu7 = 20 + iValu1 * 8
         frmVCR.Line (iValu6 - 23, iValu7)-(iValu6 + 17, iValu7 + 6), QBColor(0), BF
         imgLittleBoom2.Move mVarI0AE(iValu1) - 30, iValu5 - 15
         imgLittleBoom2.Visible = True
         frmVCR.Refresh
         mVarI0112 = 1
         Select Case gu14FE.BeamTy1
            Case 1, 2, 3
               Sig 17
            Case 4, 5, 6, 7
               Sig 18
            Case 8, 9, 10
               Sig 19
         End Select
         frmVCR.Line (mVarI024 - 20, 135)-(mVarI0AE(iValu1) - 20, iValu5), QBColor(0)
         frmVCR.Line (mVarI024 - 20, 115)-(mVarI0AE(iValu1) - 20, iValu5), QBColor(0)
         mVarI02A(pArgI8) = 0
         mVarI0C4(iValu1) = 0
      End If
   End If
End Sub

' Sub PlayTorpSound - Play Torp Sound
Sub PlayTorpSound (pArgI8 As Integer)
   iValu1 = 0
   iValu2 = 600
   For iValu3 = 1 To 20
      If mVarI098(iValu3) > 0 Then
         iValu4 = Abs(mVarI022 - mVarI082(iValu3))
         If iValu4 < iValu2 Then
            iValu1 = iValu3
            iValu2 = iValu4
         End If
      End If
   Next iValu3
   If iValu1 > 0 Then
      If mVarI098(iValu1) > 0 Then
         iValu5 = 20 + iValu1 * 8
         frmVCR.Line (mVarI026 - 20, 135)-(mVarI082(iValu1) - 20, iValu5), QBColor(12)
         frmVCR.Line (mVarI026 - 20, 115)-(mVarI082(iValu1) - 20, iValu5), QBColor(12)
         iValu6 = mVarI082(iValu1)
         iValu7 = 20 + iValu1 * 8
         frmVCR.Line (iValu6 - 23, iValu7)-(iValu6 + 17, iValu7 + 6), QBColor(0), BF
         imgLittleBoom1.Move mVarI082(iValu1) - 10, iValu5 - 15
         imgLittleBoom1.Visible = True
         frmVCR.Refresh
         mVarI0110 = 1
         Select Case gu14FE.BeamTy2
            Case 1, 2, 3
               Sig 17
            Case 4, 5, 6, 7
               Sig 18
            Case 8, 9, 10
               Sig 19
         End Select
         frmVCR.Line (mVarI026 - 20, 135)-(mVarI082(iValu1) - 20, iValu5), QBColor(0)
         frmVCR.Line (mVarI026 - 20, 115)-(mVarI082(iValu1) - 20, iValu5), QBColor(0)
         mVarI040(pArgI8) = 0
         mVarI098(iValu1) = 0
      End If
   End If
End Sub

' Sub RunStep - Run Step
Sub RunStep ()
   imgShield1.Move mVarI024 - 20, mVarI100
   imgIcon1.Visible = False
   imgShield1.Visible = True
   mVarI0FC = 1
End Sub

' Sub SetBars - Set Bars
Sub SetBars ()
   If gu14FE.Alt = 0 Then
      imgShield2.Move mVarI026 - 20, mVarI102
      imgIcon2.Visible = False
      imgShield2.Visible = True
      mVarI0FE = 1
   End If
End Sub

' Sub ShowShipSt - Show Ship St
Sub ShowShipSt ()

































   lblName1 = gu14FE.Nm1
   lblName2 = gu14FE.Nm2
   lblRace1 = Tribe(gu14FE.Race1, 1)
   lblRace2 = Tribe(gu14FE.Race2, 1)
   lblMessage = ""
   lblID1 = "ID#" + Str$(gu14FE.ID1)
   lblID2 = "ID#" + Str$(gu14FE.ID2)
   frmVCR.Cls
   lblDist = ""
   mVarI28 = 0
   mVarI010C = 0
   mVarI010E = 0
   lblFish2 = ""
   lblFish1 = ""
   lblTorp1 = ""
   lblTorp2 = ""
   lblBeam1 = ""
   lblBeam2 = ""
   lblCrew2 = ""
   lblBeamType1 = ""
   lblBeamType2 = ""
   lblTorpType1 = ""
   lblTorpType2 = ""
   mVarI010C = 0
   mVarI010E = 0
   mVarI0FC = 0
   mVarI0FE = 0
   mVarI0104 = 0
   mVarI0106 = 0
   mVarI0110 = 0
   mVarI0112 = 0
   mVarI0114 = 0
   mVarI0116 = 0
   For iValu1 = 1 To 105
      If IsCloak(iValu1) = 1 Then
         If gu11A6(iValu1).Pic = gu14FE.Pic1 Then
            mVarI0114 = 1
            imgIcon1.Visible = False
            imgShip1.Visible = False
            lblName1.Visible = False
            lblRace1.Visible = False
            lblDam1.Visible = False
            lblS1.Visible = False
            lblCrew1.Visible = False
            lblBeamType1.Visible = False
            lblBeam1.Visible = False
            lblTorpType1.Visible = False
            lblTorp1.Visible = False
            lblFish1.Visible = False
         End If
         If gu11A6(iValu1).Pic = gu14FE.Pic2 Then
            mVarI0116 = 1
            imgIcon2.Visible = False
            imgShip2.Visible = False
            lblName2.Visible = False
            lblRace2.Visible = False
            lblDam2.Visible = False
            lblS2.Visible = False
            lblCrew2.Visible = False
            lblBeamType2.Visible = False
            lblBeam2.Visible = False
            lblTorpType2.Visible = False
            lblTorp2.Visible = False
            lblFish2.Visible = False
         End If
      End If
   Next iValu1
   If gu14FE.Bays1 > 0 Then lblFish1 = "Fighters: "
   If gu14FE.Bays2 > 0 Then lblFish2 = "Fighters: "
   lblTorpType1 = ""
   lblTorpType2 = ""
   If gu14FE.Torp1 > 0 And gu14FE.Torp1 < 11 And gu14FE.Bays1 = 0 Then
      lblFish1 = "Torps: "
      If gu14FE.Torp1 > 0 Then lblTorpType1 = gu118E(gu14FE.Torp1).Nm
   Else
      gu14FE.Torp1 = 0
   End If
   If gu14FE.Torp2 > 0 And gu14FE.Torp2 < 11 And gu14FE.Bays2 = 0 Then
      lblFish2 = "Torps: "
      If gu14FE.Torp2 > 0 Then lblTorpType2 = gu118E(gu14FE.Torp2).Nm
   Else
      gu14FE.Torp2 = 0
   End If
   If gu14FE.Alt = 1 Then
      lblCrew = ""
   Else
      lblCrew = "Crew: "
   End If
   lblBeam1 = gu14FE.BeamNo1
   lblBeam2 = gu14FE.BeamNo2
   lblBeamType1 = ""
   lblBeamType2 = ""
   If gu14FE.BeamTy1 > 10 Then gu14FE.BeamTy1 = 10
   If gu14FE.BeamTy2 > 10 Then gu14FE.BeamTy2 = 10
   If gu14FE.BeamTy1 > 0 Then lblBeamType1 = gu11BE(gu14FE.BeamTy1).Nm
   If gu14FE.BeamTy2 > 0 Then lblBeamType2 = gu11BE(gu14FE.BeamTy2).Nm
   If gu14FE.Pic1 = 33 Then
      If gu14FE.Mass1 > 700 Then
         gu14FE.Pic1 = 152
         If gu14FE.BeamNo1 > 6 Then gu14FE.Pic1 = 153
      End If
   End If
   If gu14FE.Pic2 = 33 Then
      If gu14FE.Mass2 > 700 Then
         gu14FE.Pic2 = 152
         If gu14FE.BeamNo2 > 6 Then gu14FE.Pic2 = 153
      End If
   End If
   If mVarI0114 = 0 Then imgIcon1.Visible = True
   If mVarI0116 = 0 Then imgIcon2.Visible = True
   mVarL1C = gu14FE.RndSeed
   mVarI020 = 30
   If gu14FE.Alt = 0 Then
      mVarI022 = 610
   Else
      mVarI022 = 570
   End If
   mVarI024 = mVarI020
   mVarI026 = mVarI022
   mVarI28 = mVarI022 - mVarI020
   StepTick
   If gu14FE.Alt = 1 Then
      sText1$ = gsGa11F2 + "bmp\vpl" + LTrim$(Str(WrapCoordVal(gu14FE.ID2))) + ".BMP"
      imgShip2 = LoadPicture(sText1$)
      imgIcon2 = LoadPicture(sText1$)
      imgIcon2.Move mVarI026 - 20, 100
   Else
      sText1$ = gsGa11F2 + "bmp\vpl" + LTrim(Str(gu14FE.Pic2)) + ".BMP"
      imgShip2 = LoadPicture(sText1$)
   End If
   sText1$ = gsGa11F2 + "bmp\vpl" + LTrim$(Str(gu14FE.Pic1)) + ".BMP"
   imgShip1 = LoadPicture(sText1$)
   GetBmpA gu14FE.Pic1
   imgIcon1 = LoadPicture(gsGa11F2 + "temp.bmp")
   GetBmpB gu14FE.Pic2
   sText1$ = gsGa11F2 + "temp.bmp"
   If gu14FE.Alt = 0 Then imgIcon2 = LoadPicture(sText1$)
   imgIcon1.Move mVarI024 - 20, 100
   imgIcon2.Move mVarI026 - 20, 100
   iValu2 = 100 - gu14FE.Damage1
   iValu3 = 100 - gu14FE.Damage2
   If gu14FE.Shield1 > iValu2 Then gu14FE.Shield1 = iValu2
   If gu14FE.Shield2 > iValu3 Then gu14FE.Shield2 = iValu3
   If gu14FE.BeamNo1 = 0 And gu14FE.TorpNo1 = 0 And gu14FE.Bays1 = 0 Then gu14FE.Shield1 = 0
   If gu14FE.Alt = 0 And gu14FE.BeamNo2 = 0 And gu14FE.TorpNo2 = 0 And gu14FE.Bays2 = 0 Then gu14FE.Shield2 = 0
   If gu14FE.Alt = 1 And gu14FE.Crew2 < 1 Then gu14FE.Shield2 = 0
   Select Case gu14FE.Mass1
      Case Is < 100
         sText1$ = gsGa11F2 + "bmp\sshl.bmp"
         mVarI100 = 110
      Case Is < 400
         sText1$ = gsGa11F2 + "bmp\mshl.bmp"
         mVarI100 = 100
      Case Is >= 400
         sText1$ = gsGa11F2 + "bmp\lshl.bmp"
         mVarI100 = 90
   End Select
   imgShield1 = LoadPicture(sText1$)
   Select Case gu14FE.Mass2
      Case Is < 100
         sText1$ = gsGa11F2 + "bmp\sshr.bmp"
         mVarI102 = 110
      Case Is < 400
         sText1$ = gsGa11F2 + "bmp\mshr.bmp"
         mVarI102 = 100
      Case Is >= 400
         sText1$ = gsGa11F2 + "bmp\lshr.bmp"
         mVarI102 = 90
   End Select
   imgShield2 = LoadPicture(sText1$)
   lstVCR.Visible = False
   For iValu1 = 1 To 100
      frmVCR.PSet (Rnd * 640, Rnd * 210), QBColor(15)
   Next iValu1
   mVarI0E0 = 0
   mVarI0DE = 0
   For iValu1 = 1 To 20
      mVarI098(iValu1) = 0
      mVarI0C4(iValu1) = 0
      mVarI082(iValu1) = 0
      mVarI0AE(iValu1) = 0
   Next iValu1
   For iValu1 = 1 To 10
      mVarI02A(iValu1) = 0
      mVarI040(iValu1) = 0
   Next iValu1
   For iValu1 = 1 To 10
      mVarI56(iValu1) = 0
      mVarI6C(iValu1) = 0
   Next iValu1
   If gu14FE.Shield1 = 100 Then
      For iValu1 = 1 To 10
         mVarI56(iValu1) = 30
         mVarI02A(iValu1) = 100
      Next iValu1
   End If
   If gu14FE.Shield2 = 100 Then
      For iValu1 = 1 To 10
         mVarI6C(iValu1) = 30
         mVarI040(iValu1) = 100
      Next iValu1
   End If
   picRed1.Visible = True
   picRed1 = imgIcon1
   iValu4 = picRed1.Width
   iValu5 = picRed1.Height
   For iValu6 = 1 To iValu5
      For iValu7 = 1 To iValu4
         lValu1& = picRed1.Point(iValu7, iValu6)
         If lValu1& > 0 Then
            picRed1.PSet (iValu7, iValu6), QBColor(12)
         End If
      Next iValu7
   Next iValu6
   picRed1.Visible = False
   picRed2.Visible = True
   picRed2 = imgIcon2
   iValu4 = picRed2.Width
   iValu5 = picRed2.Height
   For iValu6 = 1 To iValu5
      For iValu7 = 1 To iValu4
         lValu1& = picRed2.Point(iValu7, iValu6)
         If lValu1& > 0 Then
            picRed2.PSet (iValu7, iValu6), QBColor(12)
         End If
      Next iValu7
   Next iValu6
   picRed2.Visible = False
   If gu14FE.TorpNo1 > 0 Then
      For iValu1 = 1 To gu14FE.TorpNo1
         If gu14FE.Tube1 > 0 Then
            iVal8 = 14
            If mVarI56(iValu1) < 15 Then iVal8 = 12
            If mVarI56(iValu1) >= 29 Then iVal8 = 10
            For iVal9 = 1 To 5
               frmVCR.Circle (100 + iValu1 * 13, 210), iVal9, QBColor(iVal8)
            Next iVal9
         End If
      Next iValu1
   End If
   If gu14FE.TorpNo2 > 0 Then
      For iValu1 = 1 To gu14FE.TorpNo2
         If gu14FE.Tube2 > 0 Then
            iVal8 = 14
            If mVarI6C(iValu1) < 15 Then iVal8 = 12
            If mVarI6C(iValu1) >= 29 Then iVal8 = 10
            For iVal9 = 1 To 5
               frmVCR.Circle (400 + iValu1 * 13, 210), iVal9, QBColor(iVal8)
            Next iVal9
         End If
      Next iValu1
   End If
   imgLittleBoom1.Visible = False
   imgLittleBoom2.Visible = False
   mVarI0DA = 100
   mVarI0DC = 100
   If gu14FE.Race1 = 2 Then mVarI0DA = 151
   If gu14FE.Race2 = 2 Then mVarI0DC = 151
   mVarI0E2 = 1
   If gu14FE.Mass1 < gu14FE.Mass2 Then
      mVarI0118 = gu14FE.Race2
   Else
      mVarI0118 = gu14FE.Race1
   End If
   If mVarI0118 > 11 Then mVarI0118 = 11
   If mVarI0118 < 1 Then mVarI0118 = 1
End Sub

' Sub StepTick - Step Tick
Sub StepTick ()
   If gu14FE.Damage1 < 100 Or (gu14FE.Damage1 < 150 And gu14FE.Race1 = 2) Then
      If mVarI28 > 30 Then imgIcon1.Move mVarI024 - 20, 100
   End If
   If gu14FE.Alt = 0 Then
      If gu14FE.Damage2 < 100 Or (gu14FE.Damage2 < 150 And gu14FE.Race2 = 2) Then
         If mVarI28 > 30 Then imgIcon2.Move mVarI026 - 20, 100
      End If
   End If
   lblS1.Caption = Str(gu14FE.Shield1) + " %"
   lblS2.Caption = Str(gu14FE.Shield2) + " %"
   lblDam1.Caption = Str(gu14FE.Damage1) + " %"
   lblDam2.Caption = Str(gu14FE.Damage2) + " %"
   lblCrew1.Caption = gu14FE.Crew1
   If gu14FE.Alt = 0 Then
      lblCrew2.Caption = gu14FE.Crew2
   End If
   If gu14FE.TorpNo1 > 0 Or gu14FE.Bays1 > 0 Then
      lblTorp1 = gu14FE.Tube1
   End If
   If gu14FE.TorpNo2 > 0 Or gu14FE.Bays2 > 0 Then
      lblTorp2 = gu14FE.Tube2
   End If
End Sub

' Sub UpdShield - Upd Shield
Sub UpdShield ()
   If mVarI010C = 0 Then
      If chkSilly.Value <> 0 Then
         iValu1 = gu14FE.Race1 + 66
         Tone iValu1
      Else
         iValu1 = gu14FE.Race1 + 33
         If iValu1 = 45 Then iValu1 = 54
         Tone iValu1
      End If
      mVarI010C = 1
   End If
   iValu2 = Rand(1, 100)
   iValu3 = mVarI022
   iValu4 = 0
   If iValu2 < 35 Then
      iValu3 = 620
      iValu4 = Sgn(iValu2 - 20)
   End If
   Sig 20
   iValu5 = 120
   For iValu6 = mVarI024 + 16 To iValu3 Step 20
      If iValu7 = 0 Then
         iValu7 = 1
         frmVCR.Line (iValu6, iValu5 - 7)-(iValu6, iValu5 + 14), QBColor(12)
         frmVCR.Line (iValu6 - 7, iValu5)-(iValu6 + 7, iValu5), QBColor(12)
         frmVCR.Line (iValu6 - 7, iValu5 - 7)-(iValu6 + 7, iValu5 + 7), QBColor(15)
         frmVCR.Line (iValu6 - 7, iValu5 + 7)-(iValu6 + 7, iValu5 - 7), QBColor(15)
         frmVCR.Refresh
         frmVCR.Line (iValu6, iValu5 - 7)-(iValu6, iValu5 + 14), QBColor(0)
         frmVCR.Line (iValu6 - 7, iValu5)-(iValu6 + 7, iValu5), QBColor(0)
         frmVCR.Line (iValu6 - 7, iValu5 - 7)-(iValu6 + 7, iValu5 + 7), QBColor(0)
         frmVCR.Line (iValu6 - 7, iValu5 + 7)-(iValu6 + 7, iValu5 - 7), QBColor(0)
      Else
         iValu7 = 0
         frmVCR.Line (iValu6, iValu5 - 7)-(iValu6, iValu5 + 14), QBColor(15)
         frmVCR.Line (iValu6 - 7, iValu5)-(iValu6 + 7, iValu5), QBColor(15)
         frmVCR.Line (iValu6 - 7, iValu5 - 7)-(iValu6 + 7, iValu5 + 7), QBColor(12)
         frmVCR.Line (iValu6 - 7, iValu5 + 7)-(iValu6 + 7, iValu5 - 7), QBColor(12)
         frmVCR.Refresh
         frmVCR.Line (iValu6, iValu5 - 7)-(iValu6, iValu5 + 14), QBColor(0)
         frmVCR.Line (iValu6 - 7, iValu5)-(iValu6 + 7, iValu5), QBColor(0)
         frmVCR.Line (iValu6 - 7, iValu5 - 7)-(iValu6 + 7, iValu5 + 7), QBColor(0)
         frmVCR.Line (iValu6 - 7, iValu5 + 7)-(iValu6 + 7, iValu5 - 7), QBColor(0)
      End If
      iValu5 = iValu5 + iValu4
      If iValu5 < 3 Then iValu5 = 3
      If iValu5 > 190 Then iValu5 = 190
   Next iValu6
   If iValu2 >= 35 Then
      If gu14FE.Shield2 > 0 Then
         If gu14FE.Alt = 0 Then
            SetBars
            imgShield2.Refresh
         End If
      End If
      If gu14FE.Torp1 > 0 Then
         DrawFighter gu118E(gu14FE.Torp1).Destr * 2, gu118E(gu14FE.Torp1).Kill * 2
      End If
   End If
End Sub

' Sub UpdStatus - Upd Status
Sub UpdStatus ()
   If mVarI010E = 0 Then
      If chkSilly.Value <> 0 Then
         iValu1 = gu14FE.Race2 + 66
         Tone iValu1
      Else
         iValu1 = gu14FE.Race2 + 33
         If iValu1 = 45 Then iValu1 = 54
         Tone iValu1
      End If
      mVarI010E = 1
   End If
   iValu2 = Rand(1, 100)
   iValu3 = mVarI020
   iValu4 = 0
   If iValu2 < 35 Then
      iValu3 = 10
      iValu4 = Sgn(iValu2 - 20)
   End If
   Sig 20
   iValu5 = 120
   For iValu6 = mVarI026 - 16 To iValu3 Step -20
      If iValu7 = 0 Then
         iValu7 = 1
         frmVCR.Line (iValu6, iValu5 - 7)-(iValu6, iValu5 + 14), QBColor(12)
         frmVCR.Line (iValu6 - 7, iValu5)-(iValu6 + 7, iValu5), QBColor(12)
         frmVCR.Line (iValu6 - 7, iValu5 - 7)-(iValu6 + 7, iValu5 + 7), QBColor(15)
         frmVCR.Line (iValu6 - 7, iValu5 + 7)-(iValu6 + 7, iValu5 - 7), QBColor(15)
         frmVCR.Refresh
         frmVCR.Line (iValu6, iValu5 - 7)-(iValu6, iValu5 + 14), QBColor(0)
         frmVCR.Line (iValu6 - 7, iValu5)-(iValu6 + 7, iValu5), QBColor(0)
         frmVCR.Line (iValu6 - 7, iValu5 - 7)-(iValu6 + 7, iValu5 + 7), QBColor(0)
         frmVCR.Line (iValu6 - 7, iValu5 + 7)-(iValu6 + 7, iValu5 - 7), QBColor(0)
      Else
         iValu7 = 0
         frmVCR.Line (iValu6, iValu5 - 7)-(iValu6, iValu5 + 14), QBColor(15)
         frmVCR.Line (iValu6 - 7, iValu5)-(iValu6 + 7, iValu5), QBColor(15)
         frmVCR.Line (iValu6 - 7, iValu5 - 7)-(iValu6 + 7, iValu5 + 7), QBColor(12)
         frmVCR.Line (iValu6 - 7, iValu5 + 7)-(iValu6 + 7, iValu5 - 7), QBColor(12)
         frmVCR.Refresh
         frmVCR.Line (iValu6, iValu5 - 7)-(iValu6, iValu5 + 14), QBColor(0)
         frmVCR.Line (iValu6 - 7, iValu5)-(iValu6 + 7, iValu5), QBColor(0)
         frmVCR.Line (iValu6 - 7, iValu5 - 7)-(iValu6 + 7, iValu5 + 7), QBColor(0)
         frmVCR.Line (iValu6 - 7, iValu5 + 7)-(iValu6 + 7, iValu5 - 7), QBColor(0)
      End If
      iValu5 = iValu5 + iValu4
      If iValu5 < 3 Then iValu5 = 3
      If iValu5 > 190 Then iValu5 = 190
   Next iValu6
   If iValu2 >= 35 Then
      If gu14FE.Shield1 > 0 Then
         If gu14FE.Alt = 0 Then
            RunStep
            imgShield1.Refresh
         End If
      End If
      If gu14FE.Torp2 > 0 Then
         DrawExplode gu118E(gu14FE.Torp2).Destr * 2, gu118E(gu14FE.Torp2).Kill * 2
      End If
   End If
End Sub

