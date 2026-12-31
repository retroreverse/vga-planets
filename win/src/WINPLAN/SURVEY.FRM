VERSION 2.00
Begin Form frmSurvey 
   BackColor       =   &H00000000&
   BorderStyle     =   3
   Caption         =   "Planetary Survey"
   ClientHeight    =   4290
   ClientLeft      =   60
   ClientTop       =   345
   ClientWidth     =   9315
   ClipControls    =   0
   Height          =   4695
   Icon            =   SURVEY.FRX:0000
   KeyPreview      =   -1
   Left            =   0
   LinkTopic       =   "Form1"
   MaxButton       =   0
   MinButton       =   0
   ScaleMode       =   3
   Top             =   0
   Width           =   9435
   Begin SSCommand cmdClose 
      Height          =   495
      Left            =   8400
      Picture         =   SURVEY.FRX:0302
      TabIndex        =   40
      Top             =   2880
      Width           =   855
   End
   Begin CommandButton cmdHelp 
      Caption         =   "&Help"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Left            =   8400
      TabIndex        =   39
      Top             =   2400
      Width           =   855
   End
   Begin CommandButton cmdRefresh 
      Caption         =   "Refresh"
      Enabled         =   0
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   6
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   255
      Left            =   5880
      TabIndex        =   11
      Top             =   2880
      Visible         =   0
      Width           =   255
   End
   Begin SpinButton Spin1 
      BorderColor     =   &H0000FF00&
      Height          =   735
      Left            =   1920
      Top             =   840
      Width           =   375
   End
   Begin PictureBox picM 
      AutoRedraw      =   -1
      AutoSize        =   -1
      BackColor       =   &H00000000&
      Height          =   1455
      Left            =   6240
      ScaleMode       =   3
      TabIndex        =   3
      Top             =   1680
      Width           =   1575
   End
   Begin PictureBox picT 
      AutoRedraw      =   -1
      AutoSize        =   -1
      BackColor       =   &H00000000&
      Height          =   1455
      Left            =   4200
      ScaleMode       =   3
      TabIndex        =   2
      Top             =   1680
      Width           =   1575
   End
   Begin PictureBox picD 
      AutoRedraw      =   -1
      AutoSize        =   -1
      BackColor       =   &H00000000&
      Height          =   1455
      Left            =   2160
      ScaleMode       =   3
      TabIndex        =   1
      Top             =   1680
      Width           =   1575
   End
   Begin PictureBox picN 
      AutoRedraw      =   -1
      AutoSize        =   -1
      BackColor       =   &H00000000&
      FillStyle       =   0
      Height          =   1455
      Left            =   120
      ScaleMode       =   3
      TabIndex        =   0
      Top             =   1680
      Width           =   1575
   End
   Begin Label lblFcode 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "MS Sans Serif"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H000000FF&
      Height          =   315
      Left            =   8040
      TabIndex        =   42
      Top             =   1920
      Width           =   1215
   End
   Begin Label Label2 
      BackColor       =   &H00000000&
      Caption         =   "Friendly Code"
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Left            =   8040
      TabIndex        =   41
      Top             =   1680
      Width           =   1350
   End
   Begin Label Label10 
      BackColor       =   &H00000000&
      Caption         =   "Surface"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   8.25
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Left            =   8280
      TabIndex        =   12
      Top             =   3960
      Width           =   975
   End
   Begin Label Label9 
      BackColor       =   &H00000000&
      Caption         =   "Density"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   8.25
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Left            =   8280
      TabIndex        =   13
      Top             =   3720
      Width           =   975
   End
   Begin Label Label8 
      BackColor       =   &H00000000&
      Caption         =   "In Ground"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   8.25
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Left            =   8280
      TabIndex        =   14
      Top             =   3480
      Width           =   975
   End
   Begin Image imgRace 
      Height          =   1455
      Left            =   4800
      Top             =   120
      Width           =   1575
   End
   Begin Image imgSUR 
      Height          =   1455
      Left            =   120
      Top             =   1680
      Visible         =   0
      Width           =   1575
   End
   Begin Label lblEleM 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   8.25
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   6240
      TabIndex        =   15
      Top             =   3960
      Width           =   1935
   End
   Begin Label lblEleD 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   8.25
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   2160
      TabIndex        =   38
      Top             =   3960
      Width           =   2055
   End
   Begin Label lblEleT 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   8.25
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   4200
      TabIndex        =   37
      Top             =   3960
      Width           =   2055
   End
   Begin Label lblEleN 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   8.25
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   120
      TabIndex        =   36
      Top             =   3960
      Width           =   2055
   End
   Begin Label lblCPop 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   8.25
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   3600
      TabIndex        =   35
      Top             =   1080
      Width           =   1095
   End
   Begin Label lblMine 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   8.25
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   3600
      TabIndex        =   34
      Top             =   1320
      Width           =   1095
   End
   Begin Label lblNGov 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   8.25
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   7680
      TabIndex        =   33
      Top             =   840
      Width           =   1575
   End
   Begin Label lblNRace 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   8.25
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   7680
      TabIndex        =   32
      Top             =   600
      Width           =   1575
   End
   Begin Label lblNPop 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   8.25
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   7680
      TabIndex        =   31
      Top             =   360
      Width           =   1575
   End
   Begin Label lblClimate 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   8.25
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H000000FF&
      Height          =   255
      Left            =   7680
      TabIndex        =   30
      Top             =   1320
      Width           =   1455
   End
   Begin Label Label1 
      BackColor       =   &H00000000&
      Caption         =   "Climate:"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   8.25
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FFFF&
      Height          =   255
      Left            =   6600
      TabIndex        =   29
      Top             =   1320
      Width           =   975
   End
   Begin Label lblID 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FFFF&
      Height          =   255
      Left            =   1920
      TabIndex        =   28
      Top             =   480
      Width           =   1455
   End
   Begin Label lblMassM 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   8.25
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   6240
      TabIndex        =   27
      Top             =   3720
      Width           =   1935
   End
   Begin Label lblMassT 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   8.25
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   4200
      TabIndex        =   26
      Top             =   3720
      Width           =   2055
   End
   Begin Label lblAmountM 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   8.25
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   6240
      TabIndex        =   25
      Top             =   3480
      Width           =   1935
   End
   Begin Label lblAmountT 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   8.25
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   4200
      TabIndex        =   24
      Top             =   3480
      Width           =   2055
   End
   Begin Label lblMassD 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   8.25
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   2160
      TabIndex        =   23
      Top             =   3720
      Width           =   2055
   End
   Begin Label lblMassN 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   8.25
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   120
      TabIndex        =   22
      Top             =   3720
      Width           =   2055
   End
   Begin Label lblAmountD 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   8.25
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   2160
      TabIndex        =   21
      Top             =   3480
      Width           =   2055
   End
   Begin Label lblAmountN 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   8.25
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   120
      TabIndex        =   20
      Top             =   3480
      Width           =   2055
   End
   Begin Label Label16 
      BackColor       =   &H00000000&
      Caption         =   "Molybdenum"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   8.25
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Left            =   6240
      TabIndex        =   19
      Top             =   3240
      Width           =   1935
   End
   Begin Label Label15 
      BackColor       =   &H00000000&
      Caption         =   "Tritanium"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   8.25
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Left            =   4200
      TabIndex        =   18
      Top             =   3240
      Width           =   1935
   End
   Begin Label Label14 
      BackColor       =   &H00000000&
      Caption         =   "Duranium"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   8.25
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Left            =   2160
      TabIndex        =   17
      Top             =   3240
      Width           =   1935
   End
   Begin Label Label13 
      BackColor       =   &H00000000&
      Caption         =   "Neutronium"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   8.25
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Left            =   120
      TabIndex        =   16
      Top             =   3240
      Width           =   1935
   End
   Begin Label Label7 
      BackColor       =   &H00000000&
      Caption         =   "Colonists:"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   8.25
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Left            =   2400
      TabIndex        =   10
      Top             =   1080
      Width           =   1095
   End
   Begin Label Label6 
      BackColor       =   &H00000000&
      Caption         =   "Mines:"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   8.25
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Left            =   2520
      TabIndex        =   9
      Top             =   1320
      Width           =   975
   End
   Begin Label Label5 
      BackColor       =   &H00000000&
      Caption         =   "Gov:"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   8.25
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Left            =   6840
      TabIndex        =   8
      Top             =   840
      Width           =   735
   End
   Begin Label Label4 
      BackColor       =   &H00000000&
      Caption         =   "Race:"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   8.25
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Left            =   6840
      TabIndex        =   7
      Top             =   600
      Width           =   735
   End
   Begin Label Label3 
      BackColor       =   &H00000000&
      Caption         =   "Population:"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   8.25
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Left            =   6480
      TabIndex        =   6
      Top             =   360
      Width           =   1095
   End
   Begin Label lblNativeLife 
      BackColor       =   &H00000000&
      Caption         =   "No Native Life"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   8.25
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00C0C000&
      Height          =   255
      Left            =   7680
      TabIndex        =   5
      Top             =   120
      Width           =   1335
   End
   Begin Image imgPlanet 
      Height          =   1455
      Left            =   120
      Top             =   120
      Width           =   1575
   End
   Begin Label lblPlanet 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FFFF&
      Height          =   255
      Left            =   1920
      TabIndex        =   4
      Top             =   120
      Width           =   2775
   End
End
' --------------------------------------------------------------------------
' SURVEY.FRM - Planetary survey and climate overview window
' --------------------------------------------------------------------------
DefInt A-Z
' Sub BuildSurvy - Build Survy
Sub BuildSurvy ()
  picN.Picture = imgSUR.Picture
  picD.Picture = imgSUR.Picture
  picT.Picture = imgSUR.Picture
  picM.Picture = imgSUR.Picture
End Sub

Sub cmdClose_Click ()
   Stat(9) = -1
   frmSurvey.Hide
   If Stat(7) = 1 Then gi1D92 = 1
End Sub

Sub cmdHelp_Click ()
   DoHp Planetary_Survey
End Sub

Sub cmdRefresh_Click ()
    Dim lV1 As Long
    Dim u48 As Long































































   sTe1$ = gsGa11F2 + "bmp\vpl" + LTrim$(Str(WrapCoordVal(giGa111A))) + ".BMP"
   RefreshPlanFm sTe1$, 1
   lblPlanet.Caption = SClip(giGa111A)
   lblPlanet.Refresh
   lblID.Caption = "ID " + Str(giGa111A)
   lblID.Refresh
   If Plan1.Native < 1 Then
      lblNPop.Visible = False
      lblNRace.Visible = False
      lblNGov.Visible = False
      Label3.Visible = False
      Label4.Visible = False
      Label5.Visible = False
      imgRace.Visible = False
      lblNativeLife.Caption = "No Native Life"
      SurveyLoadImage sTe1$, "x", 1
   Else
      lblNPop.Caption = ZFmt(Str(Plan1.Native) + "00")
      lblNRace.Caption = NativeRace(Plan1.NatRace)
      lblNGov.Caption = NtvGov(Plan1.Gov)
      lblNPop.Visible = True
      lblNRace.Visible = True
      lblNGov.Visible = True
      Label3.Visible = True
      Label4.Visible = True
      Label5.Visible = True
      imgRace.Visible = True
      lblNativeLife.Caption = "Native Life"
      Select Case Plan1.NatRace
         Case 1
            sT2$ = "nrhuman"
         Case 2
            sT2$ = "nrbov"
         Case 3
            sT2$ = "nrliz"
         Case 4
            sT2$ = "nrav"
         Case 5
            sT2$ = "nramor"
         Case 6
            sT2$ = "nrin"
         Case 7
            sT2$ = "nramph"
         Case 8
            sT2$ = "nrgymp"
         Case 9
            sT2$ = "nrsil"
      End Select
      sT3$ = gsGa11F2 + "bmp\" + sT2$ + ".bmp"
      SurveyLoadImage sTe1$, sT3$, 1
   End If
   lblMine.Caption = Str(Plan1.Mines)
   lblCPop.Caption = ZFmt(Str(Plan1.Clan) + "00")
   If Plan1.Clan = 0 Then lblCPop.Caption = "0"
   lblEleN.Caption = ZFmt(Str(Plan1.Neut)) + " kt"
   lblEleT.Caption = ZFmt(Str(Plan1.Trit)) + " kt"
   lblEleD.Caption = ZFmt(Str(Plan1.Dura)) + " kt"
   lblEleM.Caption = ZFmt(Str(Plan1.Moly)) + " kt"
   lblFcode.Caption = Plan1.FCode
   lblClimate.Caption = Str(100 - Plan1.Climate) + " deg"
   lV1 = Plan1.GNeu
   GoSub L_804
   lblAmountN.Caption = sT2$
   lV1 = Plan1.GDur
   GoSub L_804
   lblAmountD.Caption = sT2$
   lV1 = Plan1.GTri
   GoSub L_804
   lblAmountT.Caption = sT2$
   lV1 = Plan1.GMol
   GoSub L_804
   lblAmountM.Caption = sT2$
   lV1 = Plan1.DNeut
   GoSub L_978
   lblMassN.Caption = sT2$
   lV1 = Plan1.DDura
   GoSub L_978
   lblMassD.Caption = sT2$
   lV1 = Plan1.DTrit
   GoSub L_978
   lblMassT.Caption = sT2$
   lV1 = Plan1.DMoly
   GoSub L_978
   lblMassM.Caption = sT2$
   If Plan1.Race = gi10EA Then
      Spin1.Visible = True
   Else
      Spin1.Visible = False
   End If
   BuildSurvy
   GoSub L_af2
   Exit Sub

L_804:
   Select Case lV1
      Case Is < 1
         sT2$ = "None      "
      Case Is < 100
         sT2$ = "V. Rare   "
      Case Is < 600
         sT2$ = "Rare      "
      Case Is < 1200
         sT2$ = "Common    "
      Case Is < 5000
         sT2$ = "V. Common "
      Case Is >= 5000
         sT2$ = "Abundant  "
   End Select
   sT2$ = sT2$ + "(" + ZFmt(Str(lV1)) + " kt )"
Return

L_978:
   Select Case lV1
      Case Is < 1
         sT2$ = ""
      Case Is < 10
         sT2$ = "Very Scattered"
      Case Is < 30
         sT2$ = "Scattered     "
      Case Is < 40
         sT2$ = "Dispersed     "
      Case Is < 70
         sT2$ = "Concentrated  "
      Case Is >= 70
         sT2$ = "Large Masses  "
   End Select
   sT2$ = sT2$ + "(" + ZFmt(Str(lV1)) + "% )"
Return

L_af2:
   fV1! = Plan1.GNeu + Plan1.Neut
   If fV1! > 10000 Then fV1! = 10000
   If fV1! < 0 Then fV1! = 0
   fV1! = -1.52 + (fV1! / 10000) * 3.1415
   If fV1! >= 0 Then fV1! = fV1! - 6.33
   If fV1! < -6.28 Then fV1! = -6.28
   picN.FillColor = QBColor(12)
   picN.FillStyle = 7
   picN.Circle (55, 47), 43, QBColor(12), fV1!, -1.578
   fV1! = Plan1.Neut
   If fV1! > 10000 Then fV1! = 10000
   If fV1! < 0 Then fV1! = 0
   fV1! = -1.52 + (fV1! / 10000) * 3.1415
   If fV1! >= 0 Then fV1! = fV1! - 6.33
   If fV1! < -6.28 Then fV1! = -6.28
   picN.FillStyle = 0
   picN.Circle (55, 47), 43, QBColor(12), fV1!, -1.578
   fV1! = Plan1.DNeut
   If fV1! > 100 Then fV1! = 100
   If fV1! < 0 Then fV1! = 0
   fV1! = -1.52 + (fV1! / 100) * 3.1415
   If fV1! >= 0 Then fV1! = fV1! - 6.33
   If fV1! < -6.28 Then fV1! = -6.28
   picN.FillColor = QBColor(8)
   picN.Circle (55, 47), 18, QBColor(7), fV1!, -1.578
   fV1! = Plan1.GDur + Plan1.Dura
   If fV1! > 10000 Then fV1! = 10000
   If fV1! < 0 Then fV1! = 0
   fV1! = -1.52 + (fV1! / 10000) * 3.1415
   If fV1! >= 0 Then fV1! = fV1! - 6.33
   If fV1! < -6.28 Then fV1! = -6.28
   picD.FillColor = QBColor(14)
   picD.FillStyle = 7
   picD.Circle (55, 47), 43, QBColor(14), fV1!, -1.578
   fV1! = Plan1.Dura
   If fV1! > 10000 Then fV1! = 10000
   If fV1! < 0 Then fV1! = 0
   fV1! = -1.52 + (fV1! / 10000) * 3.1415
   If fV1! >= 0 Then fV1! = fV1! - 6.33
   If fV1! < -6.28 Then fV1! = -6.28
   picD.FillStyle = 0
   picD.Circle (55, 47), 43, QBColor(14), fV1!, -1.578
   fV1! = Plan1.DDura
   If fV1! > 100 Then fV1! = 100
   If fV1! < 0 Then fV1! = 0
   fV1! = -1.52 + (fV1! / 100) * 3.1415
   If fV1! >= 0 Then fV1! = fV1! - 6.33
   If fV1! < -6.28 Then fV1! = -6.28
   picD.FillColor = QBColor(8)
   picD.Circle (55, 47), 18, QBColor(7), fV1!, -1.578
   fV1! = Plan1.GTri + Plan1.Trit
   If fV1! > 10000 Then fV1! = 10000
   If fV1! < 0 Then fV1! = 0
   fV1! = -1.52 + (fV1! / 10000) * 3.1415
   If fV1! >= 0 Then fV1! = fV1! - 6.33
   If fV1! < -6.28 Then fV1! = -6.28
   picT.FillColor = QBColor(9)
   picT.FillStyle = 7
   picT.Circle (55, 47), 43, QBColor(9), fV1!, -1.578
   fV1! = Plan1.Trit
   If fV1! > 10000 Then fV1! = 10000
   If fV1! < 0 Then fV1! = 0
   fV1! = -1.52 + (fV1! / 10000) * 3.1415
   If fV1! >= 0 Then fV1! = fV1! - 6.33
   If fV1! < -6.28 Then fV1! = -6.28
   picT.FillStyle = 0
   picT.Circle (55, 47), 43, QBColor(9), fV1!, -1.578
   fV1! = Plan1.DTrit
   If fV1! > 100 Then fV1! = 100
   If fV1! < 0 Then fV1! = 0
   fV1! = -1.52 + (fV1! / 100) * 3.1415
   If fV1! >= 0 Then fV1! = fV1! - 6.33
   If fV1! < -6.28 Then fV1! = -6.28
   picT.FillColor = QBColor(8)
   picT.Circle (55, 47), 18, QBColor(7), fV1!, -1.578
   fV1! = Plan1.GMol + Plan1.Moly
   If fV1! > 10000 Then fV1! = 10000
   If fV1! < 0 Then fV1! = 0
   fV1! = -1.52 + (fV1! / 10000) * 3.1415
   If fV1! >= 0 Then fV1! = fV1! - 6.33
   If fV1! < -6.28 Then fV1! = -6.28
   picM.FillColor = QBColor(10)
   picM.FillStyle = 7
   picM.Circle (55, 47), 43, QBColor(10), fV1!, -1.578
   fV1! = Plan1.Moly
   If fV1! > 10000 Then fV1! = 10000
   If fV1! < 0 Then fV1! = 0
   fV1! = -1.52 + (fV1! / 10000) * 3.1415
   If fV1! >= 0 Then fV1! = fV1! - 6.33
   If fV1! < -6.28 Then fV1! = -6.28
   picM.FillStyle = 0
   picM.Circle (55, 47), 43, QBColor(10), fV1!, -1.578
   fV1! = Plan1.DMoly
   If fV1! > 100 Then fV1! = 100
   If fV1! < 0 Then fV1! = 0
   fV1! = -1.52 + (fV1! / 100) * 3.1415
   If fV1! >= 0 Then fV1! = fV1! - 6.33
   If fV1! < -6.28 Then fV1! = -6.28
   picM.FillColor = QBColor(8)
   picM.Circle (55, 47), 18, QBColor(7), fV1!, -1.578
Return
End Sub

Sub Form_Activate ()
   FormActive = 1
End Sub

Sub Form_KeyDown (KeyCode As Integer, Shift As Integer)


   If KeyCode = KEY_PAGEDOWN Then
      frmPlanet.vsbPlanet.Value = frmPlanet.vsbPlanet.Value - 1
   End If
   If KeyCode = KEY_PAGEUP Then
      frmPlanet.vsbPlanet.Value = frmPlanet.vsbPlanet.Value + 1
   End If
   If KeyCode = &H24 Then
     If frmRace.Visible = True Then frmRace.SetFocus
     If frmbutbar.Visible = True Then frmbutbar.SetFocus
   End If
   If KeyCode = &H1B Then
      cmdClose = True
   End If
End Sub

Sub Form_KeyPress (KeyAscii As Integer)
   sTe1$ = LCase(Chr$(KeyAscii))
   If sTe1$ = "h" Then cmdHelp = True
   If sTe1$ = "g" Then cmdClose = True
End Sub

Sub Form_Load ()
   sTe1$ = gsGa11F2 + "bmp\vpl38.bmp"
   imgSUR.Picture = LoadPicture(sTe1$)
   frmSurvey.Move Px(9), Py(9)
End Sub

Sub Form_Unload (Cancel As Integer)
   Stat(9) = 0
   Px(9) = Left
   Py(9) = Top
   Set frmSurvey = Nothing
End Sub

Sub Spin1_SpinDown ()
   frmPlanet.vsbPlanet.Value = frmPlanet.vsbPlanet.Value - 1
End Sub

Sub Spin1_SpinUp ()
   frmPlanet.vsbPlanet.Value = frmPlanet.vsbPlanet.Value + 1
End Sub

