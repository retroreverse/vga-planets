VERSION 2.00
Begin Form frmJettison 
   BackColor       =   &H00000080&
   Caption         =   "Jettison Cargo"
   ClientHeight    =   5640
   ClientLeft      =   60
   ClientTop       =   345
   ClientWidth     =   6030
   Height          =   6045
   Icon            =   JETTISON.FRX:0000
   KeyPreview      =   -1
   Left            =   0
   LinkTopic       =   "Form2"
   ScaleMode       =   3
   Top             =   0
   Width           =   6150
   Begin sivbLB cmdSpace 
      Alignment       =   1
      BackColor       =   &H00C0C0C0&
      BackgroundStyle =   1
      BorderEffect    =   1
      BorderStyle     =   0
      Caption         =   "&Space Cargo"
      Height          =   375
      LabelStyle      =   0
      Left            =   4080
      TabIndex        =   8
      Top             =   4680
      Width           =   1815
      WordWrap        =   0
   End
   Begin sivbLB cmdHelp 
      Alignment       =   1
      BackColor       =   &H00C0C0C0&
      BackgroundStyle =   1
      BorderEffect    =   1
      BorderStyle     =   0
      Caption         =   "?"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "MS Sans Serif"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   495
      LabelStyle      =   0
      Left            =   5400
      TabIndex        =   5
      Top             =   3600
      Width           =   495
      WordWrap        =   0
   End
   Begin Image cmdClose 
      BorderStyle     =   1
      Height          =   375
      Left            =   5280
      Picture         =   JETTISON.FRX:0302
      Stretch         =   -1
      Top             =   5160
      Width           =   615
   End
   Begin Shape shpBox 
      BorderColor     =   &H0000FF00&
      Height          =   330
      Left            =   120
      Top             =   480
      Width           =   5775
   End
   Begin Label Label1 
      Alignment       =   2
      BackColor       =   &H00808080&
      Caption         =   "Shift = 100 units"
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   4080
      TabIndex        =   12
      Top             =   4320
      Width           =   1815
   End
   Begin Image imgBott 
      Height          =   765
      Left            =   840
      Picture         =   JETTISON.FRX:050C
      Stretch         =   -1
      Top             =   3465
      Width           =   4350
   End
   Begin Label lblFish 
      BackStyle       =   0
      Caption         =   "Fish"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   7.5
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   255
      Left            =   2640
      TabIndex        =   13
      Top             =   3195
      Width           =   1095
   End
   Begin Image ImgMain 
      Height          =   2985
      Left            =   840
      Picture         =   JETTISON.FRX:438A
      Stretch         =   -1
      Top             =   480
      Width           =   4350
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
      TabIndex        =   2
      Top             =   4320
      Width           =   1935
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
      Left            =   240
      TabIndex        =   6
      Top             =   5160
      Width           =   1815
   End
   Begin Label lblShip1 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FFFF&
      Height          =   255
      Left            =   120
      TabIndex        =   7
      Top             =   120
      Width           =   2535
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
      TabIndex        =   27
      Top             =   480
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
      TabIndex        =   26
      Top             =   870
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
      TabIndex        =   25
      Top             =   1275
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
      TabIndex        =   24
      Top             =   1650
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
      TabIndex        =   23
      Top             =   2040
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
      TabIndex        =   22
      Top             =   2445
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
      TabIndex        =   21
      Top             =   2820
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
      TabIndex        =   20
      Top             =   480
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
      TabIndex        =   19
      Top             =   870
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
      TabIndex        =   18
      Top             =   1275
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
      TabIndex        =   17
      Top             =   1650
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
      TabIndex        =   16
      Top             =   2040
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
      TabIndex        =   15
      Top             =   2445
      Width           =   615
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
      TabIndex        =   14
      Top             =   2820
      Width           =   615
   End
   Begin Label Label28 
      BackColor       =   &H000000FF&
      Caption         =   "Room Left"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   15
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00000000&
      Height          =   375
      Left            =   2280
      TabIndex        =   11
      Top             =   4320
      Width           =   1575
   End
   Begin Label Label29 
      BackColor       =   &H000000FF&
      Caption         =   "Max Cargo"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   7.5
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00000000&
      Height          =   255
      Left            =   2280
      TabIndex        =   10
      Top             =   5160
      Width           =   975
   End
   Begin Label Label30 
      BackColor       =   &H000000FF&
      Caption         =   "Max Fuel"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00000000&
      Height          =   255
      Left            =   2280
      TabIndex        =   9
      Top             =   4800
      Width           =   975
   End
   Begin Label lblShip2 
      Alignment       =   2
      BackColor       =   &H00000000&
      Caption         =   "SPACE"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   7.5
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FFFF&
      Height          =   255
      Left            =   3360
      TabIndex        =   4
      Top             =   120
      Width           =   2535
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
      TabIndex        =   0
      Top             =   3180
      Width           =   615
   End
End
' --------------------------------------------------------------------------
' JETTISON.FRM - Cargo jettison into deep space dialog
' --------------------------------------------------------------------------
DefInt A-Z
Dim mu1A As Integer
Dim mu1C As Integer
Dim mVa1E As Integer
Dim mVa20 As Integer
Dim mVa22 As Integer
Dim mVa24 As Integer
Dim mVa26 As Integer
Dim mVa28 As Integer
Dim mVa2A As Integer
Dim mVa2C As Integer
Dim mVa2E As Integer
Dim mVa30 As Integer
Dim mVar32 As Integer
Dim mVa34 As Integer
Dim mVar36 As Integer
' Sub AddCl - Add Cl
Sub AddCl (pArg1 As Integer)
   If mVar36 = 1 Then Exit Sub
   mVar36 = 1
   iVa2 = Abs(pArg1)
   If pArg1 < 0 Then
      If iVa2 > guDA4.Col Then iVa2 = guDA4.Col
      iV3 = mVar32 - mVa24 - mVa26 - mVa28 - mVa2A - mVa2C - mVa30
      If iVa2 > iV3 Then iVa2 = iV3
      guDA4.Col = guDA4.Col - iVa2
      mVa2C = mVa2C + iVa2
   End If
   If pArg1 > 0 Then
      If iVa2 > mVa2C Then iVa2 = mVa2C
      iV3 = CargoRoom()
      If iVa2 > iV3 Then iVa2 = iV3
      mVa2C = mVa2C - iVa2
      guDA4.Col = guDA4.Col + iVa2
   End If
   lblC1.Caption = ZFmt(Str(guDA4.Col))
   lblC2.Caption = ZFmt(Str(mVa2C))
   lblCargoRoom1.Caption = ZFmt(Str(CargoRoom()))
   iV3 = mVar32 - mVa24 - mVa26 - mVa28 - mVa2A - mVa2C - mVa30
   frmShip.lblEleC.Caption = ZFmt(Str(guDA4.Col)) + " clans"
   DoEvents
   mVar36 = 0
End Sub

' Sub AddDu - Add Du
Sub AddDu (pArg1 As Integer)
   If mVar36 = 1 Then Exit Sub
   mVar36 = 1
   iVa2 = Abs(pArg1)
   If pArg1 < 0 Then
      If iVa2 > guDA4.Dura Then iVa2 = guDA4.Dura
      iV3 = mVar32 - mVa24 - mVa26 - mVa28 - mVa2A - mVa2C - mVa30
      If iVa2 > iV3 Then iVa2 = iV3
      guDA4.Dura = guDA4.Dura - iVa2
      mVa24 = mVa24 + iVa2
   End If
   If pArg1 > 0 Then
      If iVa2 > mVa24 Then iVa2 = mVa24
      iV3 = CargoRoom()
      If iVa2 > iV3 Then iVa2 = iV3
      mVa24 = mVa24 - iVa2
      guDA4.Dura = guDA4.Dura + iVa2
   End If
   lblD1.Caption = ZFmt(Str(guDA4.Dura))
   lblD2.Caption = ZFmt(Str(mVa24))
   lblCargoRoom1.Caption = ZFmt(Str(CargoRoom()))
   iV3 = mVar32 - mVa24 - mVa26 - mVa28 - mVa2A - mVa2C - mVa30
   frmShip.lblEleD.Caption = ZFmt(Str(guDA4.Dura)) + " kt"
   DoEvents
   mVar36 = 0
End Sub

' Sub AddFg - Add Fg
Sub AddFg (pArg1 As Integer)
   If mVar36 = 1 Then Exit Sub
   mVar36 = 1
   If mVa1E = 0 Then Exit Sub
   iVa2 = Abs(pArg1)
   If pArg1 < 0 Then
      If iVa2 > guDA4.Tube Then iVa2 = guDA4.Tube
      iV3 = mVar32 - mVa24 - mVa26 - mVa28 - mVa2A - mVa2C - mVa30
      If iVa2 > iV3 Then iVa2 = iV3
      guDA4.Tube = guDA4.Tube - iVa2
      mVa30 = mVa30 + iVa2
   End If
   If pArg1 > 0 Then
      If iVa2 > mVa30 Then iVa2 = mVa30
      iV3 = CargoRoom()
      If iVa2 > iV3 Then iVa2 = iV3
      mVa30 = mVa30 - iVa2
      guDA4.Tube = guDA4.Tube + iVa2
   End If
   lblF1.Caption = ZFmt(Str(guDA4.Tube))
   lblF2.Caption = ZFmt(Str(mVa30))
   lblCargoRoom1.Caption = ZFmt(Str(CargoRoom()))
   iV3 = mVar32 - mVa24 - mVa26 - mVa28 - mVa2A - mVa2C - mVa30
   frmShip.lblFish.Caption = ZFmt(Str(guDA4.Tube))
   DoEvents
   mVar36 = 0
End Sub

' Sub AddMo - Add Mo
Sub AddMo (pArg1 As Integer)
   If mVar36 = 1 Then Exit Sub
   mVar36 = 1
   iVa2 = Abs(pArg1)
   If pArg1 < 0 Then
      If iVa2 > guDA4.Moly Then iVa2 = guDA4.Moly
      iV3 = mVar32 - mVa24 - mVa26 - mVa28 - mVa2A - mVa2C - mVa30
      If iVa2 > iV3 Then iVa2 = iV3
      guDA4.Moly = guDA4.Moly - iVa2
      mVa28 = mVa28 + iVa2
   End If
   If pArg1 > 0 Then
      If iVa2 > mVa28 Then iVa2 = mVa28
      iV3 = CargoRoom()
      If iVa2 > iV3 Then iVa2 = iV3
      mVa28 = mVa28 - iVa2
      guDA4.Moly = guDA4.Moly + iVa2
   End If
   lblM1.Caption = ZFmt(Str(guDA4.Moly))
   lblM2.Caption = ZFmt(Str(mVa28))
   lblCargoRoom1.Caption = ZFmt(Str(CargoRoom()))
   frmShip.lblEleM.Caption = ZFmt(Str(guDA4.Moly)) + " kt"
   DoEvents
   mVar36 = 0
End Sub

' Sub AddNeu - Add Neu
Sub AddNeu (pArg1 As Integer)
   If mVar36 = 1 Then Exit Sub
   mVar36 = 1
   iVa2 = Abs(pArg1)
   If pArg1 < 0 Then
      If iVa2 > guDA4.Cash Then iVa2 = guDA4.Cash
      iV3 = 10000 - mVa2E
      If iVa2 > iV3 Then iVa2 = iV3
      guDA4.Cash = guDA4.Cash - iVa2
      mVa2E = mVa2E + iVa2
   End If
   If pArg1 > 0 Then
      If iVa2 > mVa2E Then iVa2 = mVa2E
      iV3 = 10000 - guDA4.Cash
      If iVa2 > iV3 Then iVa2 = iV3
      mVa2E = mVa2E - iVa2
      guDA4.Cash = guDA4.Cash + iVa2
   End If
   lblMC1.Caption = ZFmt(Str(guDA4.Cash))
   lblMC2.Caption = ZFmt(Str(mVa2E))
   frmShip.lblCash.Caption = ZFmt(Str(guDA4.Cash))
   DoEvents
   mVar36 = 0
End Sub

' Sub AddSu - Add Su
Sub AddSu (pArg1 As Integer)
   If mVar36 = 1 Then Exit Sub
   mVar36 = 1
   iVa2 = Abs(pArg1)
   If pArg1 < 0 Then
      If iVa2 > guDA4.Neut Then iVa2 = guDA4.Neut
      iV3 = mVa34 - mVa22
      If iVa2 > iV3 Then iVa2 = iV3
      guDA4.Neut = guDA4.Neut - iVa2
      mVa22 = mVa22 + iVa2
   End If
   If pArg1 > 0 Then
      If iVa2 > mVa22 Then iVa2 = mVa22
      iV3 = guGaE80.Neut - guDA4.Neut
      If iVa2 > iV3 Then iVa2 = iV3
      mVa22 = mVa22 - iVa2
      guDA4.Neut = guDA4.Neut + iVa2
   End If
   lblN1.Caption = ZFmt(Str(guDA4.Neut))
   lblN2.Caption = ZFmt(Str(mVa22))
   frmShip.lblEleN.Caption = ZFmt(Str(guDA4.Neut))
   DoEvents
   mVar36 = 0
End Sub

' Sub AddTr - Add Tr
Sub AddTr (pArg1 As Integer)
   If mVar36 = 1 Then Exit Sub
   mVar36 = 1
   iVa2 = Abs(pArg1)
   If pArg1 < 0 Then
      If iVa2 > guDA4.Supp Then iVa2 = guDA4.Supp
      iV3 = mVar32 - mVa24 - mVa26 - mVa28 - mVa2A - mVa2C - mVa30
      If iVa2 > iV3 Then iVa2 = iV3
      guDA4.Supp = guDA4.Supp - iVa2
      mVa2A = mVa2A + iVa2
   End If
   If pArg1 > 0 Then
      If iVa2 > mVa2A Then iVa2 = mVa2A
      iV3 = CargoRoom()
      If iVa2 > iV3 Then iVa2 = iV3
      mVa2A = mVa2A - iVa2
      guDA4.Supp = guDA4.Supp + iVa2
   End If
   lblS1.Caption = ZFmt(Str(guDA4.Supp))
   lblS2.Caption = ZFmt(Str(mVa2A))
   lblCargoRoom1.Caption = ZFmt(Str(CargoRoom()))
   iV3 = mVar32 - mVa24 - mVa26 - mVa28 - mVa2A - mVa2C - mVa30
   frmShip.lblEleS.Caption = ZFmt(Str(guDA4.Supp)) + " kt"
   DoEvents
   mVar36 = 0
End Sub

' Sub Apply - Apply
Sub Apply (pArg1 As Integer)
   If mVar36 = 1 Then Exit Sub
   mVar36 = 1
   iVa2 = Abs(pArg1)
   If pArg1 < 0 Then
      If iVa2 > guDA4.Trit Then iVa2 = guDA4.Trit
      iV3 = mVar32 - mVa24 - mVa26 - mVa28 - mVa2A - mVa2C - mVa30
      If iVa2 > iV3 Then iVa2 = iV3
      guDA4.Trit = guDA4.Trit - iVa2
      mVa26 = mVa26 + iVa2
   End If
   If pArg1 > 0 Then
      If iVa2 > mVa26 Then iVa2 = mVa26
      iV3 = CargoRoom()
      If iVa2 > iV3 Then iVa2 = iV3
      mVa26 = mVa26 - iVa2
      guDA4.Trit = guDA4.Trit + iVa2
   End If
   lblT1.Caption = ZFmt(Str(guDA4.Trit))
   lblT2.Caption = ZFmt(Str(mVa26))
   lblCargoRoom1.Caption = ZFmt(Str(CargoRoom()))
   iV3 = mVar32 - mVa24 - mVa26 - mVa28 - mVa2A - mVa2C - mVa30
   frmShip.lblEleT.Caption = ZFmt(Str(guDA4.Trit)) + " kt"
   DoEvents
   mVar36 = 0
End Sub

Sub cmdClose_Click ()
   If giGa1118 > 0 Then
      If giGa10EC(giGa1118) > 0 Then
         ReadSurf giGa10EC(giGa1118)
         PrefReadData giGa1118
      End If
   End If
   mVar36 = 0
   If Stat(7) = 1 Then gi1D92 = 1
   Unload frmJettison
End Sub

Sub cmdHelp_Click ()
   DoHp Minerals
End Sub

Sub cmdSpace_Click ()
   RefreshAmt
End Sub

Sub Form_Activate ()
   GrabData
   WriteCargo
End Sub

Sub Form_KeyDown (KeyCode As Integer, Shift As Integer)
   MoveC KeyCode, Shift
End Sub

Sub Form_KeyPress (KeyAscii As Integer)
   sT1$ = LCase$(Chr$(KeyAscii))
   Select Case sT1$
      Case "g"
         If giGa1118 > 0 Then
            If giGa10EC(giGa1118) > 0 Then
               ReadSurf giGa10EC(giGa1118)
               PrefReadData giGa1118
            End If
         End If
         mVar36 = 0
         Unload frmJettison
      Case "h", "?"
         DoHp Minerals
      Case "s"
         RefreshAmt
   End Select
End Sub

Sub Form_Load ()


   iV1 = Screen.Width / 2 - frmJettison.Width / 2
   iVa2 = Screen.Height / 2 - frmJettison.Height / 2
   frmJettison.Move iV1, iVa2
   ScaleMode = 3
End Sub

Sub Form_Unload (Cancel As Integer)
   Set frmJettison = Nothing
End Sub

Sub ImgMain_MouseUp (Button As Integer, Shift As Integer, X As Single, Y As Single)








   iV1 = X
   iVa2 = Y
   iV3 = 0
   Select Case iV1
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
   Select Case iVa2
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

' Sub GrabData - Grab Data
Sub GrabData ()



















   mVa1E = 0
   lblFish.Caption = ""
   lblShip1.Caption = guDA4.Nm
   mVa20 = 1
   mVar32 = 0
   mVa34 = 0
   lblShip1.Caption = guDA4.Nm
   XLoadHul guDA4.Hull, 1
   If guDA4.TorpNo > 0 Then
      mVa1E = 1
      lblFish.Caption = "Torpedoes"
   End If
   If guDA4.Bays > 0 Then
      mVa1E = 2
      lblFish.Caption = "Fighters"
   End If
   mVa22 = 0
   mVa24 = 0
   mVa26 = 0
   mVa28 = 0
   mVa2A = 0
   mVa2C = 0
   mVa2E = 0
   mVa30 = 0
   mVar32 = 9000
   mVa34 = 9000
   If mVa1E = 0 Then
      imgBott.Top = lblMC1.Top + lblMC1.Height + 2
      lblF1.Visible = False
      lblF2.Visible = False
   Else
      imgBott.Top = lblF1.Top + lblF1.Height + 2
      lblF1.Visible = True
      lblF2.Visible = True
   End If
   lblMaxFuel1.Caption = ZFmt(Str(guGaE80.Neut))
   lblMaxCargo1.Caption = Str(guGaE80.Cargo - guDA4.Tube) + " / " + Str(guGaE80.Cargo)
End Sub

' Sub MoveC - Move C
Sub MoveC (pArg1 As Integer, pAr4 As Integer)
    Static mVa13C As Integer
    Static mVa13E As Integer





   If mVa13C = 1 Then Exit Sub
   mVa13C = 1
   If mVa13E = 0 Then
      mVa13E = 1
   End If
   Select Case pArg1
      Case &H25
         iVa2 = 1
      Case &H26
         If mVa13E > 1 Then
            mVa13E = mVa13E - 1
            iV3 = 1
         End If
      Case &H27
         iVa2 = -1
      Case &H28
         If mVa13E < 7 Then
            mVa13E = mVa13E + 1
            iV3 = 1
         End If
         If mVa13E = 7 And mVa1E > 0 Then
            mVa13E = mVa13E + 1
            iV3 = 1
         End If
   End Select
   If pAr4 = 1 Then iVa2 = iVa2 * 100
   If iV3 = 1 Then
      Select Case mVa13E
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
   If iVa2 <> 0 Then
      Select Case mVa13E
         Case 1
            AddSu iVa2
         Case 2
            AddDu iVa2
         Case 3
            Apply iVa2
         Case 4
            AddMo iVa2
         Case 5
            AddTr iVa2
         Case 6
            AddCl iVa2
         Case 7
            AddNeu iVa2
         Case 8
            AddFg iVa2
      End Select
   End If
   mVa13C = 0
End Sub

' Sub RefreshAmt - Refresh Amt
Sub RefreshAmt ()
   Tone 13
   Tone 8
   If mVa2C > 0 Then Tone 31
   mVa22 = 0
   mVa24 = 0
   mVa26 = 0
   mVa28 = 0
   mVa2A = 0
   mVa2C = 0
   mVa2E = 0
   mVa30 = 0
   WriteCargo
   If giGa1118 > 0 Then
      If giGa10EC(giGa1118) > 0 Then
         ErrGhost giGa10EC(giGa1118)
         UpdSbaseDat2 giGa1118
      End If
   End If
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
   lblN2.Caption = ZFmt(Str(mVa22))
   lblD2.Caption = ZFmt(Str(mVa24))
   lblT2.Caption = ZFmt(Str(mVa26))
   lblM2.Caption = ZFmt(Str(mVa28))
   lblS2.Caption = ZFmt(Str(mVa2A))
   lblC2.Caption = ZFmt(Str(mVa2C))
   lblMC2.Caption = ZFmt(Str(mVa2E))
   lblF2.Caption = ZFmt(Str(mVa30))
End Sub

