VERSION 2.00
Begin Form frmMakeHull 
   BackColor       =   &H00C0C0C0&
   Caption         =   "Build Hull"
   ClientHeight    =   5595
   ClientLeft      =   60
   ClientTop       =   345
   ClientWidth     =   6885
   Height          =   6000
   Icon            =   MAKEHULL.FRX:0000
   KeyPreview      =   -1
   Left            =   0
   LinkTopic       =   "Form3"
   MaxButton       =   0
   MinButton       =   0
   ScaleMode       =   3
   Top             =   0
   Width           =   7005
   Begin SSCommand cmdClose 
      Height          =   480
      Left            =   5640
      Picture         =   MAKEHULL.FRX:0302
      TabIndex        =   57
      Top             =   5085
      Width           =   1215
   End
   Begin CommandButton cmdHelp 
      Caption         =   "&Help"
      Height          =   375
      Left            =   720
      TabIndex        =   22
      Top             =   5040
      Width           =   975
   End
   Begin CommandButton cmdBuild 
      Caption         =   "&Build This Hull"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Left            =   3360
      TabIndex        =   23
      Top             =   5160
      Width           =   1695
   End
   Begin Label lblCloak 
      Alignment       =   2
      BackColor       =   &H00FF0000&
      BorderStyle     =   1
      Caption         =   "Has Cloaking Device"
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   3360
      TabIndex        =   25
      Top             =   3570
      Width           =   2055
   End
   Begin Line Line1 
      BorderColor     =   &H00FF0000&
      BorderWidth     =   3
      X1              =   368
      X2              =   368
      Y1              =   248
      Y2              =   368
   End
   Begin Label lblEleM 
      BackStyle       =   0
      Height          =   255
      Left            =   4680
      TabIndex        =   56
      Top             =   4800
      Width           =   615
   End
   Begin Label lblEleT 
      BackStyle       =   0
      Height          =   255
      Left            =   4680
      TabIndex        =   55
      Top             =   4560
      Width           =   615
   End
   Begin Label lblEleD 
      BackStyle       =   0
      Height          =   255
      Left            =   4680
      TabIndex        =   54
      Top             =   4320
      Width           =   615
   End
   Begin Label lblCost 
      BackStyle       =   0
      Height          =   255
      Left            =   4680
      TabIndex        =   53
      Top             =   4080
      Width           =   615
   End
   Begin Label lblAux 
      BackStyle       =   0
      Height          =   255
      Left            =   4320
      TabIndex        =   52
      Top             =   3360
      Width           =   2415
   End
   Begin Label lblMain 
      BackStyle       =   0
      Height          =   255
      Left            =   4320
      TabIndex        =   51
      Top             =   3120
      Width           =   2415
   End
   Begin Label lblCargo 
      BackStyle       =   0
      Height          =   255
      Left            =   4800
      TabIndex        =   50
      Top             =   2400
      Width           =   1815
   End
   Begin Label lblFuel 
      BackStyle       =   0
      Height          =   255
      Left            =   4800
      TabIndex        =   49
      Top             =   2160
      Width           =   1815
   End
   Begin Label lblMass 
      BackStyle       =   0
      Height          =   255
      Left            =   4800
      TabIndex        =   48
      Top             =   1920
      Width           =   1815
   End
   Begin Label lblCHull 
      BackStyle       =   0
      Height          =   255
      Left            =   3240
      TabIndex        =   47
      Top             =   1680
      Width           =   3615
   End
   Begin Label lblStore 
      BackStyle       =   0
      Height          =   255
      Left            =   6120
      TabIndex        =   46
      Top             =   1200
      Width           =   615
   End
   Begin Label lblCrew 
      BackStyle       =   0
      Height          =   255
      Left            =   6120
      TabIndex        =   45
      Top             =   840
      Width           =   615
   End
   Begin Label lblEng 
      BackStyle       =   0
      Height          =   255
      Left            =   6120
      TabIndex        =   44
      Top             =   480
      Width           =   615
   End
   Begin Label lblTech 
      BackStyle       =   0
      Height          =   255
      Left            =   6240
      TabIndex        =   43
      Top             =   120
      Width           =   495
   End
   Begin Label lblPeleM 
      BackStyle       =   0
      Height          =   255
      Left            =   5640
      TabIndex        =   42
      Top             =   4800
      Width           =   1095
   End
   Begin Label lblPeleT 
      BackStyle       =   0
      Height          =   255
      Left            =   5640
      TabIndex        =   41
      Top             =   4560
      Width           =   1095
   End
   Begin Label lblPEleD 
      BackStyle       =   0
      Height          =   255
      Left            =   5640
      TabIndex        =   40
      Top             =   4320
      Width           =   1095
   End
   Begin Label lblPMC 
      BackStyle       =   0
      Height          =   255
      Left            =   5640
      TabIndex        =   39
      Top             =   4080
      Width           =   1095
   End
   Begin Label Label17 
      BackStyle       =   0
      Caption         =   "Planet"
      Height          =   255
      Left            =   5760
      TabIndex        =   38
      Top             =   3840
      Width           =   615
   End
   Begin Label Label16 
      BackStyle       =   0
      Caption         =   "Molybdenum:"
      Height          =   255
      Left            =   3360
      TabIndex        =   37
      Top             =   4800
      Width           =   1215
   End
   Begin Label Label15 
      BackStyle       =   0
      Caption         =   "Tritanium:"
      Height          =   255
      Left            =   3360
      TabIndex        =   36
      Top             =   4560
      Width           =   975
   End
   Begin Label Label14 
      BackStyle       =   0
      Caption         =   "Duranium:"
      Height          =   255
      Left            =   3360
      TabIndex        =   35
      Top             =   4320
      Width           =   975
   End
   Begin Label Label13 
      BackStyle       =   0
      Caption         =   "Cost:"
      Height          =   255
      Left            =   3360
      TabIndex        =   34
      Top             =   4080
      Width           =   495
   End
   Begin Label Label12 
      BackStyle       =   0
      Caption         =   "This Hull"
      Height          =   255
      Left            =   3360
      TabIndex        =   33
      Top             =   3840
      Width           =   855
   End
   Begin Label Label11 
      BackStyle       =   0
      Caption         =   "Aux:"
      Height          =   255
      Left            =   3240
      TabIndex        =   32
      Top             =   3360
      Width           =   855
   End
   Begin Label Label10 
      BackStyle       =   0
      Caption         =   "Main:"
      Height          =   255
      Left            =   3240
      TabIndex        =   31
      Top             =   3120
      Width           =   855
   End
   Begin Label Label9 
      BackStyle       =   0
      Caption         =   "Weapon Banks"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   255
      Left            =   4080
      TabIndex        =   30
      Top             =   2880
      Width           =   1455
   End
   Begin Label Label8 
      BackStyle       =   0
      Caption         =   "Max Cargo:"
      Height          =   255
      Left            =   3240
      TabIndex        =   29
      Top             =   2400
      Width           =   1095
   End
   Begin Label Label7 
      BackStyle       =   0
      Caption         =   "Max Fuel:"
      Height          =   255
      Left            =   3240
      TabIndex        =   28
      Top             =   2160
      Width           =   855
   End
   Begin Label Label6 
      BackStyle       =   0
      Caption         =   "Mass (empty):"
      Height          =   255
      Left            =   3240
      TabIndex        =   27
      Top             =   1920
      Width           =   1215
   End
   Begin Label Label5 
      BackStyle       =   0
      Caption         =   "In Storage:"
      Height          =   255
      Left            =   5040
      TabIndex        =   26
      Top             =   1200
      Width           =   975
   End
   Begin Label Label3 
      BackStyle       =   0
      Caption         =   "Crew:"
      Height          =   255
      Left            =   5040
      TabIndex        =   24
      Top             =   840
      Width           =   855
   End
   Begin Label Label2 
      BackStyle       =   0
      Caption         =   "Engines:"
      Height          =   255
      Left            =   5040
      TabIndex        =   20
      Top             =   480
      Width           =   735
   End
   Begin Label Label1 
      BackStyle       =   0
      Caption         =   "Tech Level:"
      Height          =   255
      Left            =   5040
      TabIndex        =   18
      Top             =   120
      Width           =   1215
   End
   Begin Image imgShip 
      Height          =   1455
      Left            =   3240
      Top             =   120
      Width           =   1695
   End
   Begin Label lblHull 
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
      Index           =   19
      Left            =   240
      TabIndex        =   19
      Top             =   4440
      Width           =   2895
   End
   Begin Label lblHull 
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
      Index           =   18
      Left            =   240
      TabIndex        =   17
      Top             =   4200
      Width           =   2895
   End
   Begin Label lblHull 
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
      Index           =   17
      Left            =   240
      TabIndex        =   16
      Top             =   3960
      Width           =   2895
   End
   Begin Label lblHull 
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
      Index           =   16
      Left            =   240
      TabIndex        =   15
      Top             =   3720
      Width           =   2895
   End
   Begin Label lblHull 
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
      Index           =   15
      Left            =   240
      TabIndex        =   14
      Top             =   3480
      Width           =   2895
   End
   Begin Label lblHull 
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
      Index           =   14
      Left            =   240
      TabIndex        =   13
      Top             =   3240
      Width           =   2895
   End
   Begin Label lblHull 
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
      Index           =   13
      Left            =   240
      TabIndex        =   12
      Top             =   3000
      Width           =   2895
   End
   Begin Label lblHull 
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
      Index           =   12
      Left            =   240
      TabIndex        =   11
      Top             =   2760
      Width           =   2895
   End
   Begin Label lblHull 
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
      Index           =   11
      Left            =   240
      TabIndex        =   10
      Top             =   2520
      Width           =   2895
   End
   Begin Label lblHull 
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
      Index           =   10
      Left            =   240
      TabIndex        =   9
      Top             =   2280
      Width           =   2895
   End
   Begin Label lblHull 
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
      Left            =   240
      TabIndex        =   8
      Top             =   2040
      Width           =   2895
   End
   Begin Label lblHull 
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
      Left            =   240
      TabIndex        =   7
      Top             =   1800
      Width           =   2895
   End
   Begin Label lblHull 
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
      Left            =   240
      TabIndex        =   6
      Top             =   1560
      Width           =   2895
   End
   Begin Label lblHull 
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
      Left            =   240
      TabIndex        =   5
      Top             =   1320
      Width           =   2895
   End
   Begin Label lblHull 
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
      Left            =   240
      TabIndex        =   4
      Top             =   1080
      Width           =   2895
   End
   Begin Label lblHull 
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
      Left            =   240
      TabIndex        =   3
      Top             =   840
      Width           =   2895
   End
   Begin Label lblHull 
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
      Left            =   240
      TabIndex        =   2
      Top             =   600
      Width           =   2895
   End
   Begin Label lblHull 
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
      Left            =   240
      TabIndex        =   1
      Top             =   360
      Width           =   2895
   End
   Begin Label lblHull 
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
      Left            =   240
      TabIndex        =   0
      Top             =   120
      Width           =   2895
   End
   Begin Label lblHull 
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
      Index           =   20
      Left            =   240
      TabIndex        =   21
      Top             =   4680
      Width           =   2895
   End
End
' --------------------------------------------------------------------------
' MAKEHULL.FRM - Starbase hull construction dialog
' --------------------------------------------------------------------------
DefInt A-Z
Dim x As Integer
Sub cmdBuild_Click ()
   y = giGa115C(x)
   If gu11A6(y).Dura <= guGaB44.Dura Then
      If gu11A6(y).Trit <= guGaB44.Trit Then
         If gu11A6(y).Moly <= guGaB44.Moly Then
            If gu11A6(y).Cost <= guGaB44.Mc Then
               guGaB44.Dura = guGaB44.Dura - gu11A6(y).Dura
               guGaB44.Trit = guGaB44.Trit - gu11A6(y).Trit
               guGaB44.Moly = guGaB44.Moly - gu11A6(y).Moly
               guGaB44.Mc = guGaB44.Mc - gu11A6(y).Cost
               guGaB44.H(x) = guGaB44.H(x) + 1
            End If
         End If
      End If
   End If
   ShowHul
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
   Unload frmMakeHull
End Sub

Sub cmdHelp_Click ()
   DoHp Building_of_Starship_Hulls
End Sub

Sub Form_KeyPress (KeyAscii As Integer)
   b$ = LCase(Chr$(KeyAscii))
   Select Case b$
      Case "b"
         cmdBuild = True
      Case "h"
         cmdHelp = True
      Case "g"
         cmdClose = True
   End Select
End Sub

Sub Form_Load ()
   frmMakeHull.Move frmMakeShip.Left, frmMakeShip.Top
   x = 1
   ShowHul
End Sub

Sub Form_Unload (Cancel As Integer)
   Set frmMakeHull = Nothing
End Sub

Sub lblHull_Click (Index As Integer)
   i2 = Index
   If giGa115C(i2) > 0 Then
      lblHull(x).BackColor = QBColor(0)
      x = i2
      lblHull(x).BackColor = QBColor(7)
      ShowHul
   End If
End Sub

' Sub ShowHul - Show Hul
Sub ShowHul ()
   y = giGa115C(x)
   If IsCloak(y) = 1 Then
      lblCloak.Visible = True
   Else
      lblCloak.Visible = False
   End If
   lblTech.Caption = Str(gu11A6(y).Tech)
   Select Case gu11A6(y).Engines
      Case 1
         b$ = "One"
      Case 2
         b$ = "Two"
      Case 3
         b$ = "Three"
      Case 4
         b$ = "Four"
      Case 5
         b$ = "Five"
      Case 6
         b$ = "Six"
      Case 7
         b$ = "Seven"
      Case 8
         b$ = "Eight"
      Case 9
         b$ = "Nine"
      Case 10
         b$ = "Ten"
   End Select
   lblEng.Caption = b$
   lblCrew.Caption = gu11A6(y).Crew
   lblStore.Caption = guGaB44.H(x)
   lblCHull.Caption = gu11A6(y).Nm
   lblMass.Caption = Str(gu11A6(y).Mass) + " kt"
   lblFuel.Caption = Str(gu11A6(y).Neut) + " kt"
   lblCargo.Caption = Str(gu11A6(y).Cargo) + " kt"
   lblCost.Caption = Str(gu11A6(y).Cost) + " mc"
   lblEleD.Caption = Str(gu11A6(y).Dura) + " kt"
   lblEleT.Caption = Str(gu11A6(y).Trit) + " kt"
   lblEleM.Caption = Str(gu11A6(y).Moly) + " kt"
   lblPMC.Caption = Str(guGaB44.Mc) + " mc"
   lblPEleD.Caption = Str(guGaB44.Dura) + " kt"
   lblPeleT.Caption = Str(guGaB44.Trit) + " kt"
   lblPeleM.Caption = Str(guGaB44.Moly) + " kt"
   i2 = gu11A6(y).BeamTy
   i3 = gu11A6(y).Tube
   i4 = gu11A6(y).Bays
   If i2 > 0 Then
      If i2 > 1 Then
         lblMain.Caption = Str(i2) + " beam weapons"
      Else
         lblMain.Caption = " 1 beam weapon"
      End If
   Else
      lblMain.Caption = " No main Weapon"
   End If
   If i3 > 0 Then
      If i3 > 1 Then
         lblAux.Caption = Str(i3) + " torp tubes"
      Else
         lblAux.Caption = " 1 torp tube"
      End If
   Else
       lblAux.Caption = " No aux weapon"
   End If
   If i4 > 0 Then
      If i4 > 1 Then
         lblAux.Caption = Str(i4) + " fighter bays"
      Else
         lblAux.Caption = " 1 fighter bay"
      End If
   End If
   i5 = 0
   For i6 = 1 To 20
      y = giGa115C(i6)
      If y > 0 Then
         lblHull(i6).Caption = Trim(gu11A6(y).Nm)
         If gu11A6(y).Tech > Base1.HTech Then
            lblHull(i6).ForeColor = QBColor(8)
         Else
            i7 = 0
            If gu11A6(y).Cost <= guGaB44.Mc Then
               If gu11A6(y).Dura <= guGaB44.Dura Then
                  If gu11A6(y).Trit <= guGaB44.Trit Then
                     If gu11A6(y).Moly <= guGaB44.Moly Then
                        i7 = 1
                        If x = i6 Then i5 = 1
                     End If
                  End If
               End If
            End If
            If i7 = 0 Then
               lblHull(i6).ForeColor = QBColor(12)
            Else
               lblHull(i6).ForeColor = QBColor(10)
            End If
         End If
      End If
   Next i6
   lblHull(x).BackColor = QBColor(7)
   If i5 = 0 Then
      cmdBuild.Enabled = False
   Else
      cmdBuild.Enabled = True
   End If
   s2$ = gsGa11F2 + "bmp\vpl" + LTrim$(Str(gu11A6(giGa115C(x)).Pic)) + ".BMP"
   If giG1B06 = False Then imgShip.Picture = LoadPicture(s2$)
End Sub

