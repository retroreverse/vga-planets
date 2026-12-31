VERSION 2.00
Begin Form frmSIM 
   BackColor       =   &H00C0C0C0&
   BorderStyle     =   3
   Caption         =   "SIM"
   ClientHeight    =   5955
   ClientLeft      =   60
   ClientTop       =   345
   ClientWidth     =   9465
   Height          =   6360
   Icon            =   SIM.FRX:0000
   KeyPreview      =   -1
   Left            =   0
   LinkTopic       =   "Form1"
   MinButton       =   0
   ScaleMode       =   3
   Top             =   0
   Width           =   9585
   Begin ComboBox cmbTorp1 
      Height          =   315
      Left            =   960
      TabIndex        =   6
      Top             =   1080
      Width           =   3615
   End
   Begin ComboBox cmbBeam1 
      Height          =   315
      Left            =   960
      TabIndex        =   7
      Top             =   600
      Width           =   3615
   End
   Begin SSCommand cmdClose 
      Height          =   495
      Left            =   4200
      Picture         =   SIM.FRX:0302
      TabIndex        =   51
      Top             =   5400
      Width           =   975
   End
   Begin TextBox txtEngine1 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FFFF&
      Height          =   360
      Left            =   3840
      MaxLength       =   1
      TabIndex        =   40
      Top             =   2160
      Width           =   615
   End
   Begin SSPanel panPlanet 
      Height          =   2655
      Left            =   5880
      TabIndex        =   19
      Top             =   120
      Visible         =   0
      Width           =   2415
      Begin TextBox txtPShield 
         BackColor       =   &H00000000&
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FF00&
         Height          =   360
         Left            =   1560
         MaxLength       =   3
         TabIndex        =   50
         Top             =   480
         Width           =   735
      End
      Begin TextBox txtBFighters 
         BackColor       =   &H00000000&
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FF00&
         Height          =   360
         Left            =   1560
         MaxLength       =   2
         TabIndex        =   48
         Top             =   2160
         Width           =   735
      End
      Begin TextBox txtBBeamTech 
         BackColor       =   &H00000000&
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FF00&
         Height          =   360
         Left            =   1560
         MaxLength       =   2
         TabIndex        =   47
         Top             =   1680
         Width           =   735
      End
      Begin TextBox txtBDefense 
         BackColor       =   &H00000000&
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FF00&
         Height          =   360
         Left            =   1560
         MaxLength       =   3
         TabIndex        =   46
         Top             =   1200
         Width           =   735
      End
      Begin SSCheck chkStarBase 
         Caption         =   "Star&Base"
         ForeColor       =   &H00000000&
         Height          =   255
         Left            =   240
         TabIndex        =   42
         Top             =   840
         Value           =   -1
         Width           =   1935
      End
      Begin TextBox txtDefense 
         BackColor       =   &H00000000&
         ForeColor       =   &H0000FF00&
         Height          =   285
         Left            =   1200
         MaxLength       =   3
         TabIndex        =   20
         Top             =   120
         Width           =   975
      End
      Begin Label Label13 
         BackStyle       =   0
         Caption         =   "Planet Shield:"
         Height          =   255
         Left            =   120
         TabIndex        =   49
         Top             =   480
         Width           =   1335
      End
      Begin Label Label12 
         BackStyle       =   0
         Caption         =   "Fighters:"
         Height          =   255
         Left            =   120
         TabIndex        =   45
         Top             =   2160
         Width           =   1095
      End
      Begin Label Label11 
         BackStyle       =   0
         Caption         =   "Beam Tech:"
         Height          =   255
         Left            =   120
         TabIndex        =   44
         Top             =   1680
         Width           =   1215
      End
      Begin Label Label6 
         BackStyle       =   0
         Caption         =   "Base Defense:"
         Height          =   255
         Left            =   120
         TabIndex        =   43
         Top             =   1200
         Width           =   1335
      End
      Begin Label Label1 
         BackStyle       =   0
         Caption         =   "Defense:"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   255
         Left            =   120
         TabIndex        =   22
         Top             =   120
         Width           =   855
      End
   End
   Begin SSPanel panShip2 
      BevelOuter      =   0
      Height          =   2655
      Left            =   4800
      TabIndex        =   30
      Top             =   0
      Width           =   4575
      Begin ComboBox cmbTorp2 
         Height          =   315
         Left            =   840
         TabIndex        =   26
         Top             =   1080
         Width           =   3615
      End
      Begin ComboBox cmbBeam2 
         Height          =   315
         Left            =   840
         TabIndex        =   25
         Top             =   600
         Width           =   3615
      End
      Begin TextBox txtEngine2 
         BackColor       =   &H00000000&
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FFFF&
         Height          =   360
         Left            =   3720
         MaxLength       =   1
         TabIndex        =   41
         Top             =   2160
         Width           =   615
      End
      Begin TextBox txtBeam2 
         BackColor       =   &H00000000&
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FF00&
         Height          =   360
         Left            =   0
         MaxLength       =   2
         TabIndex        =   36
         Top             =   600
         Width           =   735
      End
      Begin TextBox txtTorp2 
         BackColor       =   &H00000000&
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FF00&
         Height          =   360
         Left            =   0
         MaxLength       =   2
         TabIndex        =   35
         Top             =   1080
         Width           =   735
      End
      Begin TextBox txtDamage2 
         BackColor       =   &H00000000&
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FF00&
         Height          =   360
         Left            =   1080
         MaxLength       =   3
         TabIndex        =   34
         Top             =   1560
         Width           =   975
      End
      Begin TextBox txtShield2 
         BackColor       =   &H00000000&
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FF00&
         Height          =   360
         Left            =   1080
         MaxLength       =   3
         TabIndex        =   33
         Top             =   1920
         Width           =   975
      End
      Begin TextBox txtCrew2 
         BackColor       =   &H00000000&
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FF00&
         Height          =   360
         Left            =   1080
         MaxLength       =   4
         TabIndex        =   32
         Top             =   2280
         Width           =   975
      End
      Begin TextBox txtFish2 
         BackColor       =   &H00000000&
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FF00&
         Height          =   360
         Left            =   3720
         MaxLength       =   4
         TabIndex        =   31
         Top             =   1680
         Width           =   615
      End
      Begin Label Label5 
         BackStyle       =   0
         Caption         =   "Engine Class:"
         Height          =   255
         Left            =   2160
         TabIndex        =   39
         Top             =   2160
         Width           =   1335
      End
      Begin Label lblHull2 
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   255
         Left            =   120
         TabIndex        =   23
         Top             =   120
         Width           =   4335
      End
      Begin Label Label22 
         BackStyle       =   0
         Caption         =   "Damage:"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   255
         Left            =   0
         TabIndex        =   27
         Top             =   1560
         Width           =   975
      End
      Begin Label Label23 
         BackStyle       =   0
         Caption         =   "Shield:"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   255
         Left            =   0
         TabIndex        =   28
         Top             =   1920
         Width           =   975
      End
      Begin Label Label24 
         BackStyle       =   0
         Caption         =   "Crew:"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   255
         Left            =   0
         TabIndex        =   29
         Top             =   2280
         Width           =   975
      End
      Begin Label Label3 
         BackStyle       =   0
         Caption         =   "Fighters/Torps:"
         Height          =   255
         Left            =   2160
         TabIndex        =   37
         Top             =   1680
         Width           =   1335
      End
   End
   Begin TextBox txtFish1 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   360
      Left            =   3840
      MaxLength       =   4
      TabIndex        =   8
      Top             =   1680
      Width           =   615
   End
   Begin CheckBox chkPfg 
      BackColor       =   &H00C0C0C0&
      Caption         =   "&Planet"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   255
      Left            =   4200
      TabIndex        =   13
      Top             =   3480
      Width           =   1095
   End
   Begin TextBox txtBonus1 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FFFF&
      Height          =   360
      Left            =   3840
      MaxLength       =   3
      TabIndex        =   14
      Top             =   2640
      Width           =   615
   End
   Begin TextBox txtCrew1 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   360
      Left            =   1200
      MaxLength       =   4
      TabIndex        =   15
      Top             =   2280
      Width           =   975
   End
   Begin TextBox txtShield1 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   360
      Left            =   1200
      MaxLength       =   3
      TabIndex        =   16
      Top             =   1920
      Width           =   975
   End
   Begin TextBox txtDamage1 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   360
      Left            =   1200
      MaxLength       =   3
      TabIndex        =   17
      Top             =   1560
      Width           =   975
   End
   Begin TextBox txtTorp1 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   360
      Left            =   120
      MaxLength       =   2
      TabIndex        =   18
      Top             =   1080
      Width           =   735
   End
   Begin TextBox txtBeam1 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   360
      Left            =   120
      MaxLength       =   2
      TabIndex        =   21
      Top             =   600
      Width           =   735
   End
   Begin CommandButton cmdSIM 
      Caption         =   "&Run Sim"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   495
      Left            =   3960
      TabIndex        =   4
      Top             =   4080
      Width           =   1575
   End
   Begin ListBox lstRace2 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FFFF&
      Height          =   930
      Left            =   5760
      TabIndex        =   3
      Top             =   2880
      Width           =   3375
   End
   Begin ListBox lstRace1 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FFFF&
      Height          =   930
      Left            =   360
      TabIndex        =   2
      Top             =   2880
      Width           =   3375
   End
   Begin ListBox lstShips2 
      BackColor       =   &H00FF0000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   1830
      Left            =   5760
      Sorted          =   -1
      TabIndex        =   1
      Top             =   3960
      Width           =   3375
   End
   Begin ListBox lstShips1 
      BackColor       =   &H00FF0000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   1830
      Left            =   360
      Sorted          =   -1
      TabIndex        =   0
      Top             =   3960
      Width           =   3375
   End
   Begin Label Label4 
      BackStyle       =   0
      Caption         =   "Engine Class:"
      Height          =   255
      Left            =   2280
      TabIndex        =   38
      Top             =   2160
      Width           =   1455
   End
   Begin Label Label2 
      BackStyle       =   0
      Caption         =   "Fighters/Torps:"
      Height          =   255
      Left            =   2280
      TabIndex        =   24
      Top             =   1680
      Width           =   1455
   End
   Begin Label Label10 
      BackStyle       =   0
      Caption         =   "Shield Bonus:"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   255
      Left            =   2280
      TabIndex        =   12
      Top             =   2640
      Width           =   1455
   End
   Begin Label Label9 
      BackStyle       =   0
      Caption         =   "Crew:"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   255
      Left            =   120
      TabIndex        =   11
      Top             =   2280
      Width           =   975
   End
   Begin Label Label8 
      BackStyle       =   0
      Caption         =   "Shield:"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   255
      Left            =   120
      TabIndex        =   10
      Top             =   1920
      Width           =   975
   End
   Begin Label Label7 
      BackStyle       =   0
      Caption         =   "Damage:"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   255
      Left            =   120
      TabIndex        =   9
      Top             =   1560
      Width           =   975
   End
   Begin Label lblHull1 
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   255
      Left            =   120
      TabIndex        =   5
      Top             =   120
      Width           =   4335
   End
   Begin Line Line1 
      X1              =   312
      X2              =   312
      Y1              =   0
      Y2              =   208
   End
End
' --------------------------------------------------------------------------
' SIM.FRM - Combat simulator setup dialog
' --------------------------------------------------------------------------
DefInt A-Z
Dim y As VCRType
Dim ab As Integer
Dim eb As Integer
Dim za As Integer
Dim c As Integer
Dim wa As Integer
Dim xa As Integer
Dim ya As Integer
Dim db As Integer
Dim cb As Integer
Dim bb As Integer
Sub chkPfg_Click ()
   x = chkPfg.Value
   If x = 1 Then
      panShip2.Visible = False
      panPlanet.Visible = True
      lstRace2.Visible = False
      lstShips2.Visible = False
   Else
      panShip2.Visible = True
      panPlanet.Visible = False
      lstRace2.Visible = True
      lstShips2.Visible = True
   End If
End Sub

Sub cmbBeam1_Click ()
   y.BeamTy1 = cmbBeam1.ListIndex + 1
End Sub

Sub cmbBeam2_Click ()
   y.BeamTy2 = cmbBeam2.ListIndex + 1
End Sub

Sub cmbTorp1_Click ()
   y.Torp1 = cmbTorp1.ListIndex + 1
End Sub

Sub cmbTorp2_Click ()
   y.Torp2 = cmbTorp2.ListIndex + 1
End Sub

Sub cmdClose_Click ()
   Stat(20) = 0
   If Stat(7) = 1 Then gi1D92 = 1
   Unload frmSIM
End Sub

Sub cmdSIM_Click ()
   If chkPfg.Value = 1 Then
      PrepareSimFight
   Else
      RunSimVcrPlay
   End If
End Sub

Sub Form_Activate ()
   FormActive = 1
End Sub

Sub Form_KeyPress (KeyAscii As Integer)
   b$ = LCase(Chr$(KeyAscii))
   Select Case b$
      Case "r"
         cmdSIM = True
      Case "p"
         If chkPfg.Value = 1 Then
            chkPfg.Value = 0
         Else
            chkPfg.Value = 1
         End If
      Case "g"
         cmdClose = True
      Case "b"
         If panPlanet.Visible = True Then
            chkStarBase.Value = Not (chkStarBase.Value)
         End If
   End Select
End Sub

Sub Form_Load ()


   frmSIM.Move 0, 0
   For x = 1 To 105
      b$ = gu11A6(x).Nm + "                   (" + Str(x) + " )"
      lstShips1.AddItem b$
      lstShips2.AddItem b$
   Next x
   For x = 1 To 11
      b$ = Tribe(x, 1)
      lstRace1.AddItem b$
      lstRace2.AddItem b$
   Next x
   For x = 1 To 10
      cmbBeam2.AddItem gu11BE(x).Nm
      cmbBeam1.AddItem gu11BE(x).Nm
   Next x
   For x = 1 To 10
      cmbTorp1.AddItem gu118E(x).Nm
      cmbTorp2.AddItem gu118E(x).Nm
   Next x
   y.Alt = 0
   y.BeamTy1 = 10
   y.Torp1 = 10
   y.BeamTy2 = 10
   y.Torp2 = 10
   y.Race1 = 3
   y.Race2 = 4
   y.Pic1 = 1
   y.Pic2 = 1
   y.Shield1 = 100
   y.Shield2 = 100
   txtTorp1.Text = "10"
   txtTorp2.Text = "10"
   txtFish1.Text = "900"
   txtFish2.Text = "900"
   txtDamage1.Text = "0"
   txtDamage2.Text = "0"
   txtCrew1.Text = "2000"
   txtCrew2.Text = "2000"
   txtBonus1.Text = "0"
   txtDefense.Text = "0"
   txtShield1.Text = "100"
   txtShield2.Text = "100"
   txtBeam1.Text = "10"
   txtBeam2.Text = "10"
   txtEngine1.Text = "9"
   txtEngine2.Text = "9"
   txtPShield.Text = "100"
   txtBDefense.Text = "0"
   txtBBeamTech.Text = "10"
   txtBFighters.Text = "60"
   c = 9
   wa = 9
End Sub

Sub Form_Unload (Cancel As Integer)
  Set frmSIM = Nothing
End Sub

Sub lstRace1_Click ()
   y.Race1 = lstRace1.ListIndex + 1
End Sub

Sub lstRace2_Click ()
   y.Race2 = lstRace2.ListIndex + 1
End Sub

Sub lstShips1_Click ()
   b$ = lstShips1.List(lstShips1.ListIndex)
   x = 0
   For i2 = Len(b$) To 1 Step -1
      s2$ = Mid$(b$, i2, 1)
      If x = 1 And s2$ <> "(" Then s3$ = s2$ + s3$
      If x = 1 And s2$ = "(" Then x = 2
      If s2$ = ")" Then x = 1
   Next i2
   i3 = Val(Trim(s3$))
   If i3 > 0 Then
      lblHull1.Caption = gu11A6(i3).Nm
      xa = i3
      y.Pic1 = gu11A6(i3).Pic
      txtBeam1.Text = gu11A6(i3).BeamTy
      txtTorp1.Text = gu11A6(i3).Tube
      txtFish1.Text = gu11A6(i3).Cargo
      txtCrew1.Text = gu11A6(i3).Crew
   End If
End Sub

Sub lstShips2_Click ()
   b$ = lstShips2.List(lstShips2.ListIndex)
   x = 0
   For i2 = Len(b$) To 1 Step -1
      s2$ = Mid$(b$, i2, 1)
      If x = 1 And s2$ <> "(" Then s3$ = s2$ + s3$
      If x = 1 And s2$ = "(" Then x = 2
      If s2$ = ")" Then x = 1
   Next i2
   i3 = Val(Trim(s3$))
   If i3 > 0 Then
      lblHull2.Caption = gu11A6(i3).Nm
      ya = i3
      y.Pic2 = gu11A6(i3).Pic
      txtBeam2.Text = gu11A6(i3).BeamTy
      txtTorp2.Text = gu11A6(i3).Tube
      txtFish2.Text = gu11A6(i3).Cargo
      txtCrew2.Text = gu11A6(i3).Crew
   End If
End Sub

Sub txtBBeamTech_Change ()
    Static aa As Integer
   If aa = 1 Then Exit Sub
   x = Val(txtBBeamTech.Text)
   If x > 100 Or x < 0 Then
      aa = 1
      x = 10
      txtBBeamTech.Text = "10"
      aa = 0
   End If
   bb = x
End Sub

Sub txtBDefense_Change ()
    Static ba As Integer
   If ba = 1 Then Exit Sub
   x = Val(txtBDefense.Text)
   If x > 900 Or x < 0 Then
      ba = 1
      x = 0
      txtBDefense.Text = "0"
      ba = 0
   End If
   db = x
End Sub

Sub txtBeam1_Change ()
    Static ca As Integer
   If ca = 1 Then Exit Sub
   x = Val(txtBeam1.Text)
   If x > 10 Then
      ca = 1
      txtBeam1.Text = "10"
      x = 10
      ca = 0
   End If
   y.BeamNo1 = x
End Sub

Sub txtBeam2_Change ()
    Static da As Integer
   If da = 1 Then Exit Sub
   x = Val(txtBeam2.Text)
   If x > 10 Then
      da = 1
      txtBeam2.Text = "10"
      x = 10
      da = 0
   End If
   y.BeamNo2 = x
End Sub

Sub txtBFighters_Change ()
    Static ea As Integer
   If ea = 1 Then Exit Sub
   x = Val(txtBFighters.Text)
   If x > 60 Or x < 0 Then
      ea = 1
      x = 60
      txtBFighters.Text = 60
      ea = 0
   End If
   cb = x
End Sub

Sub txtBonus1_Change ()
    Static fa As Integer
   If fa = 1 Then Exit Sub
   x = Val(txtBonus1.Text)
   If x > 300 Then
      fa = 1
      txtShield2.Text = "300"
      fa = 0
      x = 300
   End If
   za = x
End Sub

Sub txtCrew1_Change ()
    Static ga As Integer
   If ga = 1 Then Exit Sub
   b$ = Trim(txtCrew1.Text)
   If Len(b$) > 4 Then
      ga = 1
      txtCrew1.Text = "9000"
      b$ = "9000"
      ga = 0
   End If
   x = Val(b$)
   If x > 9000 Then
      ga = 1
      txtCrew1.Text = "9000"
      ga = 0
      x = 9000
   End If
   y.Crew1 = x
End Sub

Sub txtCrew2_Change ()
    Static ha As Integer
   If ha = 1 Then Exit Sub
   b$ = txtCrew2.Text
   If Len(b$) > 4 Then
      ha = 1
      b$ = "9000"
      txtCrew2.Text = b$
      ha = 0
   End If
   x = Val(b$)
   If x > 9000 Then
      ha = 1
      txtDamage1.Text = "9000"
      ha = 0
      x = 9000
   End If
   y.Crew2 = x
End Sub

Sub txtDamage1_Change ()
    Static ia As Integer
   If ia = 1 Then Exit Sub
   x = Val(txtDamage1.Text)
   If x > 150 Then
      ia = 1
      txtDamage1.Text = "150"
      ia = 0
      x = 150
   End If
   y.Damage1 = x
End Sub

Sub txtDamage2_Change ()
    Static ja As Integer
   If ja = 1 Then Exit Sub
   x = Val(txtDamage2.Text)
   If x > 150 Then
      ja = 1
      txtDamage2.Text = "150"
      ja = 0
      x = 150
   End If
   y.Damage2 = x
End Sub

Sub txtDefense_Change ()
    Static ka As Integer
   If ka = 1 Then Exit Sub
   x = Val(txtDefense.Text)
   If x > 900 Then
      ka = 1
      txtDefense.Text = "900"
      x = 900
      ka = 0
   End If
   ab = x
End Sub

Sub txtEngine1_Change ()
    Static la As Integer
   If la = 1 Then Exit Sub
   x = Val(txtEngine1.Text)
   If x < 1 Then
      la = 1
      txtEngine1.Text = "9"
      x = 9
      la = 0
   End If
   c = x
End Sub

Sub txtEngine1_KeyPress (KeyAscii As Integer)
   b$ = Chr$(KeyAscii)
   i2 = Val(b$)
   txtEngine1.Text = Trim(Str$(i2))
   KeyAscii = 0
End Sub

Sub txtEngine2_Change ()
    Static ma As Integer
   If ma = 1 Then Exit Sub
   x = Val(txtEngine2.Text)
   If x < 1 Then
      ma = 1
      txtEngine2.Text = "9"
      x = 9
      ma = 0
   End If
   wa = x
End Sub

Sub txtEngine2_KeyPress (KeyAscii As Integer)
   b$ = Chr$(KeyAscii)
   i2 = Val(b$)
   txtEngine2.Text = Trim(Str$(i2))
   KeyAscii = 0
End Sub

Sub txtFish1_Change ()
    Static na As Integer
   If na = 1 Then Exit Sub
   x = Val(txtFish1.Text)
   If x > 9000 Then
      na = 1
      txtFish1.Text = "9000"
      na = 0
      x = 9000
   End If
   y.Tube1 = x
End Sub

Sub txtFish2_Change ()
    Static oa As Integer
   If oa = 1 Then Exit Sub
   x = Val(txtFish2.Text)
   If x > 9000 Then
      oa = 1
      txtFish2.Text = "9000"
      oa = 0
      x = 9000
   End If
   y.Tube2 = x
End Sub

Sub txtPShield_Change ()
    Static pa As Integer
   If pa = 1 Then Exit Sub
   x = Val(txtPShield.Text)
   If x > 100 Or x < 0 Then
      pa = 1
      x = 100
      txtPShield.Text = "100"
      pa = 0
   End If
   eb = x
End Sub

Sub txtShield1_Change ()
    Static qa As Integer
   If qa = 1 Then Exit Sub
   x = Val(txtShield1.Text)
   If x > 100 Then
      qa = 1
      txtShield1.Text = "100"
      qa = 0
      x = 100
   End If
   y.Shield1 = x
End Sub

Sub txtShield2_Change ()
    Static ra As Integer
   If ra = 1 Then Exit Sub
   x = Val(txtShield2.Text)
   If x > 100 Then
      ra = 1
      txtShield2.Text = "100"
      ra = 0
      x = 100
   End If
   y.Shield2 = x
End Sub

Sub txtTorp1_Change ()
    Static sa As Integer
   If sa = 1 Then Exit Sub
   x = Val(txtTorp1.Text)
   If x > 10 Then
      sa = 1
      txtTorp1.Text = "10"
      x = 10
      sa = 0
   End If
   y.TorpNo1 = x
End Sub

Sub txtTorp2_Change ()
    Static ta As Integer
   If ta = 1 Then Exit Sub
   x = Val(txtTorp2.Text)
   If x > 10 Then
      ta = 1
      txtTorp2.Text = "10"
      x = 10
      ta = 0
   End If
   y.TorpNo2 = x
End Sub

' Sub PrepareSimFight - Prepare Sim Fight
Sub PrepareSimFight ()





































   If xa > 0 Then
      gu14FE.Alt = 1
      gu14FE.RndSeed = Int(Rnd * 100) + 1
      gu14FE.MagicNum = 50
      gu14FE.Pic1 = gu11A6(xa).Pic
      gu14FE.Mass1 = gu11A6(xa).Mass
      If za > 0 Then
         x = gu1176(c).Cost
         gu14FE.Mass1 = gu14FE.Mass1 + ((x / 100) * za)
      End If
      If gu14FE.Pic1 = 16 And c = 9 Then gu14FE.Pic1 = 30
      gu14FE.Nm1 = gu11A6(xa).Nm
      gu14FE.Nm2 = gu11A6(ya).Nm
      gu14FE.Damage1 = y.Damage1
      gu14FE.Damage2 = 0
      gu14FE.Crew1 = y.Crew1
      gu14FE.ID1 = 1
      gu14FE.ID2 = 2
      gu14FE.Race1 = y.Race1
      gu14FE.Race2 = y.Race2
      gu14FE.BeamTy1 = y.BeamTy1
      gu14FE.BeamNo1 = y.BeamNo1
      gu14FE.Bays1 = y.Bays1
      gu14FE.Torp1 = y.Torp1
      gu14FE.Tube1 = y.Tube1
      gu14FE.TorpNo1 = y.TorpNo1
      gu14FE.Shield1 = y.Shield1
      If gu14FE.Race1 = 1 Then
         i2 = 10 - (gu14FE.Damage1 \ 10)
         If i2 < 0 Then i2 = 0
         If gu14FE.Bays1 > i2 Then gu14FE.Bays1 = i2
         If gu14FE.TorpNo1 > i2 Then gu14FE.TorpNo1 = i2
         If gu14FE.BeamNo1 > i2 Then gu14FE.BeamNo1 = i2
      End If
      If gu14FE.Race1 = 1 Then
         If gu14FE.Bays1 > 0 Then gu14FE.Bays1 = gu14FE.Bays1 + 3
         gu14FE.Mass1 = gu14FE.Mass1 + 50
         gu14FE.Shield1 = gu14FE.Shield1 + 25
         If gu14FE.Shield1 > 100 Then gu14FE.Shield1 = 100
      End If
      If gu14FE.Crew1 > gu11A6(xa).Crew Then
         gu14FE.Crew1 = gu11A6(xa).Crew
      End If
      If gu14FE.Tube1 > gu11A6(xa).Cargo Then
         gu14FE.Tube1 = gu11A6(xa).Cargo
      End If
      If gu14FE.TorpNo1 > gu11A6(xa).Tube Then
         gu14FE.TorpNo1 = gu11A6(xa).Tube
      End If
      gu14FE.Bays1 = gu11A6(xa).Bays
      If gu14FE.Bays1 > 0 Or gu14FE.TorpNo1 = 0 Then
         gu14FE.TorpNo1 = 0
         gu14FE.Torp1 = 0
      End If
      gu14FE.TorpNo2 = 0
      gu14FE.Torp2 = 0
      If gu14FE.BeamNo1 > gu11A6(xa).BeamTy Then
         gu14FE.BeamNo1 = gu11A6(xa).BeamTy
      End If
      i3 = ab
      i4 = Sqr(i3 / 2)
      i5 = 0
      i6 = 0
      i7 = 0
      If bb > 10 Then bb = 10
      If bb < 1 Then bb = 1
      If chkStarBase.Value = True Then
         i5 = cb
         i6 = db
         If i4 < bb Then i4 = bb
      End If
      If i4 < 1 Then i4 = 1
      If i4 > 10 Then i4 = 10
      gu14FE.Bays2 = Sqr(i3)
      If i5 > 0 Then gu14FE.Bays2 = gu14FE.Bays2 + 5
      gu14FE.Tube2 = Sqr(i3) + i5
      gu14FE.Torp2 = 0
      gu14FE.TorpNo2 = 0
      gu14FE.Crew2 = gu14FE.Tube2
      i8 = i6 + i3
      gu14FE.BeamNo2 = Sqr(i8 / 3)
      gu14FE.BeamTy2 = i4
      If gu14FE.BeamNo2 > 10 Then gu14FE.BeamNo2 = 10
      If i4 > 10 Then i4 = 10
      gu14FE.Nm2 = "Sim Planet"
      gu14FE.Mass2 = 100 + i8
      gu14FE.ID2 = 2
      gu14FE.Pic2 = 1
      gu14FE.Shield2 = eb
      If ab = 0 Then gu14FE.Shield2 = 0
      frmSIM.Hide
      frmVCR.cmdShowBattle.Value = True
   End If
End Sub

' Sub RunSimVcrPlay - Run Sim Vcr Play
Sub RunSimVcrPlay ()


   If xa > 0 And ya > 0 Then
      gu14FE.Alt = 0
      gu14FE.RndSeed = Int(Rnd * 100) + 1
      gu14FE.MagicNum = 0
      gu14FE.Pic1 = gu11A6(xa).Pic
      gu14FE.Pic2 = gu11A6(ya).Pic
      gu14FE.Mass1 = gu11A6(xa).Mass
      gu14FE.Mass2 = gu11A6(ya).Mass
      If za > 0 Then
         x = gu1176(c).Cost
         gu14FE.Mass1 = gu14FE.Mass1 + ((x / 100) * za)
         x = gu1176(wa).Cost
         gu14FE.Mass2 = gu14FE.Mass2 + ((x / 100) * za)
      End If
      If gu14FE.Pic1 = 16 And c = 9 Then gu14FE.Pic1 = 30
      If gu14FE.Pic2 = 16 And wa = 9 Then gu14FE.Pic2 = 30
      gu14FE.Nm1 = gu11A6(xa).Nm
      gu14FE.Nm2 = gu11A6(ya).Nm
      gu14FE.Damage1 = y.Damage1
      gu14FE.Damage2 = y.Damage2
      gu14FE.Crew1 = y.Crew1
      gu14FE.Crew2 = y.Crew2
      gu14FE.ID1 = 1
      gu14FE.ID2 = 2
      gu14FE.Race1 = y.Race1
      gu14FE.Race2 = y.Race2
      gu14FE.BeamTy1 = y.BeamTy1
      gu14FE.BeamTy2 = y.BeamTy2
      gu14FE.BeamNo1 = y.BeamNo1
      gu14FE.BeamNo2 = y.BeamNo2
      gu14FE.Bays1 = y.Bays1
      gu14FE.Bays2 = y.Bays2
      gu14FE.Bays1 = gu11A6(xa).Bays
      gu14FE.Bays2 = gu11A6(ya).Bays
      gu14FE.Torp1 = y.Torp1
      gu14FE.Tube1 = y.Tube1
      gu14FE.Torp2 = y.Torp2
      gu14FE.Tube2 = y.Tube2
      gu14FE.TorpNo1 = y.TorpNo1
      gu14FE.TorpNo2 = y.TorpNo2
      gu14FE.Shield1 = y.Shield1
      gu14FE.Shield2 = y.Shield2
      If Rnd > .4 Then
         If gu14FE.Mass2 > 140 And gu14FE.Bays1 > 0 Then
            gu14FE.Mass2 = gu14FE.Mass2 + 360
         End If
      End If
      If Not (gu14FE.Race1 = 1) Then
         i2 = 10 - (gu14FE.Damage1 \ 10)
         If i2 < 0 Then i2 = 0
         If gu14FE.Bays1 > i2 Then gu14FE.Bays1 = i2
         If gu14FE.TorpNo1 > i2 Then gu14FE.TorpNo1 = i2
         If gu14FE.BeamNo1 > i2 Then gu14FE.BeamNo1 = i2
      End If
      If Not (gu14FE.Race2 = 1) Then
         i3 = 10 - (gu14FE.Damage2 \ 10)
         If i3 < 0 Then i3 = 0
         If gu14FE.Bays2 > i3 Then gu14FE.Bays2 = i3
         If gu14FE.TorpNo2 > i3 Then gu14FE.TorpNo2 = i3
         If gu14FE.BeamNo2 > i3 Then gu14FE.BeamNo2 = i3
      End If
      If gu14FE.Race1 = 1 Then
         If gu14FE.Bays1 > 0 Then gu14FE.Bays1 = gu14FE.Bays1 + 3
         gu14FE.Mass1 = gu14FE.Mass1 + 50
         gu14FE.Shield1 = gu14FE.Shield1 + 25
         If gu14FE.Shield1 > 100 Then gu14FE.Shield1 = 100
      End If
      If gu14FE.Race2 = 1 Then
         If gu14FE.Bays2 > 0 Then gu14FE.Bays2 = gu14FE.Bays2 + 3
         gu14FE.Mass2 = gu14FE.Mass2 + 50
         gu14FE.Shield2 = gu14FE.Shield2 + 25
         If gu14FE.Shield2 > 100 Then gu14FE.Shield2 = 100
      End If
      If gu14FE.Crew1 > gu11A6(xa).Crew Then
         gu14FE.Crew1 = gu11A6(xa).Crew
      End If
      If gu14FE.Crew2 > gu11A6(ya).Crew Then
         gu14FE.Crew2 = gu11A6(ya).Crew
      End If
      If gu14FE.Tube1 > gu11A6(xa).Cargo Then
         gu14FE.Tube1 = gu11A6(xa).Cargo
      End If
      If gu14FE.Tube2 > gu11A6(ya).Cargo Then
         gu14FE.Tube2 = gu11A6(ya).Cargo
      End If
      If gu14FE.TorpNo1 > gu11A6(xa).Tube Then
         gu14FE.TorpNo1 = gu11A6(xa).Tube
      End If
      If gu14FE.TorpNo2 > gu11A6(ya).Tube Then
         gu14FE.TorpNo2 = gu11A6(ya).Tube
      End If
      If gu14FE.Bays1 > 0 Or gu14FE.TorpNo1 = 0 Then
         gu14FE.TorpNo1 = 0
         gu14FE.Torp1 = 0
      End If
      If gu14FE.Bays2 > 0 Or gu14FE.TorpNo2 = 0 Then
         gu14FE.TorpNo2 = 0
         gu14FE.Torp2 = 0
      End If
      If gu14FE.BeamNo1 > gu11A6(xa).BeamTy Then
         gu14FE.BeamNo1 = gu11A6(xa).BeamTy
      End If
      If gu14FE.BeamNo2 > gu11A6(ya).BeamTy Then
         gu14FE.BeamNo2 = gu11A6(ya).BeamTy
      End If
      frmSIM.Hide
      frmVCR.cmdShowBattle.Value = True
   End If
End Sub

