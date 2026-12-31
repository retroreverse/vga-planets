VERSION 2.00
Begin Form frmMakeEng 
   BackColor       =   &H00C0C0C0&
   BorderStyle     =   3
   Caption         =   "Build Engines"
   ClientHeight    =   4275
   ClientLeft      =   75
   ClientTop       =   390
   ClientWidth     =   6780
   Height          =   4680
   Icon            =   MAKEENG.FRX:0000
   KeyPreview      =   -1
   Left            =   15
   LinkTopic       =   "Form3"
   MaxButton       =   0
   MinButton       =   0
   ScaleMode       =   3
   Top             =   45
   Width           =   6900
   Begin SSCommand cmdClose 
      Height          =   495
      Left            =   5640
      Picture         =   MAKEENG.FRX:0302
      TabIndex        =   47
      Top             =   3720
      Width           =   1095
   End
   Begin CommandButton cmdHelp 
      Caption         =   "&Help"
      Height          =   375
      Left            =   5640
      TabIndex        =   11
      Top             =   3120
      Width           =   1095
   End
   Begin CommandButton cmdBuild 
      Caption         =   "&Build Unit"
      Enabled         =   0
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   13.5
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   495
      Left            =   360
      TabIndex        =   10
      Top             =   3600
      Width           =   2055
   End
   Begin Gauge gagW 
      Autosize        =   -1
      BackColor       =   &H00808080&
      ForeColor       =   &H000000FF&
      Height          =   1815
      Index           =   9
      InnerBottom     =   5
      InnerLeft       =   5
      InnerRight      =   5
      InnerTop        =   5
      Left            =   6120
      Max             =   100
      NeedleWidth     =   20
      Picture         =   MAKEENG.FRX:050C
      Style           =   1
      TabIndex        =   29
      Top             =   360
      Width           =   255
   End
   Begin Gauge gagW 
      Autosize        =   -1
      BackColor       =   &H00808080&
      ForeColor       =   &H000000FF&
      Height          =   1815
      Index           =   8
      InnerBottom     =   5
      InnerLeft       =   5
      InnerRight      =   5
      InnerTop        =   5
      Left            =   5760
      Max             =   100
      NeedleWidth     =   20
      Picture         =   MAKEENG.FRX:0510
      Style           =   1
      TabIndex        =   28
      Top             =   360
      Width           =   255
   End
   Begin Gauge gagW 
      Autosize        =   -1
      BackColor       =   &H00808080&
      ForeColor       =   &H000000FF&
      Height          =   1815
      Index           =   7
      InnerBottom     =   5
      InnerLeft       =   5
      InnerRight      =   5
      InnerTop        =   5
      Left            =   5400
      Max             =   100
      NeedleWidth     =   20
      Picture         =   MAKEENG.FRX:0514
      Style           =   1
      TabIndex        =   27
      Top             =   360
      Width           =   255
   End
   Begin Gauge gagW 
      Autosize        =   -1
      BackColor       =   &H00808080&
      ForeColor       =   &H000000FF&
      Height          =   1815
      Index           =   6
      InnerBottom     =   5
      InnerLeft       =   5
      InnerRight      =   5
      InnerTop        =   5
      Left            =   5040
      Max             =   100
      NeedleWidth     =   20
      Picture         =   MAKEENG.FRX:0518
      Style           =   1
      TabIndex        =   26
      Top             =   360
      Width           =   255
   End
   Begin Gauge gagW 
      Autosize        =   -1
      BackColor       =   &H00808080&
      ForeColor       =   &H000000FF&
      Height          =   1815
      Index           =   5
      InnerBottom     =   5
      InnerLeft       =   5
      InnerRight      =   5
      InnerTop        =   5
      Left            =   4680
      Max             =   100
      NeedleWidth     =   20
      Picture         =   MAKEENG.FRX:051C
      Style           =   1
      TabIndex        =   25
      Top             =   360
      Width           =   255
   End
   Begin Gauge gagW 
      Autosize        =   -1
      BackColor       =   &H00808080&
      ForeColor       =   &H000000FF&
      Height          =   1815
      Index           =   4
      InnerBottom     =   5
      InnerLeft       =   5
      InnerRight      =   5
      InnerTop        =   5
      Left            =   4320
      Max             =   100
      NeedleWidth     =   20
      Picture         =   MAKEENG.FRX:0520
      Style           =   1
      TabIndex        =   24
      Top             =   360
      Width           =   255
   End
   Begin Gauge gagW 
      Autosize        =   -1
      BackColor       =   &H00808080&
      ForeColor       =   &H000000FF&
      Height          =   1815
      Index           =   3
      InnerBottom     =   5
      InnerLeft       =   5
      InnerRight      =   5
      InnerTop        =   5
      Left            =   3960
      Max             =   100
      NeedleWidth     =   20
      Picture         =   MAKEENG.FRX:0524
      Style           =   1
      TabIndex        =   23
      Top             =   360
      Width           =   255
   End
   Begin Gauge gagW 
      Autosize        =   -1
      BackColor       =   &H00808080&
      ForeColor       =   &H000000FF&
      Height          =   1815
      Index           =   2
      InnerBottom     =   5
      InnerLeft       =   5
      InnerRight      =   5
      InnerTop        =   5
      Left            =   3600
      Max             =   100
      NeedleWidth     =   20
      Picture         =   MAKEENG.FRX:0528
      Style           =   1
      TabIndex        =   22
      Top             =   360
      Width           =   255
   End
   Begin Gauge gagW 
      Autosize        =   -1
      BackColor       =   &H00808080&
      ForeColor       =   &H000000FF&
      Height          =   1815
      Index           =   1
      InnerBottom     =   5
      InnerLeft       =   5
      InnerRight      =   5
      InnerTop        =   5
      Left            =   3240
      Max             =   100
      NeedleWidth     =   20
      Picture         =   MAKEENG.FRX:052C
      Style           =   1
      TabIndex        =   21
      Top             =   360
      Width           =   255
   End
   Begin SSOption optE 
      Font3D          =   3
      ForeColor       =   &H00FF0000&
      Height          =   255
      Index           =   9
      Left            =   600
      TabIndex        =   9
      TabStop         =   0
      Top             =   3000
      Width           =   2055
   End
   Begin SSOption optE 
      Font3D          =   3
      ForeColor       =   &H00FF0000&
      Height          =   255
      Index           =   8
      Left            =   600
      TabIndex        =   8
      TabStop         =   0
      Top             =   2640
      Width           =   2055
   End
   Begin SSOption optE 
      Font3D          =   3
      ForeColor       =   &H00FF0000&
      Height          =   255
      Index           =   7
      Left            =   600
      TabIndex        =   7
      TabStop         =   0
      Top             =   2280
      Width           =   2175
   End
   Begin SSOption optE 
      Font3D          =   3
      ForeColor       =   &H00FF0000&
      Height          =   255
      Index           =   6
      Left            =   600
      TabIndex        =   6
      TabStop         =   0
      Top             =   1920
      Width           =   2175
   End
   Begin SSOption optE 
      Font3D          =   3
      ForeColor       =   &H00FF0000&
      Height          =   255
      Index           =   5
      Left            =   600
      TabIndex        =   5
      TabStop         =   0
      Top             =   1560
      Width           =   2175
   End
   Begin SSOption optE 
      Font3D          =   3
      ForeColor       =   &H00FF0000&
      Height          =   255
      Index           =   4
      Left            =   600
      TabIndex        =   4
      TabStop         =   0
      Top             =   1200
      Width           =   2175
   End
   Begin SSOption optE 
      Font3D          =   3
      ForeColor       =   &H00FF0000&
      Height          =   255
      Index           =   3
      Left            =   600
      TabIndex        =   3
      TabStop         =   0
      Top             =   840
      Width           =   2175
   End
   Begin SSOption optE 
      Font3D          =   3
      ForeColor       =   &H00FF0000&
      Height          =   255
      Index           =   2
      Left            =   600
      TabIndex        =   2
      TabStop         =   0
      Top             =   480
      Width           =   2175
   End
   Begin SSOption optE 
      Font3D          =   3
      ForeColor       =   &H00FF0000&
      Height          =   255
      Index           =   1
      Left            =   600
      TabIndex        =   1
      Top             =   120
      Width           =   2175
   End
   Begin Label lblEleM 
      Alignment       =   2
      BackColor       =   &H00000000&
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Left            =   3960
      TabIndex        =   36
      Top             =   3960
      Width           =   495
   End
   Begin Label lblEleT 
      Alignment       =   2
      BackColor       =   &H00000000&
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Left            =   3960
      TabIndex        =   37
      Top             =   3720
      Width           =   495
   End
   Begin Label lblEleD 
      Alignment       =   2
      BackColor       =   &H00000000&
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Left            =   3960
      TabIndex        =   38
      Top             =   3480
      Width           =   495
   End
   Begin Label lblCost 
      Alignment       =   2
      BackColor       =   &H00000000&
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Left            =   3960
      TabIndex        =   39
      Top             =   3240
      Width           =   495
   End
   Begin Label lblTech 
      Alignment       =   2
      BackColor       =   &H00000000&
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Left            =   3960
      TabIndex        =   46
      Top             =   2880
      Width           =   495
   End
   Begin Line Line3 
      BorderColor     =   &H0000FF00&
      BorderWidth     =   3
      X1              =   368
      X2              =   368
      Y1              =   288
      Y2              =   184
   End
   Begin Line Line2 
      BorderColor     =   &H0000FF00&
      BorderWidth     =   3
      X1              =   304
      X2              =   368
      Y1              =   184
      Y2              =   184
   End
   Begin Line Line1 
      BorderColor     =   &H0000FF00&
      BorderWidth     =   3
      X1              =   304
      X2              =   304
      Y1              =   184
      Y2              =   280
   End
   Begin Label Label17 
      BackStyle       =   0
      Caption         =   "Tech Level:"
      Height          =   255
      Left            =   2760
      TabIndex        =   45
      Top             =   2880
      Width           =   1215
   End
   Begin Label Label16 
      BackStyle       =   0
      Caption         =   "Planet"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   255
      Left            =   4680
      TabIndex        =   44
      Top             =   2880
      Width           =   615
   End
   Begin Label lblPeleM 
      Alignment       =   2
      BackColor       =   &H00000000&
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   4680
      TabIndex        =   43
      Top             =   3960
      Width           =   735
   End
   Begin Label lblPeleT 
      Alignment       =   2
      BackColor       =   &H00000000&
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   4680
      TabIndex        =   42
      Top             =   3720
      Width           =   735
   End
   Begin Label lblPeleD 
      Alignment       =   2
      BackColor       =   &H00000000&
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   4680
      TabIndex        =   41
      Top             =   3480
      Width           =   735
   End
   Begin Label lblPMC 
      Alignment       =   2
      BackColor       =   &H00000000&
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   4680
      TabIndex        =   40
      Top             =   3240
      Width           =   735
   End
   Begin Label Label6 
      BackStyle       =   0
      Caption         =   "Molybdenum:"
      Height          =   255
      Left            =   2760
      TabIndex        =   35
      Top             =   3960
      Width           =   1095
   End
   Begin Label Label5 
      BackStyle       =   0
      Caption         =   "Tritanium:"
      Height          =   255
      Left            =   2760
      TabIndex        =   34
      Top             =   3720
      Width           =   1095
   End
   Begin Label Label4 
      BackStyle       =   0
      Caption         =   "Duranium:"
      Height          =   255
      Left            =   2760
      TabIndex        =   33
      Top             =   3480
      Width           =   975
   End
   Begin Label Label3 
      BackStyle       =   0
      Caption         =   "Cost:"
      Height          =   255
      Left            =   2760
      TabIndex        =   32
      Top             =   3240
      Width           =   975
   End
   Begin Label lblName 
      Alignment       =   2
      BackColor       =   &H00000000&
      ForeColor       =   &H0000FFFF&
      Height          =   255
      Left            =   3000
      TabIndex        =   31
      Top             =   2400
      Width           =   3615
   End
   Begin Shape Shape1 
      BackColor       =   &H00000080&
      BorderColor     =   &H00FF0000&
      BorderWidth     =   4
      Height          =   2415
      Left            =   3000
      Top             =   0
      Width           =   3615
   End
   Begin Label Label11 
      BackStyle       =   0
      Caption         =   "   1     2     3      4      5     6      7      8     9"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00800000&
      Height          =   255
      Left            =   3240
      TabIndex        =   30
      Top             =   2160
      Width           =   3135
   End
   Begin Label lblN 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Index           =   9
      Left            =   120
      TabIndex        =   20
      Top             =   3000
      Width           =   375
   End
   Begin Label lblN 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Index           =   8
      Left            =   120
      TabIndex        =   19
      Top             =   2640
      Width           =   375
   End
   Begin Label lblN 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Index           =   7
      Left            =   120
      TabIndex        =   18
      Top             =   2280
      Width           =   375
   End
   Begin Label lblN 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Index           =   6
      Left            =   120
      TabIndex        =   17
      Top             =   1920
      Width           =   375
   End
   Begin Label lblN 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Index           =   5
      Left            =   120
      TabIndex        =   16
      Top             =   1560
      Width           =   375
   End
   Begin Label lblN 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Index           =   4
      Left            =   120
      TabIndex        =   15
      Top             =   1200
      Width           =   375
   End
   Begin Label lblN 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Index           =   3
      Left            =   120
      TabIndex        =   14
      Top             =   840
      Width           =   375
   End
   Begin Label lblN 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Index           =   2
      Left            =   120
      TabIndex        =   13
      Top             =   480
      Width           =   375
   End
   Begin Label lblN 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Index           =   1
      Left            =   120
      TabIndex        =   12
      Top             =   120
      Width           =   375
   End
   Begin Label Label1 
      BackStyle       =   0
      Caption         =   "Fuel Burn Rates Vs  Warp Speeds"
      Height          =   255
      Left            =   3600
      TabIndex        =   0
      Top             =   120
      Width           =   2775
   End
End
' --------------------------------------------------------------------------
' MAKEENG.FRM - Starbase engine construction dialog
' --------------------------------------------------------------------------
DefInt A-Z
Dim mi1A As Integer
Sub cmdBuild_Click ()
   i1 = 0
   If gu1176(mi1A).Dura > guGaB44.Dura Then i1 = 1
   If gu1176(mi1A).Trit > guGaB44.Trit Then i1 = 1
   If gu1176(mi1A).Moly > guGaB44.Moly Then i1 = 1
   If gu1176(mi1A).Cost > guGaB44.Mc Then i1 = 1
   If i1 = 0 Then
      guGaB44.Dura = guGaB44.Dura - gu1176(mi1A).Dura
      guGaB44.Trit = guGaB44.Trit - gu1176(mi1A).Trit
      guGaB44.Moly = guGaB44.Moly - gu1176(mi1A).Moly
      guGaB44.Mc = guGaB44.Mc - gu1176(mi1A).Cost
      guGaB44.E(mi1A) = guGaB44.E(mi1A) + 1
      lblN(mi1A).Caption = guGaB44.E(mi1A)
      lblPMC.Caption = guGaB44.Mc
      lblPeleD.Caption = guGaB44.Dura
      lblPeleT.Caption = guGaB44.Trit
      lblPeleM.Caption = guGaB44.Moly
   End If
   If Stat(1) = 1 Then
      frmPlanet.lblEleD = ZFmt(Str(guGaB44.Dura))
      frmPlanet.lblEleT = ZFmt(Str(guGaB44.Trit))
      frmPlanet.lblEleM = ZFmt(Str(guGaB44.Moly))
      frmPlanet.lblMoney = ZFmt(Str(guGaB44.Mc))
   End If
   frmSbase.cmdBuildTech = True
End Sub

Sub cmdClose_Click ()
   If Stat(7) = 1 Then gi1D92 = 1
   Unload frmMakeEng
End Sub

Sub cmdHelp_Click ()
   DoHp Starship_Engines
End Sub

Sub Form_KeyPress (KeyAscii As Integer)
   s1$ = LCase(Chr$(KeyAscii))
   Select Case s1$
      Case "b"
         cmdBuild = True
      Case "h"
         cmdHelp = True
      Case "g"
         cmdClose = True
   End Select
End Sub

Sub Form_Load ()
   frmMakeEng.Move frmMakeShip.Left, frmMakeShip.Top
   For i1 = 1 To 9
      optE(i1).Caption = " " + gu1176(i1).Nm
      lblN(i1).Caption = guGaB44.E(i1)
      If Base1.ETech < gu1176(i1).Tech Then
         optE(i1).Enabled = False
      Else
         optE(i1).Enabled = True
      End If
   Next i1
   optE(1).Value = True
   mi1A = 1
End Sub

Sub Form_Unload (Cancel As Integer)
   Set frmMakeEng = Nothing
End Sub

Sub optE_Click (Index As Integer, Value As Integer)
   mi1A = Index
   UpdateEng
End Sub

' Sub UpdateEng - Update Eng
Sub UpdateEng ()
   If mi1A = 0 Then Exit Sub
   lblN(mi1A).Caption = guGaB44.E(mi1A)
    Dim l1 As Long
   For i1 = 1 To 9
      l1 = gu1176(mi1A).Fl(i1)
      l1 = l1 / 500
      gagW(i1).Value = l1
   Next i1
   lblName.Caption = gu1176(mi1A).Nm
   lblTech.Caption = gu1176(mi1A).Tech
   lblCost.Caption = gu1176(mi1A).Cost
   lblEleD.Caption = gu1176(mi1A).Dura
   lblEleT.Caption = gu1176(mi1A).Trit
   lblEleM.Caption = gu1176(mi1A).Moly
   lblPeleD.Caption = guGaB44.Dura
   lblPeleT.Caption = guGaB44.Trit
   lblPeleM.Caption = guGaB44.Moly
   lblPMC.Caption = guGaB44.Mc
   i2 = 0
   If gu1176(mi1A).Dura > guGaB44.Dura Then i2 = 1
   If gu1176(mi1A).Trit > guGaB44.Trit Then i2 = 1
   If gu1176(mi1A).Moly > guGaB44.Moly Then i2 = 1
   If gu1176(mi1A).Cost > guGaB44.Mc Then i2 = 1
   If i2 = 0 Then
      cmdBuild.Enabled = True
   Else
      cmdBuild.Enabled = False
   End If
End Sub

