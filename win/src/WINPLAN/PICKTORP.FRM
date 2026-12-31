VERSION 2.00
Begin Form frmPickTorp 
   BackColor       =   &H00404040&
   Caption         =   "Torpedo Tubes"
   ClientHeight    =   4260
   ClientLeft      =   60
   ClientTop       =   345
   ClientWidth     =   4485
   ControlBox      =   0
   Height          =   4665
   Icon            =   PICKTORP.FRX:0000
   KeyPreview      =   -1
   Left            =   0
   LinkTopic       =   "Form2"
   MaxButton       =   0
   MinButton       =   0
   ScaleMode       =   3
   Top             =   0
   Width           =   4605
   Begin CommandButton cmdBuild 
      Caption         =   "Build"
      Height          =   255
      Index           =   10
      Left            =   3360
      TabIndex        =   33
      Top             =   3360
      Width           =   975
   End
   Begin CommandButton cmdBuild 
      Caption         =   "Build"
      Height          =   255
      Index           =   1
      Left            =   3360
      TabIndex        =   32
      Top             =   120
      Width           =   975
   End
   Begin CommandButton cmdBuild 
      Caption         =   "Build"
      Height          =   255
      Index           =   2
      Left            =   3360
      TabIndex        =   31
      Top             =   480
      Width           =   975
   End
   Begin CommandButton cmdBuild 
      Caption         =   "Build"
      Height          =   255
      Index           =   3
      Left            =   3360
      TabIndex        =   30
      Top             =   840
      Width           =   975
   End
   Begin CommandButton cmdBuild 
      Caption         =   "Build"
      Height          =   255
      Index           =   4
      Left            =   3360
      TabIndex        =   29
      Top             =   1200
      Width           =   975
   End
   Begin CommandButton cmdBuild 
      Caption         =   "Build"
      Height          =   255
      Index           =   5
      Left            =   3360
      TabIndex        =   28
      Top             =   1560
      Width           =   975
   End
   Begin CommandButton cmdBuild 
      Caption         =   "Build"
      Height          =   255
      Index           =   6
      Left            =   3360
      TabIndex        =   27
      Top             =   1920
      Width           =   975
   End
   Begin CommandButton cmdBuild 
      Caption         =   "Build"
      Height          =   255
      Index           =   7
      Left            =   3360
      TabIndex        =   26
      Top             =   2280
      Width           =   975
   End
   Begin CommandButton cmdBuild 
      Caption         =   "Build"
      Height          =   255
      Index           =   8
      Left            =   3360
      TabIndex        =   25
      Top             =   2640
      Width           =   975
   End
   Begin CommandButton cmdBuild 
      Caption         =   "Build"
      Height          =   255
      Index           =   9
      Left            =   3360
      TabIndex        =   24
      Top             =   3000
      Width           =   975
   End
   Begin SSCommand cmdClose 
      Height          =   495
      Left            =   2400
      Picture         =   PICKTORP.FRX:0004
      TabIndex        =   23
      Top             =   3720
      Width           =   1935
   End
   Begin OptionButton optOne 
      BackColor       =   &H00808080&
      Caption         =   "Add &One"
      ForeColor       =   &H0000FFFF&
      Height          =   255
      Left            =   120
      TabIndex        =   11
      Top             =   3960
      Width           =   1095
   End
   Begin OptionButton optMax 
      BackColor       =   &H00808080&
      Caption         =   "Add &Max"
      ForeColor       =   &H0000FFFF&
      Height          =   255
      Left            =   120
      TabIndex        =   10
      Top             =   3720
      Width           =   1095
   End
   Begin CommandButton cmdTorp 
      Height          =   255
      Index           =   10
      Left            =   840
      TabIndex        =   9
      Top             =   3360
      Width           =   2415
   End
   Begin CommandButton cmdTorp 
      Height          =   255
      Index           =   9
      Left            =   840
      TabIndex        =   8
      Top             =   3000
      Width           =   2415
   End
   Begin CommandButton cmdTorp 
      Height          =   255
      Index           =   8
      Left            =   840
      TabIndex        =   7
      Top             =   2640
      Width           =   2415
   End
   Begin CommandButton cmdTorp 
      Height          =   255
      Index           =   7
      Left            =   840
      TabIndex        =   6
      Top             =   2280
      Width           =   2415
   End
   Begin CommandButton cmdTorp 
      Height          =   255
      Index           =   6
      Left            =   840
      TabIndex        =   5
      Top             =   1920
      Width           =   2415
   End
   Begin CommandButton cmdTorp 
      Height          =   255
      Index           =   5
      Left            =   840
      TabIndex        =   4
      Top             =   1560
      Width           =   2415
   End
   Begin CommandButton cmdTorp 
      Height          =   255
      Index           =   4
      Left            =   840
      TabIndex        =   3
      Top             =   1200
      Width           =   2415
   End
   Begin CommandButton cmdTorp 
      Height          =   255
      Index           =   3
      Left            =   840
      TabIndex        =   2
      Top             =   840
      Width           =   2415
   End
   Begin CommandButton cmdTorp 
      Height          =   255
      Index           =   2
      Left            =   840
      TabIndex        =   1
      Top             =   480
      Width           =   2415
   End
   Begin CommandButton cmdTorp 
      Height          =   255
      Index           =   1
      Left            =   840
      TabIndex        =   0
      Top             =   120
      Width           =   2415
   End
   Begin Label lblCount 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   375
      Left            =   1440
      TabIndex        =   22
      Top             =   3840
      Width           =   615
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
      TabIndex        =   21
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
      TabIndex        =   20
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
      TabIndex        =   19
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
      TabIndex        =   18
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
      TabIndex        =   17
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
      TabIndex        =   16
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
      TabIndex        =   15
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
      TabIndex        =   14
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
      TabIndex        =   13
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
      TabIndex        =   12
      Top             =   120
      Width           =   495
   End
End
' --------------------------------------------------------------------------
' PICKTORP.FRM - Torpedo launcher picker dialog
' --------------------------------------------------------------------------
Dim mVarI001A As Integer
Dim mVarI001C As Integer
Dim mVarI001E As Integer
Sub cmdBuild_Click (Index As Integer)
   vItem01 = Index
   If vItem01 = 0 Then Exit Sub
   vItem02 = 0
   If gu118E(vItem01).Tech > Base1.TTech Then vItem02 = 1
   If gu118E(vItem01).TorpCost > guGaB44.Mc Then vItem02 = 1
   If gu118E(vItem01).Dura > guGaB44.Dura Then vItem02 = 1
   If gu118E(vItem01).Trit > guGaB44.Trit Then vItem02 = 1
   If gu118E(vItem01).Moly > guGaB44.Moly Then vItem02 = 1
   If vItem02 = 0 Then
      Sig 13
      guGaB44.T(vItem01) = guGaB44.T(vItem01) + 1
      guGaB44.Dura = guGaB44.Dura - gu118E(vItem01).Dura
      guGaB44.Trit = guGaB44.Trit - gu118E(vItem01).Trit
      guGaB44.Moly = guGaB44.Moly - gu118E(vItem01).Moly
      guGaB44.Mc = guGaB44.Mc - gu118E(vItem01).TorpCost
   End If
   If Stat(1) = 1 Then
      frmPlanet.lblEleD = ZFmt(Str(guGaB44.Dura))
      frmPlanet.lblEleT = ZFmt(Str(guGaB44.Trit))
      frmPlanet.lblEleM = ZFmt(Str(guGaB44.Moly))
      frmPlanet.lblMoney = ZFmt(Str(guGaB44.Mc))
   End If
   frmSbase.cmdBuildTech = True
   lblN(vItem01).Caption = guGaB44.T(vItem01)
   UpdSpecQty
End Sub

Sub cmdClose_Click ()
   Ans = 0
   NumV = 0
   If mVarI001A > 0 And mVarI001C > 0 Then
      Ans = mVarI001A
      NumV = mVarI001C
   End If
   If Stat(7) = 1 Then gi1D92 = 1
   Unload frmPickTorp
End Sub

Sub cmdTorp_Click (Index As Integer)
   vItem01 = giGa115C(mVarI001E)
   vItem02 = gu11A6(vItem01).Tube
   If vItem02 > guGaB44.T(Index) Then vItem02 = guGaB44.T(Index)
   If mVarI001A <> Index Then mVarI001C = 0
   If optMax.Value = True Then
      mVarI001A = Index
      mVarI001C = vItem02
      Ans = Index
      NumV = vItem02
      frmPickTorp.Hide
   Else
      mVarI001A = Index
      If mVarI001C < vItem02 Then
         mVarI001C = mVarI001C + 1
         lblCount.Caption = mVarI001C
      End If
   End If
End Sub

Sub Form_KeyPress (KeyAscii As Integer)
   sText01$ = LCase(Chr$(KeyAscii))
   Select Case sText01$
      Case "m"
         optMax = True
      Case "o"
         optOne = True
      Case "g"
         cmdClose = True
   End Select
End Sub

Sub Form_Load ()
   mVarI001E = Ans
   mVarI001A = 0
   mVarI001C = 0
   optMax.Value = True
   Top = frmMakeShip.Top
   frmPickTorp.Move frmMakeShip.Left, frmMakeShip.Top
   For vItem01 = 1 To 10
      lblN(vItem01).Caption = guGaB44.T(vItem01)
      cmdTorp(vItem01).Caption = gu118E(vItem01).Nm
      If guGaB44.T(vItem01) = 0 Then
         cmdTorp(vItem01).Enabled = False
      Else
         cmdTorp(vItem01).Enabled = True
      End If
   Next vItem01
   UpdSpecQty
End Sub

Sub Form_Unload (Cancel As Integer)
   Set frmPickTorp = Nothing
End Sub

' Sub UpdSpecQty - Upd Spec Qty
Sub UpdSpecQty ()
   For vItem01 = 1 To 10
      If guGaB44.T(vItem01) = 0 Then
         cmdTorp(vItem01).Enabled = False
      Else
         cmdTorp(vItem01).Enabled = True
      End If
   Next vItem01
   For vItem01 = 1 To 10
      vItem02 = 0
      If gu118E(vItem01).Tech > Base1.TTech Then vItem02 = 1
      If gu118E(vItem01).TorpCost > guGaB44.Mc Then vItem02 = 1
      If gu118E(vItem01).Dura > guGaB44.Dura Then vItem02 = 1
      If gu118E(vItem01).Trit > guGaB44.Trit Then vItem02 = 1
      If gu118E(vItem01).Moly > guGaB44.Moly Then vItem02 = 1
      If vItem02 = 0 Then
         cmdBuild(vItem01).Enabled = True
      Else
         cmdBuild(vItem01).Enabled = False
      End If
   Next vItem01
End Sub

