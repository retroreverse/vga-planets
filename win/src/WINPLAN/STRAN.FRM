VERSION 2.00
Begin Form frmSTrans 
   BackColor       =   &H00404040&
   BorderStyle     =   3
   Caption         =   "Ship to Ship Transporter"
   ClientHeight    =   5655
   ClientLeft      =   60
   ClientTop       =   345
   ClientWidth     =   6120
   ClipControls    =   0
   ControlBox      =   0
   Height          =   6060
   Icon            =   STRAN.FRX:0000
   KeyPreview      =   -1
   Left            =   0
   LinkTopic       =   "Form1"
   MaxButton       =   0
   MinButton       =   0
   ScaleMode       =   3
   Top             =   0
   Width           =   6240
   Begin CommandButton cmdGrab 
      Height          =   375
      Left            =   5760
      TabIndex        =   30
      Top             =   4440
      Visible         =   0
      Width           =   375
   End
   Begin sivbLB cmdHelp 
      Alignment       =   1
      BackColor       =   &H00C0C0C0&
      BackgroundStyle =   1
      BorderEffect    =   1
      BorderStyle     =   1
      Caption         =   "?"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      LabelStyle      =   0
      Left            =   5400
      TabIndex        =   22
      Top             =   3720
      Width           =   495
      WordWrap        =   0
   End
   Begin Image cmdClose 
      BorderStyle     =   1
      Height          =   375
      Left            =   5280
      Picture         =   STRAN.FRX:0004
      Stretch         =   -1
      Top             =   5160
      Width           =   615
   End
   Begin Label Label1 
      Alignment       =   2
      BackColor       =   &H00808080&
      Caption         =   "Shift = 100 units"
      ForeColor       =   &H0000FF00&
      Height          =   225
      Left            =   120
      TabIndex        =   23
      Top             =   3960
      Width           =   1935
   End
   Begin Image imgBott 
      Height          =   765
      Left            =   840
      Picture         =   STRAN.FRX:020E
      Stretch         =   -1
      Top             =   3480
      Width           =   4350
   End
   Begin Shape shpBox 
      BorderColor     =   &H0000FF00&
      Height          =   330
      Left            =   120
      Top             =   480
      Width           =   5775
   End
   Begin Label lblFish 
      BackColor       =   &H00404040&
      BackStyle       =   0
      Caption         =   "Fighters"
      ForeColor       =   &H00000000&
      Height          =   255
      Left            =   2640
      TabIndex        =   6
      Top             =   3195
      Width           =   975
   End
   Begin Image ImgMain 
      Height          =   2985
      Left            =   840
      Picture         =   STRAN.FRX:408C
      Stretch         =   -1
      Top             =   480
      Width           =   4350
   End
   Begin Label lblF2 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H000000FF&
      Height          =   255
      Left            =   5280
      TabIndex        =   7
      Top             =   3180
      Width           =   615
   End
   Begin Label lblF1 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H000000FF&
      Height          =   255
      Left            =   120
      TabIndex        =   1
      Top             =   3180
      Width           =   615
   End
   Begin Label lblMaxCargo1 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   960
      TabIndex        =   2
      Top             =   5160
      Width           =   1095
   End
   Begin Label lblMaxFuel1 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   240
      TabIndex        =   3
      Top             =   4800
      Width           =   1815
   End
   Begin Label lblCargoRoom1 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   15
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H000000FF&
      Height          =   375
      Left            =   120
      TabIndex        =   4
      Top             =   4320
      Width           =   1935
   End
   Begin Label lblShip2 
      BackColor       =   &H00404040&
      ForeColor       =   &H0000FFFF&
      Height          =   255
      Left            =   3000
      TabIndex        =   5
      Top             =   120
      Width           =   2535
   End
   Begin Label lblMaxFuel2 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   3600
      TabIndex        =   29
      Top             =   4800
      Width           =   1815
   End
   Begin Label lblMaxCargo2 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   3600
      TabIndex        =   28
      Top             =   5160
      Width           =   1095
   End
   Begin Label lblCargoRoom2 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   15
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H000000FF&
      Height          =   375
      Left            =   3600
      TabIndex        =   27
      Top             =   4320
      Width           =   1935
   End
   Begin Label Label30 
      Alignment       =   2
      BackColor       =   &H00404040&
      Caption         =   "Max Fuel"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H000000FF&
      Height          =   255
      Left            =   2040
      TabIndex        =   26
      Top             =   4800
      Width           =   1455
   End
   Begin Label Label29 
      Alignment       =   2
      BackColor       =   &H00404040&
      Caption         =   "Max Cargo"
      ForeColor       =   &H000000FF&
      Height          =   255
      Left            =   2040
      TabIndex        =   25
      Top             =   5160
      Width           =   1575
   End
   Begin Label Label28 
      Alignment       =   2
      BackColor       =   &H00404040&
      Caption         =   "Room Left"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   375
      Left            =   2040
      TabIndex        =   24
      Top             =   4440
      Width           =   1575
   End
   Begin Label lblMC2 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H000000FF&
      Height          =   255
      Left            =   5280
      TabIndex        =   21
      Top             =   2805
      Width           =   615
   End
   Begin Label lblC2 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H000000FF&
      Height          =   255
      Left            =   5280
      TabIndex        =   20
      Top             =   2430
      Width           =   615
   End
   Begin Label lblS2 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H000000FF&
      Height          =   255
      Left            =   5280
      TabIndex        =   19
      Top             =   2055
      Width           =   615
   End
   Begin Label lblM2 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H000000FF&
      Height          =   255
      Left            =   5280
      TabIndex        =   18
      Top             =   1680
      Width           =   615
   End
   Begin Label lblT2 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H000000FF&
      Height          =   255
      Left            =   5280
      TabIndex        =   17
      Top             =   1275
      Width           =   615
   End
   Begin Label lblD2 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H000000FF&
      Height          =   255
      Left            =   5280
      TabIndex        =   16
      Top             =   900
      Width           =   615
   End
   Begin Label lblN2 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H000000FF&
      Height          =   255
      Left            =   5280
      TabIndex        =   15
      Top             =   480
      Width           =   615
   End
   Begin Label lblMC1 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H000000FF&
      Height          =   255
      Left            =   120
      TabIndex        =   14
      Top             =   2805
      Width           =   615
   End
   Begin Label lblC1 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H000000FF&
      Height          =   255
      Left            =   120
      TabIndex        =   13
      Top             =   2430
      Width           =   615
   End
   Begin Label lblS1 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H000000FF&
      Height          =   255
      Left            =   120
      TabIndex        =   12
      Top             =   2055
      Width           =   615
   End
   Begin Label lblM1 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H000000FF&
      Height          =   255
      Left            =   120
      TabIndex        =   11
      Top             =   1680
      Width           =   615
   End
   Begin Label lblT1 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H000000FF&
      Height          =   255
      Left            =   120
      TabIndex        =   10
      Top             =   1275
      Width           =   615
   End
   Begin Label lblD1 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H000000FF&
      Height          =   255
      Left            =   120
      TabIndex        =   9
      Top             =   900
      Width           =   615
   End
   Begin Label lblN1 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H000000FF&
      Height          =   255
      Left            =   120
      TabIndex        =   8
      Top             =   480
      Width           =   615
   End
   Begin Label lblShip1 
      BackColor       =   &H00404040&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FFFF&
      Height          =   255
      Left            =   120
      TabIndex        =   0
      Top             =   120
      Width           =   2535
   End
End
' --------------------------------------------------------------------------
' STRAN.FRM - Ship-to-ship cargo transfer dialog
' --------------------------------------------------------------------------
DefInt A-Z
Dim mi1A As Integer
Dim mi1C As Integer
Dim mVa1E As Integer
Dim mVa20 As Integer
Dim mi22 As Integer
Dim mVa24 As Integer
Dim mVa26 As Integer
Dim mVa28 As Integer
Dim mVa2A As Integer
Dim mVa2C As Integer
Dim mi2E As Integer
Dim mVa30 As Integer
Dim mVa32 As Integer
Dim mi34 As Integer
Dim mVa36 As Integer
' Sub AddCl - Add Cl
Sub AddCl (pAr1 As Integer)
   If mVa36 = 1 Then Exit Sub
   mVa36 = 1
   iV2 = Abs(pAr1)
   If pAr1 < 0 Then
      If iV2 > guDA4.Col Then iV2 = guDA4.Col
      iV3 = mVa32 - mVa24 - mVa26 - mVa28 - mVa2A - mVa2C - mVa30
      If iV2 > iV3 Then iV2 = iV3
      guDA4.Col = guDA4.Col - iV2
      mVa2C = mVa2C + iV2
   End If
   If pAr1 > 0 Then
      If iV2 > mVa2C Then iV2 = mVa2C
      iV3 = CargoRoom()
      If iV2 > iV3 Then iV2 = iV3
      mVa2C = mVa2C - iV2
      guDA4.Col = guDA4.Col + iV2
   End If
   lblC1.Caption = ZFmt(Str(guDA4.Col))
   lblC2.Caption = ZFmt(Str(mVa2C))
   lblCargoRoom1.Caption = ZFmt(Str(CargoRoom()))
   iV3 = mVa32 - mVa24 - mVa26 - mVa28 - mVa2A - mVa2C - mVa30
   If mVa20 = 1 Then lblCargoRoom2.Caption = iV3
   frmShip.lblEleC.Caption = ZFmt(Str(guDA4.Col)) + " clans"
   DoEvents
   mVa36 = 0
End Sub

' Sub AddDu - Add Du
Sub AddDu (pAr1 As Integer)
   If mVa36 = 1 Then Exit Sub
   mVa36 = 1
   iV2 = Abs(pAr1)
   If pAr1 < 0 Then
      If iV2 > guDA4.Dura Then iV2 = guDA4.Dura
      iV3 = mVa32 - mVa24 - mVa26 - mVa28 - mVa2A - mVa2C - mVa30
      If iV2 > iV3 Then iV2 = iV3
      guDA4.Dura = guDA4.Dura - iV2
      mVa24 = mVa24 + iV2
   End If
   If pAr1 > 0 Then
      If iV2 > mVa24 Then iV2 = mVa24
      iV3 = CargoRoom()
      If iV2 > iV3 Then iV2 = iV3
      mVa24 = mVa24 - iV2
      guDA4.Dura = guDA4.Dura + iV2
   End If
   lblD1.Caption = ZFmt(Str(guDA4.Dura))
   lblD2.Caption = ZFmt(Str(mVa24))
   lblCargoRoom1.Caption = ZFmt(Str(CargoRoom()))
   iV3 = mVa32 - mVa24 - mVa26 - mVa28 - mVa2A - mVa2C - mVa30
   If mVa20 = 1 Then lblCargoRoom2.Caption = iV3
   frmShip.lblEleD.Caption = ZFmt(Str(guDA4.Dura)) + " kt"
   DoEvents
   mVa36 = 0
End Sub

' Sub AddFg - Add Fg
Sub AddFg (pAr1 As Integer)
   If mVa1E = 0 Then Exit Sub
   If mVa20 <> 1 Then Exit Sub
   If mVa36 = 1 Then Exit Sub
   mVa36 = 1
   iV2 = Abs(pAr1)
   If pAr1 < 0 Then
      If iV2 > guDA4.Tube Then iV2 = guDA4.Tube
      iV3 = mVa32 - mVa24 - mVa26 - mVa28 - mVa2A - mVa2C - mVa30
      If iV2 > iV3 Then iV2 = iV3
      guDA4.Tube = guDA4.Tube - iV2
      mVa30 = mVa30 + iV2
   End If
   If pAr1 > 0 Then
      If iV2 > mVa30 Then iV2 = mVa30
      iV3 = CargoRoom()
      If iV2 > iV3 Then iV2 = iV3
      mVa30 = mVa30 - iV2
      guDA4.Tube = guDA4.Tube + iV2
   End If
   lblF1.Caption = ZFmt(Str(guDA4.Tube))
   lblF2.Caption = ZFmt(Str(mVa30))
   lblCargoRoom1.Caption = ZFmt(Str(CargoRoom()))
   iV3 = mVa32 - mVa24 - mVa26 - mVa28 - mVa2A - mVa2C - mVa30
   lblCargoRoom2.Caption = iV3
   frmShip.lblFish.Caption = ZFmt(Str(guDA4.Tube))
   DoEvents
   mVa36 = 0
End Sub

' Sub AddMo - Add Mo
Sub AddMo (pAr1 As Integer)
   If mVa36 = 1 Then Exit Sub
   mVa36 = 1
   iV2 = Abs(pAr1)
   If pAr1 < 0 Then
      If iV2 > guDA4.Moly Then iV2 = guDA4.Moly
      iV3 = mVa32 - mVa24 - mVa26 - mVa28 - mVa2A - mVa2C - mVa30
      If iV2 > iV3 Then iV2 = iV3
      guDA4.Moly = guDA4.Moly - iV2
      mVa28 = mVa28 + iV2
   End If
   If pAr1 > 0 Then
      If iV2 > mVa28 Then iV2 = mVa28
      iV3 = CargoRoom()
      If iV2 > iV3 Then iV2 = iV3
      mVa28 = mVa28 - iV2
      guDA4.Moly = guDA4.Moly + iV2
   End If
   lblM1.Caption = ZFmt(Str(guDA4.Moly))
   lblM2.Caption = ZFmt(Str(mVa28))
   lblCargoRoom1.Caption = ZFmt(Str(CargoRoom()))
   iV3 = mVa32 - mVa24 - mVa26 - mVa28 - mVa2A - mVa2C - mVa30
   If mVa20 = 1 Then lblCargoRoom2.Caption = iV3
   frmShip.lblEleM.Caption = ZFmt(Str(guDA4.Moly)) + " kt"
   DoEvents
   mVa36 = 0
End Sub

' Sub AddNeu - Add Neu
Sub AddNeu (pAr1 As Integer)
   If mVa36 = 1 Then Exit Sub
   mVa36 = 1
   If mVa20 <> 1 Then Exit Sub
   iV2 = Abs(pAr1)
   If pAr1 < 0 Then
      If iV2 > guDA4.Cash Then iV2 = guDA4.Cash
      iV3 = 10000 - mi2E
      If iV2 > iV3 Then iV2 = iV3
      guDA4.Cash = guDA4.Cash - iV2
      mi2E = mi2E + iV2
   End If
   If pAr1 > 0 Then
      If iV2 > mi2E Then iV2 = mi2E
      iV3 = 10000 - guDA4.Cash
      If iV2 > iV3 Then iV2 = iV3
      mi2E = mi2E - iV2
      guDA4.Cash = guDA4.Cash + iV2
   End If
   lblMC1.Caption = ZFmt(Str(guDA4.Cash))
   lblMC2.Caption = ZFmt(Str(mi2E))
   frmShip.lblCash.Caption = ZFmt(Str(guDA4.Cash))
   DoEvents
   mVa36 = 0
End Sub

' Sub AddSu - Add Su
Sub AddSu (pAr1 As Integer)
   If mVa36 = 1 Then Exit Sub
   mVa36 = 1
   iV2 = Abs(pAr1)
   If pAr1 < 0 Then
      If iV2 > guDA4.Neut Then iV2 = guDA4.Neut
      iV3 = mi34 - mi22
      If iV2 > iV3 Then iV2 = iV3
      guDA4.Neut = guDA4.Neut - iV2
      mi22 = mi22 + iV2
   End If
   If pAr1 > 0 Then
      If iV2 > mi22 Then iV2 = mi22
      iV3 = guGaE80.Neut - guDA4.Neut
      If iV2 > iV3 Then iV2 = iV3
      mi22 = mi22 - iV2
      guDA4.Neut = guDA4.Neut + iV2
   End If
   lblN1.Caption = ZFmt(Str(guDA4.Neut))
   lblN2.Caption = ZFmt(Str(mi22))
   frmShip.lblEleN.Caption = ZFmt(Str(guDA4.Neut))
   DoEvents
   mVa36 = 0
End Sub

' Sub AddTr - Add Tr
Sub AddTr (pAr1 As Integer)
   If mVa36 = 1 Then Exit Sub
   mVa36 = 1
   iV2 = Abs(pAr1)
   If pAr1 < 0 Then
      If iV2 > guDA4.Supp Then iV2 = guDA4.Supp
      iV3 = mVa32 - mVa24 - mVa26 - mVa28 - mVa2A - mVa2C - mVa30
      If iV2 > iV3 Then iV2 = iV3
      guDA4.Supp = guDA4.Supp - iV2
      mVa2A = mVa2A + iV2
   End If
   If pAr1 > 0 Then
      If iV2 > mVa2A Then iV2 = mVa2A
      iV3 = CargoRoom()
      If iV2 > iV3 Then iV2 = iV3
      mVa2A = mVa2A - iV2
      guDA4.Supp = guDA4.Supp + iV2
   End If
   lblS1.Caption = ZFmt(Str(guDA4.Supp))
   lblS2.Caption = ZFmt(Str(mVa2A))
   lblCargoRoom1.Caption = ZFmt(Str(CargoRoom()))
   iV3 = mVa32 - mVa24 - mVa26 - mVa28 - mVa2A - mVa2C - mVa30
   If mVa20 = 1 Then lblCargoRoom2.Caption = iV3
   frmShip.lblEleS.Caption = ZFmt(Str(guDA4.Supp)) + " kt"
   DoEvents
   mVa36 = 0
End Sub

' Sub Apply - Apply
Sub Apply (pAr1 As Integer)
   If mVa36 = 1 Then Exit Sub
   mVa36 = 1
   iV2 = Abs(pAr1)
   If pAr1 < 0 Then
      If iV2 > guDA4.Trit Then iV2 = guDA4.Trit
      iV3 = mVa32 - mVa24 - mVa26 - mVa28 - mVa2A - mVa2C - mVa30
      If iV2 > iV3 Then iV2 = iV3
      guDA4.Trit = guDA4.Trit - iV2
      mVa26 = mVa26 + iV2
   End If
   If pAr1 > 0 Then
      If iV2 > mVa26 Then iV2 = mVa26
      iV3 = CargoRoom()
      If iV2 > iV3 Then iV2 = iV3
      mVa26 = mVa26 - iV2
      guDA4.Trit = guDA4.Trit + iV2
   End If
   lblT1.Caption = ZFmt(Str(guDA4.Trit))
   lblT2.Caption = ZFmt(Str(mVa26))
   lblCargoRoom1.Caption = ZFmt(Str(CargoRoom()))
   iV3 = mVa32 - mVa24 - mVa26 - mVa28 - mVa2A - mVa2C - mVa30
   If mVa20 = 1 Then lblCargoRoom2.Caption = iV3
   frmShip.lblEleT.Caption = ZFmt(Str(guDA4.Trit)) + " kt"
   DoEvents
   mVa36 = 0
End Sub

' Sub CheckXferL - Check Xfer L
Sub CheckXferL ()




   If giGa1118 > 0 Then
      If giGa10EC(giGa1118) > 0 Then
         ErrGhost giGa10EC(giGa1118)
         UpdSbaseDat2 giGa1118
      End If
   End If
   If mVa20 = 1 Then
      i1 = giGa1118
      giGa1118 = mi1A
      ReadSurf giGa10EC(giGa1118)
      PrefReadData giGa1118
      guDA4.Neut = mi22
      guDA4.Dura = mVa24
      guDA4.Trit = mVa26
      guDA4.Moly = mVa28
      guDA4.Supp = mVa2A
      guDA4.Col = mVa2C
      guDA4.Cash = mi2E
      guDA4.Tube = mVa30
      ErrGhost giGa10EC(giGa1118)
      UpdSbaseDat2 giGa1118
      giGa1118 = i1
      ReadSurf giGa10EC(giGa1118)
      PrefReadData giGa1118
      If giGa1118 = mi1A Then
         If Stat(5) = 1 Then WShowShip
      End If
   End If
   If mVa20 = 2 Then
      guDA4.XferNe = mi22
      guDA4.XferTr = mVa26
      guDA4.XferDu = mVa24
      guDA4.XferMo = mVa28
      guDA4.XferCo = mVa2C
      guDA4.XferSu = mVa2A
      guDA4.TransShipID = mi1A
   End If
   If mVa20 = 3 Then
      guDA4.UNe = mi22
      guDA4.UTr = mVa26
      guDA4.UDu = mVa24
      guDA4.UMo = mVa28
      guDA4.UClan = mVa2C
      guDA4.USu = mVa2A
      guDA4.UnloadID = mi1C
   End If
   If giGa1118 > 0 Then
      If giGa10EC(giGa1118) > 0 Then
         ErrGhost giGa10EC(giGa1118)
         UpdSbaseDat2 giGa1118
      End If
   End If
   mVa36 = 0
   frmSTrans.Hide
End Sub

Sub cmdClose_Click ()
   If Stat(7) = 1 Then gi1D92 = 1
   CheckXferL
End Sub

Sub cmdGrab_Click ()
   GrabData
End Sub

Sub cmdHelp_Click ()
   DoHp Minerals
End Sub

Sub Form_Activate ()
   WriteCargo
   mVa36 = 0
   FormActive = 1
End Sub

Sub Form_KeyDown (KeyCode As Integer, Shift As Integer)
   Rfrsh KeyCode, Shift
End Sub

Sub Form_KeyPress (KeyAscii As Integer)
   s1$ = LCase$(Chr$(KeyAscii))
   Select Case s1$
      Case "g"
         CheckXferL
      Case "h", "?"
         DoHp Minerals
   End Select
End Sub

Sub Form_Load ()
   ScaleMode = 3
   GrabData
End Sub

Sub Form_Unload (Cancel As Integer)



   If giGa1118 > 0 Then
      If giGa10EC(giGa1118) > 0 Then
         ErrGhost giGa10EC(giGa1118)
         UpdSbaseDat2 giGa1118
      End If
   End If
   If mVa20 = 1 Then
      i1 = giGa1118
      giGa1118 = mi1A
      ReadSurf giGa10EC(giGa1118)
      PrefReadData giGa1118
      guDA4.Neut = mi22
      guDA4.Dura = mVa24
      guDA4.Trit = mVa26
      guDA4.Moly = mVa28
      guDA4.Supp = mVa2A
      guDA4.Col = mVa2C
      guDA4.Cash = mi2E
      guDA4.Tube = mVa30
      ErrGhost giGa10EC(giGa1118)
      UpdSbaseDat2 giGa1118
      giGa1118 = i1
      ReadSurf giGa10EC(giGa1118)
      PrefReadData giGa1118
      If giGa1118 = mi1A Then
         If Stat(5) = 1 Then WShowShip
      End If
   End If
   If mVa20 = 2 Then
      guDA4.XferNe = mi22
      guDA4.XferTr = mVa26
      guDA4.XferDu = mVa24
      guDA4.XferMo = mVa28
      guDA4.XferCo = mVa2C
      guDA4.XferSu = mVa2A
      guDA4.TransShipID = mi1A
   End If
   If mVa20 = 3 Then
      guDA4.UNe = mi22
      guDA4.UTr = mVa26
      guDA4.UDu = mVa24
      guDA4.UMo = mVa28
      guDA4.UClan = mVa2C
      guDA4.USu = mVa2A
      guDA4.UnloadID = mi1C
   End If
   If giGa1118 > 0 Then
      If giGa10EC(giGa1118) > 0 Then
         ErrGhost giGa10EC(giGa1118)
         UpdSbaseDat2 giGa1118
      End If
   End If
   mVa36 = 0
   Set frmSTrans = Nothing
End Sub

' Sub HandleShipXferS - Handle Ship Xfer S
Sub HandleShipXferS (pq1 As Integer, pq2 As Integer, pf1 As Single, pf2 As Single)
   i1 = pf1
   iV2 = pf2
   iV3 = 0
   Select Case i1
      Case 0 To 325
         iV3 = 1
      Case 335 To 685
         iV3 = 10
      Case 695 To 1045
         iV3 = 100
      Case 1055 To 1435
         iV3 = 1000
      Case 2645 To 2980
         iV3 = -1000
      Case 2990 To 3325
         iV3 = -100
      Case 3335 To 3670
         iV3 = -10
      Case 3680 To 4050
         iV3 = -1
   End Select
   If iV3 <> 0 Then
      AddFg iV3
   End If
End Sub

Sub ImgMain_MouseUp (Button As Integer, Shift As Integer, X As Single, Y As Single)








   i1 = X
   iV2 = Y
   iV3 = 0
   Select Case i1
      Case 0 To 425
         iV3 = 1
      Case 445 To 800
         iV3 = 10
      Case 820 To 1160
         iV3 = 100
      Case 1180 To 1550
         iV3 = 1000
      Case 2830 To 3200
         iV3 = -1000
      Case 3220 To 3560
         iV3 = -100
      Case 3580 To 3920
         iV3 = -10
      Case 3940 To 4350
         iV3 = -1
   End Select
   Select Case iV2
      Case 0 To 320
         AddSu iV3
      Case 340 To 700
         AddDu iV3
      Case 720 To 1070
         Apply iV3
      Case 1090 To 1490
         AddMo iV3
      Case 1510 To 1880
         AddTr iV3
      Case 1900 To 2270
         AddCl iV3
      Case 2290 To 2630
         AddNeu iV3
      Case 2650 To 2960
         AddFg iV3
   End Select
End Sub

' Sub MoveCargoItem - Move Cargo Item
Sub MoveCargoItem (pq1 As Integer, pq2 As Integer, pf1 As Single, pf2 As Single)
   i1 = pf1
   iV2 = pf2
   iV3 = 0
   Select Case i1
      Case 0 To 325
         iV3 = 1
      Case 335 To 685
         iV3 = 10
      Case 695 To 1045
         iV3 = 100
      Case 1055 To 1435
         iV3 = 1000
      Case 2645 To 2980
         iV3 = -1000
      Case 2990 To 3325
         iV3 = -100
      Case 3335 To 3670
         iV3 = -10
      Case 3680 To 4050
         iV3 = -1
   End Select
   If iV3 <> 0 Then
      AddNeu iV3
   End If
End Sub

' Sub GrabData - Grab Data
Sub GrabData ()














   mVa20 = 0
   mVa1E = 0
   lblFish.Caption = ""
   lblShip1.Caption = guDA4.Nm
   If Ans < 0 Then
      mVa20 = 3
      mi1C = Abs(Ans)
   Else
      mi1A = Ans
      s1$ = MsgTxt
   End If
   EchoXfersC
   If mVa20 <> 3 Then
      If giGa10BE(mi1A) = gi10EA Then
         mVa20 = 1
         ErrGhost giGa10EC(giGa1118)
         UpdSbaseDat2 giGa1118
         i1 = giGa1118
         giGa1118 = mi1A
         ReadSurf giGa10EC(giGa1118)
         PrefReadData giGa1118
         EchoXfersC
         ErrGhost giGa10EC(giGa1118)
         UpdSbaseDat2 giGa1118
         giGa1118 = i1
         ReadSurf giGa10EC(giGa1118)
         PrefReadData giGa1118
         ReadUnitRec giGa10EC(mi1A)
         XLoadHul guGaE12.Hull, 1
         mVa32 = guGaE80.Cargo
         mi34 = guGaE80.Neut
         lblShip2.Caption = guGaE12.Nm
         XLoadHul guDA4.Hull, 1
         If guDA4.TorpNo > 0 And guGaE12.TorpNo > 0 Then
            If guDA4.Torp = guGaE12.Torp Then
               mVa1E = 1
               lblFish.Caption = "Torpedoes"
            End If
         End If
         If guDA4.Bays > 0 And guGaE12.Bays > 0 Then
            mVa1E = 2
            lblFish.Caption = "Fighters"
         End If
         mi22 = guGaE12.Neut
         mVa24 = guGaE12.Dura
         mVa26 = guGaE12.Trit
         mVa28 = guGaE12.Moly
         mVa2A = guGaE12.Supp
         mVa2C = guGaE12.Col
         mi2E = guGaE12.Cash
         mVa30 = guGaE12.Tube
      Else
         lblShip2.Caption = s1$
         mVa20 = 2
         mi22 = 0
         mVa24 = 0
         mVa26 = 0
         mVa28 = 0
         mVa2A = 0
         mVa2C = 0
         mi2E = 0
         mVa30 = 0
         mVa32 = 3000
         mi34 = 3000
      End If
      frmSTrans.Caption = "Ship to Ship Transporter"
      lblCargoRoom2.Visible = True
      lblMaxFuel2.Visible = True
      lblMaxCargo2.Visible = True
   Else
      frmSTrans.Caption = "Ship to Planet Transporter"
      lblCargoRoom2.Visible = False
      lblMaxFuel2.Visible = False
      lblMaxCargo2.Visible = False
      lblShip2.Caption = "Planet: " + SClip(mi1C)
      mi22 = 0
      mVa24 = 0
      mVa26 = 0
      mVa28 = 0
      mVa2A = 0
      mVa2C = 0
      mi2E = 0
      mVa30 = 0
      mVa32 = 3000
      mi34 = 3000
   End If
   If mVa1E = 0 Then
      lblF1.Visible = False
      lblF2.Visible = False
      lblFish.Visible = False
   Else
      lblFish.Visible = True
      lblF1.Visible = True
      lblF2.Visible = True
   End If
   If mVa20 = 1 Then
      lblMC1.Visible = True
      lblMC2.Visible = True
   Else
      lblMC1.Visible = False
      lblMC2.Visible = False
   End If
   If mVa20 = 1 And mVa1E > 0 Then
      imgBott.Top = lblF1.Top + lblF1.Height + 2
   Else
      If mVa20 = 1 Then
         imgBott.Top = lblMC1.Top + lblMC1.Height + 2
      Else
         imgBott.Top = lblC1.Top + lblC1.Height + 2
      End If
   End If
   lblMaxFuel1.Caption = ZFmt(Str(guGaE80.Neut))
   lblMaxCargo1.Caption = Str(guGaE80.Cargo - guDA4.Tube) + " / " + Str(guGaE80.Cargo)
   If mVa20 = 1 Then
      lblMaxCargo2.Caption = Str(mVa32 - guGaE12.Tube) + " / " + Str(mVa32)
      lblMaxFuel2.Caption = Str(mi34)
   Else
      lblMaxCargo2.Caption = "???"
      lblMaxFuel2.Caption = "???"
   End If
End Sub

' Sub Rfrsh - Rfrsh
Sub Rfrsh (pAr1 As Integer, pi4 As Integer)
    Static mi184 As Integer
    Static mi186 As Integer




   If mi184 = 1 Then Exit Sub
   mi184 = 1
   If mi186 = 0 Then
      mi186 = 1
   End If
   Select Case pAr1
      Case &H25
         iV2 = 1
      Case &H26
         If mi186 > 1 Then
            mi186 = mi186 - 1
            iV3 = 1
         End If
      Case &H27
         iV2 = -1
      Case &H28
         If mi186 < 6 Then
            mi186 = mi186 + 1
            iV3 = 1
         End If
         If mi186 = 6 And mVa20 = 1 Then
            mi186 = mi186 + 1
            iV3 = 1
         End If
         If mi186 = 7 And mVa1E > 0 Then
            mi186 = mi186 + 1
            iV3 = 1
         End If
   End Select
   If pi4 = 1 Then iV2 = iV2 * 100
   If iV3 = 1 Then
      Select Case mi186
         Case 1
            shpBox.Top = lblN1.Top
         Case 2
            shpBox.Top = lblD1.Top
         Case 3
            shpBox.Top = lblT1.Top
         Case 4
            shpBox.Top = lblM1.Top
         Case 5
            shpBox.Top = lblS1.Top
         Case 6
            shpBox.Top = lblC1.Top
         Case 7
            shpBox.Top = lblMC1.Top
         Case 8
            shpBox.Top = lblF1.Top
      End Select
   End If
   If iV2 <> 0 Then
      Select Case mi186
         Case 1
            AddSu iV2
         Case 2
            AddDu iV2
         Case 3
            Apply iV2
         Case 4
            AddMo iV2
         Case 5
            AddTr iV2
         Case 6
            AddCl iV2
         Case 7
            AddNeu iV2
         Case 8
            AddFg iV2
      End Select
   End If
   mi184 = 0
End Sub

' Sub WriteCargo - Write Cargo
Sub WriteCargo ()

   lblN1.Caption = ZFmt(Str(guDA4.Neut))
   lblD1.Caption = ZFmt(Str(guDA4.Dura))
   lblT1.Caption = ZFmt(Str(guDA4.Trit))
   lblM1.Caption = ZFmt(Str(guDA4.Moly))
   lblS1.Caption = ZFmt(Str(guDA4.Supp))
   lblC1.Caption = ZFmt(Str(guDA4.Col))
   lblMC1.Caption = ZFmt(Str(guDA4.Cash))
   lblF1.Caption = ZFmt(Str(guDA4.Tube))
   lblCargoRoom1.Caption = ZFmt(Str(CargoRoom()))
   lblN2.Caption = ZFmt(Str(mi22))
   lblD2.Caption = ZFmt(Str(mVa24))
   lblT2.Caption = ZFmt(Str(mVa26))
   lblM2.Caption = ZFmt(Str(mVa28))
   lblS2.Caption = ZFmt(Str(mVa2A))
   lblC2.Caption = ZFmt(Str(mVa2C))
   lblMC2.Caption = ZFmt(Str(mi2E))
   lblF2.Caption = ZFmt(Str(mVa30))
   If mVa20 = 1 Then
      i1 = mVa32 - mVa24 - mVa26 - mVa28 - mVa2A - mVa2C - mVa30
      lblCargoRoom2.Caption = ZFmt(Str(i1))
   Else
      lblCargoRoom2.Caption = "???"
   End If
End Sub

