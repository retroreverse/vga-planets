VERSION 2.00
Begin Form frmMakeWeap 
   BackColor       =   &H00C0C0C0&
   BorderStyle     =   3
   Caption         =   "frmMakeWeap"
   ClientHeight    =   3855
   ClientLeft      =   60
   ClientTop       =   345
   ClientWidth     =   5820
   Height          =   4260
   Icon            =   MAKEWEAP.FRX:0000
   KeyPreview      =   -1
   Left            =   0
   LinkTopic       =   "frmMakeTube"
   MaxButton       =   0
   MinButton       =   0
   ScaleMode       =   3
   Top             =   0
   Width           =   5940
   Begin SSCommand cmdClose 
      Height          =   615
      Left            =   4920
      Picture         =   MAKEWEAP.FRX:0302
      TabIndex        =   42
      Top             =   3120
      Width           =   855
   End
   Begin CommandButton cmdHelp 
      Caption         =   "&Help"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Left            =   5160
      TabIndex        =   10
      Top             =   600
      Width           =   615
   End
   Begin CommandButton cmdBuild 
      Caption         =   "&Build Unit"
      Enabled         =   0
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   495
      Left            =   2880
      TabIndex        =   11
      Top             =   3240
      Width           =   1695
   End
   Begin SSOption optW 
      Font3D          =   3
      ForeColor       =   &H00FF0000&
      Height          =   255
      Index           =   10
      Left            =   720
      TabIndex        =   9
      Top             =   3360
      Width           =   1800
   End
   Begin SSOption optW 
      Font3D          =   3
      ForeColor       =   &H00FF0000&
      Height          =   255
      Index           =   9
      Left            =   720
      TabIndex        =   8
      Top             =   3000
      Width           =   1800
   End
   Begin SSOption optW 
      Font3D          =   3
      ForeColor       =   &H00FF0000&
      Height          =   255
      Index           =   8
      Left            =   720
      TabIndex        =   7
      Top             =   2640
      Width           =   1800
   End
   Begin SSOption optW 
      Font3D          =   3
      ForeColor       =   &H00FF0000&
      Height          =   255
      Index           =   7
      Left            =   720
      TabIndex        =   6
      Top             =   2280
      Width           =   1800
   End
   Begin SSOption optW 
      Font3D          =   3
      ForeColor       =   &H00FF0000&
      Height          =   255
      Index           =   6
      Left            =   720
      TabIndex        =   5
      Top             =   1920
      Width           =   1800
   End
   Begin SSOption optW 
      Font3D          =   3
      ForeColor       =   &H00FF0000&
      Height          =   255
      Index           =   5
      Left            =   720
      TabIndex        =   4
      Top             =   1560
      Width           =   1800
   End
   Begin SSOption optW 
      Font3D          =   3
      ForeColor       =   &H00FF0000&
      Height          =   255
      Index           =   4
      Left            =   720
      TabIndex        =   3
      Top             =   1200
      Width           =   1800
   End
   Begin SSOption optW 
      Font3D          =   3
      ForeColor       =   &H00FF0000&
      Height          =   255
      Index           =   3
      Left            =   720
      TabIndex        =   2
      Top             =   840
      Width           =   1800
   End
   Begin SSOption optW 
      Font3D          =   3
      ForeColor       =   &H00FF0000&
      Height          =   255
      Index           =   2
      Left            =   720
      TabIndex        =   1
      Top             =   480
      Width           =   1800
   End
   Begin SSOption optW 
      Font3D          =   3
      ForeColor       =   &H00FF0000&
      Height          =   255
      Index           =   1
      Left            =   720
      TabIndex        =   0
      Top             =   120
      Width           =   1800
   End
   Begin Line Line5 
      BorderColor     =   &H00008000&
      BorderWidth     =   2
      X1              =   336
      X2              =   384
      Y1              =   200
      Y2              =   200
   End
   Begin Line Line4 
      BorderColor     =   &H00008000&
      BorderWidth     =   2
      X1              =   384
      X2              =   336
      Y1              =   72
      Y2              =   72
   End
   Begin Line Line3 
      BorderColor     =   &H00008000&
      BorderWidth     =   2
      X1              =   336
      X2              =   336
      Y1              =   200
      Y2              =   72
   End
   Begin Label lblPeleM 
      Alignment       =   2
      BackColor       =   &H00000000&
      ForeColor       =   &H0000FFFF&
      Height          =   255
      Left            =   5160
      TabIndex        =   12
      Top             =   2640
      Width           =   615
   End
   Begin Label lblPeleT 
      Alignment       =   2
      BackColor       =   &H00000000&
      ForeColor       =   &H0000FFFF&
      Height          =   255
      Left            =   5160
      TabIndex        =   13
      Top             =   2280
      Width           =   615
   End
   Begin Label lblPeleD 
      Alignment       =   2
      BackColor       =   &H00000000&
      ForeColor       =   &H0000FFFF&
      Height          =   255
      Left            =   5160
      TabIndex        =   14
      Top             =   1920
      Width           =   615
   End
   Begin Label lblPMC 
      Alignment       =   2
      BackColor       =   &H00000000&
      ForeColor       =   &H0000FFFF&
      Height          =   255
      Left            =   5160
      TabIndex        =   15
      Top             =   1560
      Width           =   615
   End
   Begin Label Label11 
      BackStyle       =   0
      Caption         =   "Planet"
      Height          =   255
      Left            =   5160
      TabIndex        =   16
      Top             =   1200
      Width           =   615
   End
   Begin Line Line2 
      X1              =   0
      X2              =   176
      Y1              =   248
      Y2              =   248
   End
   Begin Line Line1 
      X1              =   176
      X2              =   176
      Y1              =   0
      Y2              =   248
   End
   Begin Label lblEleM 
      Alignment       =   2
      BackColor       =   &H00000000&
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Left            =   4200
      TabIndex        =   17
      Top             =   2640
      Width           =   735
   End
   Begin Label lblEleT 
      Alignment       =   2
      BackColor       =   &H00000000&
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Left            =   4200
      TabIndex        =   18
      Top             =   2280
      Width           =   735
   End
   Begin Label lblEleD 
      Alignment       =   2
      BackColor       =   &H00000000&
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Left            =   4200
      TabIndex        =   19
      Top             =   1920
      Width           =   735
   End
   Begin Label lblCost 
      Alignment       =   2
      BackColor       =   &H00000000&
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Left            =   4200
      TabIndex        =   20
      Top             =   1560
      Width           =   735
   End
   Begin Label lblTech 
      Alignment       =   2
      BackColor       =   &H00000000&
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Left            =   4200
      TabIndex        =   21
      Top             =   1200
      Width           =   735
   End
   Begin Label lblDestroy 
      Alignment       =   2
      BackColor       =   &H00000000&
      ForeColor       =   &H000000FF&
      Height          =   255
      Left            =   4200
      TabIndex        =   22
      Top             =   840
      Width           =   735
   End
   Begin Label lblKill 
      Alignment       =   2
      BackColor       =   &H00000000&
      ForeColor       =   &H000000FF&
      Height          =   255
      Left            =   4200
      TabIndex        =   41
      Top             =   480
      Width           =   735
   End
   Begin Label Label18 
      BackColor       =   &H00C0C0C0&
      Caption         =   "Molybdenum:"
      Height          =   255
      Left            =   2760
      TabIndex        =   40
      Top             =   2640
      Width           =   1095
   End
   Begin Label Label17 
      BackColor       =   &H00C0C0C0&
      Caption         =   "Tritanium:"
      Height          =   255
      Left            =   2760
      TabIndex        =   39
      Top             =   2280
      Width           =   1095
   End
   Begin Label Label16 
      BackColor       =   &H00C0C0C0&
      Caption         =   "Duranium:"
      Height          =   255
      Left            =   2760
      TabIndex        =   38
      Top             =   1920
      Width           =   1095
   End
   Begin Label Label15 
      BackColor       =   &H00C0C0C0&
      Caption         =   "Cost:"
      Height          =   255
      Left            =   2760
      TabIndex        =   37
      Top             =   1560
      Width           =   615
   End
   Begin Label Label14 
      BackColor       =   &H00C0C0C0&
      Caption         =   "Tech Level:"
      Height          =   255
      Left            =   2760
      TabIndex        =   36
      Top             =   1200
      Width           =   1215
   End
   Begin Label Label13 
      BackColor       =   &H00C0C0C0&
      Caption         =   "Destroy P.:"
      Height          =   255
      Left            =   2760
      TabIndex        =   35
      Top             =   840
      Width           =   1215
   End
   Begin Label Label12 
      BackColor       =   &H00C0C0C0&
      Caption         =   "Kill Power:"
      Height          =   255
      Left            =   2760
      TabIndex        =   34
      Top             =   480
      Width           =   1095
   End
   Begin Label lblName 
      Alignment       =   2
      BackColor       =   &H00000000&
      ForeColor       =   &H0000FFFF&
      Height          =   255
      Left            =   2760
      TabIndex        =   33
      Top             =   120
      Width           =   3015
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
      Index           =   10
      Left            =   120
      TabIndex        =   32
      Top             =   3360
      Width           =   495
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
      TabIndex        =   31
      Top             =   3000
      Width           =   495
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
      TabIndex        =   30
      Top             =   2640
      Width           =   495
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
      TabIndex        =   29
      Top             =   2280
      Width           =   495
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
      TabIndex        =   28
      Top             =   1920
      Width           =   495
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
      TabIndex        =   27
      Top             =   1560
      Width           =   495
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
      TabIndex        =   26
      Top             =   1200
      Width           =   495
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
      TabIndex        =   25
      Top             =   840
      Width           =   495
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
      TabIndex        =   24
      Top             =   480
      Width           =   495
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
      TabIndex        =   23
      Top             =   120
      Width           =   495
   End
End
' --------------------------------------------------------------------------
' MAKEWEAP.FRM - Starbase beam weapon construction dialog
' --------------------------------------------------------------------------
Dim mVarI1A As Integer
Dim mVarI01C As Integer
Sub cmdBuild_Click ()
   If mVarI01C = 0 Then Exit Sub
   If mVarI1A = 1 Then
      vIte1 = 0
      If gu11BE(mVarI01C).Cost > guGaB44.Mc Then vIte1 = 1
      If gu11BE(mVarI01C).Dura > guGaB44.Dura Then vIte1 = 1
      If gu11BE(mVarI01C).Trit > guGaB44.Trit Then vIte1 = 1
      If gu11BE(mVarI01C).Moly > guGaB44.Moly Then vIte1 = 1
   Else
      vIte1 = 0
      If gu118E(mVarI01C).TorpCost > guGaB44.Mc Then vIte1 = 1
      If gu118E(mVarI01C).Dura > guGaB44.Dura Then vIte1 = 1
      If gu118E(mVarI01C).Trit > guGaB44.Trit Then vIte1 = 1
      If gu118E(mVarI01C).Moly > guGaB44.Moly Then vIte1 = 1
   End If
   If vIte1 = 0 Then
      If mVarI1A = 1 Then
         guGaB44.B(mVarI01C) = guGaB44.B(mVarI01C) + 1
         guGaB44.Dura = guGaB44.Dura - gu11BE(mVarI01C).Dura
         guGaB44.Trit = guGaB44.Trit - gu11BE(mVarI01C).Trit
         guGaB44.Moly = guGaB44.Moly - gu11BE(mVarI01C).Moly
         guGaB44.Mc = guGaB44.Mc - gu11BE(mVarI01C).Cost
         ShowWeapon
      Else
         guGaB44.T(mVarI01C) = guGaB44.T(mVarI01C) + 1
         guGaB44.Dura = guGaB44.Dura - gu118E(mVarI01C).Dura
         guGaB44.Trit = guGaB44.Trit - gu118E(mVarI01C).Trit
         guGaB44.Moly = guGaB44.Moly - gu118E(mVarI01C).Moly
         guGaB44.Mc = guGaB44.Mc - gu118E(mVarI01C).TorpCost
         UpdSpecQty
      End If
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
   Unload frmMakeWeap
End Sub

Sub cmdHelp_Click ()
   DoHp Beam_Weapon_Construction
End Sub

Sub Form_Activate ()
   mVarI1A = 0
   If Ans = 1 Then mVarI1A = 1
End Sub

Sub Form_KeyPress (KeyAscii As Integer)
   sTex1$ = LCase(Chr$(KeyAscii))
   Select Case sTex1$
      Case "b"
         cmdBuild = True
      Case "h"
         cmdHelp = True
      Case "g"
         cmdClose = True
   End Select
End Sub

Sub Form_Load ()
   Top = frmMakeShip.Top
   frmMakeWeap.Move frmMakeShip.Left, frmMakeShip.Top
   mVarI1A = 0
   If Ans = 1 Then mVarI1A = 1
   If mVarI1A = 1 Then
      frmMakeWeap.Caption = "Build Beam Weapons"
      For vIte1 = 1 To 10
         lblN(vIte1).Caption = Str(guGaB44.B(vIte1))
         optW(vIte1).Caption = "  " + gu11BE(vIte1).Nm
         If Base1.BTech < gu11BE(vIte1).Tech Then
            optW(vIte1).Enabled = False
         Else
            optW(vIte1).Enabled = True
         End If
      Next vIte1
   Else
      frmMakeWeap.Caption = "Build Torpedo Tubes"
      For vIte1 = 1 To 10
         lblN(vIte1).Caption = Str(guGaB44.T(vIte1))
         optW(vIte1).Caption = "  " + gu118E(vIte1).Nm
         If Base1.TTech < gu118E(vIte1).Tech Then
            optW(vIte1).Enabled = False
         Else
            optW(vIte1).Enabled = True
         End If
      Next vIte1
   End If
   lblPeleD.Caption = guGaB44.Dura
   lblPeleT.Caption = guGaB44.Trit
   lblPeleM.Caption = guGaB44.Moly
   lblPMC.Caption = guGaB44.Mc
End Sub

Sub Form_Unload (Cancel As Integer)
   Set frmMakeWeap = Nothing
End Sub

Sub optW_Click (Index As Integer, Value As Integer)
   mVarI01C = Index
   If mVarI1A = 1 Then
      ShowWeapon
   Else
      UpdSpecQty
   End If
End Sub

' Sub ShowWeapon - Show Weapon
Sub ShowWeapon ()
   lblName.Caption = gu11BE(mVarI01C).Nm
   lblKill.Caption = gu11BE(mVarI01C).Kill
   lblDestroy.Caption = gu11BE(mVarI01C).Destr
   lblTech.Caption = gu11BE(mVarI01C).Tech
   lblCost.Caption = gu11BE(mVarI01C).Cost
   lblEleD.Caption = gu11BE(mVarI01C).Dura
   lblEleT.Caption = gu11BE(mVarI01C).Trit
   lblEleM.Caption = gu11BE(mVarI01C).Moly
   lblPMC.Caption = guGaB44.Mc
   lblPeleD.Caption = guGaB44.Dura
   lblPeleT.Caption = guGaB44.Trit
   lblPeleM.Caption = guGaB44.Moly
   lblN(mVarI01C).Caption = guGaB44.B(mVarI01C)
   vIte1 = 0
   If gu11BE(mVarI01C).Cost > guGaB44.Mc Then vIte1 = 1
   If gu11BE(mVarI01C).Dura > guGaB44.Dura Then vIte1 = 1
   If gu11BE(mVarI01C).Trit > guGaB44.Trit Then vIte1 = 1
   If gu11BE(mVarI01C).Moly > guGaB44.Moly Then vIte1 = 1
   If vIte1 = 1 Then
      cmdBuild.Enabled = False
   Else
      cmdBuild.Enabled = True
   End If
End Sub

' Sub UpdSpecQty - Upd Spec Qty
Sub UpdSpecQty ()
   lblName.Caption = gu118E(mVarI01C).Nm
   lblKill.Caption = gu118E(mVarI01C).Kill
   lblDestroy.Caption = gu118E(mVarI01C).Destr
   lblTech.Caption = gu118E(mVarI01C).Tech
   lblCost.Caption = gu118E(mVarI01C).TorpCost
   lblEleD.Caption = gu118E(mVarI01C).Dura
   lblEleT.Caption = gu118E(mVarI01C).Trit
   lblEleM.Caption = gu118E(mVarI01C).Moly
   lblPMC.Caption = guGaB44.Mc
   lblPeleD.Caption = guGaB44.Dura
   lblPeleT.Caption = guGaB44.Trit
   lblPeleM.Caption = guGaB44.Moly
   lblN(mVarI01C).Caption = guGaB44.T(mVarI01C)
   vIte1 = 0
   If gu118E(mVarI01C).TorpCost > guGaB44.Mc Then vIte1 = 1
   If gu118E(mVarI01C).Dura > guGaB44.Dura Then vIte1 = 1
   If gu118E(mVarI01C).Trit > guGaB44.Trit Then vIte1 = 1
   If gu118E(mVarI01C).Moly > guGaB44.Moly Then vIte1 = 1
   If vIte1 = 1 Then
      cmdBuild.Enabled = False
   Else
      cmdBuild.Enabled = True
   End If
End Sub

