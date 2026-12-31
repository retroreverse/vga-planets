VERSION 2.00
Begin Form frmPTrans 
   BackColor       =   &H00404040&
   BorderStyle     =   3
   Caption         =   "Ship to Planet Transporter"
   ClientHeight    =   5670
   ClientLeft      =   60
   ClientTop       =   345
   ClientWidth     =   6150
   ClipControls    =   0
   ControlBox      =   0
   Height          =   6075
   Icon            =   PTRAN.FRX:0000
   KeyPreview      =   -1
   Left            =   0
   LinkTopic       =   "Form1"
   MaxButton       =   0
   MinButton       =   0
   ScaleMode       =   3
   Top             =   0
   Width           =   6270
   Begin CommandButton cmdGrab 
      Height          =   375
      Left            =   4560
      TabIndex        =   26
      Top             =   4920
      Visible         =   0
      Width           =   255
   End
   Begin Image cmdSellAll 
      BorderStyle     =   1
      Height          =   540
      Left            =   5280
      Picture         =   PTRAN.FRX:0004
      Top             =   3600
      Width           =   570
   End
   Begin Image cmdClose 
      BorderStyle     =   1
      Height          =   375
      Left            =   5400
      Picture         =   PTRAN.FRX:033E
      Stretch         =   -1
      Top             =   5160
      Width           =   615
   End
   Begin Label Label1 
      Alignment       =   2
      BackColor       =   &H00808080&
      Caption         =   "Shift = 100 units"
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   4320
      TabIndex        =   25
      Top             =   4440
      Width           =   1575
   End
   Begin Shape shpBOX 
      BackColor       =   &H0000FF00&
      BorderColor     =   &H0000FF00&
      FillColor       =   &H0000FF00&
      Height          =   330
      Left            =   120
      Top             =   840
      Width           =   5895
   End
   Begin Image imgBott 
      Height          =   765
      Left            =   960
      Picture         =   PTRAN.FRX:0548
      Stretch         =   -1
      Top             =   3480
      Width           =   4350
   End
   Begin Image ImgMain 
      Height          =   2985
      Left            =   960
      Picture         =   PTRAN.FRX:43C6
      Stretch         =   -1
      Top             =   840
      Width           =   4350
   End
   Begin Label lblPlanet 
      BackColor       =   &H00404040&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   120
      TabIndex        =   2
      Top             =   120
      Width           =   2895
   End
   Begin Label lblMaxFuel 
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
      Left            =   2160
      TabIndex        =   3
      Top             =   4800
      Width           =   1815
   End
   Begin Label lblMaxCargo 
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
      Left            =   2160
      TabIndex        =   4
      Top             =   5160
      Width           =   1815
   End
   Begin Label lblCargoRoom 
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
      Left            =   2160
      TabIndex        =   5
      Top             =   4320
      Width           =   1935
   End
   Begin Label Label30 
      BackColor       =   &H00404040&
      Caption         =   "Max Fuel:"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H000000FF&
      Height          =   255
      Left            =   600
      TabIndex        =   6
      Top             =   4800
      Width           =   1335
   End
   Begin Label Label29 
      BackColor       =   &H00404040&
      Caption         =   "Max Cargo:"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   7.5
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H000000FF&
      Height          =   255
      Left            =   600
      TabIndex        =   7
      Top             =   5160
      Width           =   1335
   End
   Begin Label Label28 
      BackColor       =   &H00404040&
      Caption         =   "Room Left:"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   375
      Left            =   480
      TabIndex        =   24
      Top             =   4320
      Width           =   1455
   End
   Begin Label lblSMC 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H000000FF&
      Height          =   255
      Left            =   5400
      TabIndex        =   23
      Top             =   3165
      Width           =   615
   End
   Begin Label lblSC 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H000000FF&
      Height          =   255
      Left            =   5400
      TabIndex        =   22
      Top             =   2805
      Width           =   615
   End
   Begin Label lblSS 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H000000FF&
      Height          =   255
      Left            =   5400
      TabIndex        =   21
      Top             =   2430
      Width           =   615
   End
   Begin Label lblSM 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H000000FF&
      Height          =   255
      Left            =   5400
      TabIndex        =   20
      Top             =   2040
      Width           =   615
   End
   Begin Label lblST 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H000000FF&
      Height          =   255
      Left            =   5400
      TabIndex        =   19
      Top             =   1620
      Width           =   615
   End
   Begin Label lblSD 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H000000FF&
      Height          =   255
      Left            =   5400
      TabIndex        =   18
      Top             =   1245
      Width           =   615
   End
   Begin Label lblSN 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H000000FF&
      Height          =   255
      Left            =   5400
      TabIndex        =   17
      Top             =   825
      Width           =   615
   End
   Begin Label lblPMC 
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
      TabIndex        =   16
      Top             =   3165
      Width           =   825
   End
   Begin Label lblPC 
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
      TabIndex        =   15
      Top             =   2805
      Width           =   825
   End
   Begin Label lblPS 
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
      Top             =   2430
      Width           =   825
   End
   Begin Label lblPM 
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
      Top             =   2025
      Width           =   825
   End
   Begin Label lblPT 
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
      Top             =   1620
      Width           =   825
   End
   Begin Label lblPD 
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
      Top             =   1245
      Width           =   825
   End
   Begin Label lblPN 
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
      Top             =   825
      Width           =   825
   End
   Begin Label Label10 
      BackColor       =   &H00404040&
      Caption         =   "Planet"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   300
      Left            =   120
      TabIndex        =   9
      Top             =   480
      Width           =   1095
   End
   Begin Label Label9 
      BackColor       =   &H00404040&
      Caption         =   "Ship"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FFFF&
      Height          =   300
      Left            =   4920
      TabIndex        =   8
      Top             =   480
      Width           =   855
   End
   Begin Label lblClass 
      Alignment       =   1
      BackColor       =   &H00404040&
      Caption         =   "lblClass"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Left            =   1440
      TabIndex        =   1
      Top             =   480
      Width           =   3375
   End
   Begin Label lblShip 
      BackColor       =   &H00404040&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FFFF&
      Height          =   255
      Left            =   3240
      TabIndex        =   0
      Top             =   120
      Width           =   2535
   End
End
' --------------------------------------------------------------------------
' PTRAN.FRM - Ship-to-planet cargo transfer dialog
' --------------------------------------------------------------------------
DefInt A-Z
Dim kaa As Integer
' Sub AddCl - Add Cl
Sub AddCl (pi1 As Integer)
   If kaa = 1 Then Exit Sub
   kaa = 1
   i2 = Abs(pi1)
   If pi1 < 0 Then
      If i2 > guDA4.Col Then i2 = guDA4.Col
      guDA4.Col = guDA4.Col - i2
      Plan1.Clan = Plan1.Clan + i2
   End If
   If pi1 > 0 Then
      If i2 > Plan1.Clan Then i2 = Plan1.Clan
      i3 = CargoRoom()
      If i2 > i3 Then i2 = i3
      Plan1.Clan = Plan1.Clan - i2
      guDA4.Col = guDA4.Col + i2
   End If
   lblPC.Caption = ZFmt(Str(Plan1.Clan))
   lblSC.Caption = ZFmt(Str(guDA4.Col))
   lblCargoRoom.Caption = ZFmt(Str(CargoRoom()))
   If Stat(1) = 1 Then frmPlanet.lblPop.Caption = ZFmt(Str(Plan1.Clan) + "00")
   If Stat(5) = 1 Then frmShip.lblEleC.Caption = ZFmt(Str(guDA4.Col)) + " clans"
   If Stat(12) = 1 Then frmMDetect.lblC.Caption = ZFmt(Str(Plan1.Clan) + "00")
   DoEvents
   kaa = 0
End Sub

' Sub AddDu - Add Du
Sub AddDu (pi1 As Integer)
   If kaa = 1 Then Exit Sub
   kaa = 1
   i2 = Abs(pi1)
   If pi1 < 0 Then
      If i2 > guDA4.Dura Then i2 = guDA4.Dura
      guDA4.Dura = guDA4.Dura - i2
      Plan1.Dura = Plan1.Dura + i2
   End If
   If pi1 > 0 Then
      If i2 > Plan1.Dura Then i2 = Plan1.Dura
      i3 = CargoRoom()
      If i2 > i3 Then i2 = i3
      Plan1.Dura = Plan1.Dura - i2
      guDA4.Dura = guDA4.Dura + i2
   End If
   lblPD.Caption = ZFmt(Str(Plan1.Dura))
   lblSD.Caption = ZFmt(Str(guDA4.Dura))
   lblCargoRoom.Caption = ZFmt(Str(CargoRoom()))
   If Stat(1) = 1 Then frmPlanet.lblEleD.Caption = ZFmt(Str(Plan1.Dura))
   If Stat(5) = 1 Then frmShip.lblEleD.Caption = ZFmt(Str(guDA4.Dura)) + " kt"
   If Stat(12) = 1 Then frmMDetect.lblD.Caption = ZFmt(Str(Plan1.Dura))
   DoEvents
   kaa = 0
End Sub

' Sub AddMo - Add Mo
Sub AddMo (pi1 As Integer)
   If kaa = 1 Then Exit Sub
   kaa = 1
   i2 = Abs(pi1)
   If pi1 < 0 Then
      If i2 > guDA4.Moly Then i2 = guDA4.Moly
      guDA4.Moly = guDA4.Moly - i2
      Plan1.Moly = Plan1.Moly + i2
   End If
   If pi1 > 0 Then
      If i2 > Plan1.Moly Then i2 = Plan1.Moly
      i3 = CargoRoom()
      If i2 > i3 Then i2 = i3
      Plan1.Moly = Plan1.Moly - i2
      guDA4.Moly = guDA4.Moly + i2
   End If
   lblPM.Caption = ZFmt(Str(Plan1.Moly))
   lblSM.Caption = ZFmt(Str(guDA4.Moly))
   lblCargoRoom.Caption = ZFmt(Str(CargoRoom()))
   If Stat(1) = 1 Then frmPlanet.lblEleM.Caption = ZFmt(Str(Plan1.Moly))
   If Stat(5) = 1 Then frmShip.lblEleM.Caption = ZFmt(Str(guDA4.Moly)) + " kt"
   If Stat(12) = 1 Then frmMDetect.lblM.Caption = ZFmt(Str(Plan1.Moly))
   DoEvents
   kaa = 0
End Sub

' Sub AddNeu - Add Neu
Sub AddNeu (pi1 As Integer)
   If kaa = 1 Then Exit Sub
   kaa = 1
   i2 = Abs(pi1)
   If pi1 < 0 Then
      If i2 > guDA4.Cash Then i2 = guDA4.Cash
      guDA4.Cash = guDA4.Cash - i2
      Plan1.Money = Plan1.Money + i2
   End If
   If pi1 > 0 Then
      If i2 > Plan1.Money Then i2 = Plan1.Money
      If (guDA4.Cash + i2) > 10000 Then i2 = 10000 - guDA4.Cash
      Plan1.Money = Plan1.Money - i2
      guDA4.Cash = guDA4.Cash + i2
   End If
   lblPMC.Caption = ZFmt(Str(Plan1.Money))
   lblSMC.Caption = ZFmt(Str(guDA4.Cash))
   If Stat(1) = 1 Then frmPlanet.lblMoney.Caption = ZFmt(Str(Plan1.Money)) + " MC"
   If Stat(5) = 1 Then frmShip.lblCash.Caption = ZFmt(Str(guDA4.Cash))
   If Stat(12) = 1 Then frmMDetect.lblMC.Caption = ZFmt(Str(Plan1.Money)) + " mc"
   DoEvents
   kaa = 0
End Sub

' Sub AddSu - Add Su
Sub AddSu (pi1 As Integer)
   If kaa = 1 Then Exit Sub
   kaa = 1
   i2 = Abs(pi1)
   If pi1 < 0 Then
      If i2 > guDA4.Neut Then i2 = guDA4.Neut
      guDA4.Neut = guDA4.Neut - i2
      Plan1.Neut = Plan1.Neut + i2
   End If
   If pi1 > 0 Then
      If i2 > Plan1.Neut Then i2 = Plan1.Neut
      i3 = guGaE80.Neut
      If (guDA4.Neut + i2) > i3 Then i2 = i3 - guDA4.Neut
      Plan1.Neut = Plan1.Neut - i2
      guDA4.Neut = guDA4.Neut + i2
   End If
   lblPN.Caption = ZFmt(Str(Plan1.Neut))
   lblSN.Caption = ZFmt(Str(guDA4.Neut))
   If Stat(1) = 1 Then frmPlanet.lblEleN.Caption = ZFmt(Str(Plan1.Neut))
   If Stat(5) = 1 Then frmShip.lblEleN.Caption = ZFmt(Str(guDA4.Neut))
   If Stat(12) = 1 Then frmMDetect.lblN.Caption = ZFmt(Str(Plan1.Neut))
   DoEvents
   kaa = 0
End Sub

' Sub AddTr - Add Tr
Sub AddTr (pi1 As Integer)
   If kaa = 1 Then Exit Sub
   kaa = 1
   i2 = Abs(pi1)
   If pi1 < 0 Then
      If i2 > guDA4.Supp Then i2 = guDA4.Supp
      guDA4.Supp = guDA4.Supp - i2
      Plan1.Supp = Plan1.Supp + i2
   End If
   If pi1 > 0 Then
      If i2 > Plan1.Supp Then i2 = Plan1.Supp
      i3 = CargoRoom()
      If i2 > i3 Then i2 = i3
      Plan1.Supp = Plan1.Supp - i2
      guDA4.Supp = guDA4.Supp + i2
   End If
   lblPS.Caption = ZFmt(Str(Plan1.Supp))
   lblSS.Caption = ZFmt(Str(guDA4.Supp))
   lblCargoRoom.Caption = ZFmt(Str(CargoRoom()))
   If Stat(1) = 1 Then frmPlanet.lblEleS.Caption = ZFmt(Str(Plan1.Supp))
   If Stat(5) = 1 Then frmShip.lblEleS.Caption = ZFmt(Str(guDA4.Supp)) + " kt"
   If Stat(12) = 1 Then frmMDetect.lblS.Caption = ZFmt(Str(guDA4.Supp)) + " kt"
   DoEvents
   kaa = 0
End Sub

' Sub Apply - Apply
Sub Apply (pi1 As Integer)
   If kaa = 1 Then Exit Sub
   kaa = 1
   i2 = Abs(pi1)
   If pi1 < 0 Then
      If i2 > guDA4.Trit Then i2 = guDA4.Trit
      guDA4.Trit = guDA4.Trit - i2
      Plan1.Trit = Plan1.Trit + i2
   End If
   If pi1 > 0 Then
      If i2 > Plan1.Trit Then i2 = Plan1.Trit
      i3 = CargoRoom()
      If i2 > i3 Then i2 = i3
      Plan1.Trit = Plan1.Trit - i2
      guDA4.Trit = guDA4.Trit + i2
   End If
   lblPT.Caption = ZFmt(Str(Plan1.Trit))
   lblST.Caption = ZFmt(Str(guDA4.Trit))
   lblCargoRoom.Caption = ZFmt(Str(CargoRoom()))
   If Stat(1) = 1 Then frmPlanet.lblEleT.Caption = ZFmt(Str(Plan1.Trit))
   If Stat(5) = 1 Then frmShip.lblEleT.Caption = ZFmt(Str(guDA4.Trit)) + " kt"
   If Stat(12) = 1 Then frmMDetect.lblT.Caption = ZFmt(Str(Plan1.Trit))
   DoEvents
   kaa = 0
End Sub

' Sub CheckLimit - Check Limit
Sub CheckLimit ()
   Stat(4) = -1
   If giGa1118 > 0 Then
      If giGa10EC(giGa1118) > 0 Then
         ErrGhost giGa10EC(giGa1118)
         UpdSbaseDat2 giGa1118
      End If
   End If
   If giGa111A > 0 Then
      If giGa1102(giGa111A) > 0 Then
         XLoadBaseD giGa1102(giGa111A)
         UpdPlanData2 giGa111A
      End If
      If giGa1146(giGa111A) > 0 Then
         gsG1B02 = " Blue 24"
         WarnBase giGa1146(giGa111A)
      End If
   End If
   If Stat(6) = 1 Then
      frmSbase.cmdUpDateTech = True
   End If
   kaa = 0
   Px(4) = Left
   Py(4) = Top
   frmPTrans.Hide
End Sub

Sub cmdClose_Click ()
   CheckLimit
   If Stat(7) = 1 Then gi1D92 = 1
End Sub

Sub cmdGrab_Click ()
   If Stat(14) <> 0 Then
      Unload frmMakeShip
      Stat(14) = 0
   End If
   kaa = 0
   GrabData
   WriteCargo
End Sub

Sub cmdSellAll_Click ()
    Dim l1 As Long
   l1 = Plan1.Supp
   If l1 > 100 Then l1 = l1 - 100
   If Plan1.Supp > 0 Then Sig 14
   Plan1.Money = Plan1.Money + l1
   Plan1.Supp = Plan1.Supp - l1
   glG1D7C(giGa111A) = glG1D7C(giGa111A) + l1
   If Stat(14) = 1 Then
      guGaB44.Mc = guGaB44.Mc + l1
   End If
   If Stat(1) = 1 Then
      frmPlanet.lblMoney.Caption = "MC:" + ZFmt(Str(i1))
      frmPlanet.lblEleS.Caption = "Sup:" + ZFmt(Str(i2))
      If glG1D7C(giGa111A) > 0 Then frmPlanet.cmdUNDOSELL.Visible = True
   End If
   AddTr 0
   AddNeu 0
End Sub

Sub Form_Activate ()


   If Stat(14) <> 0 Then
      Unload frmMakeShip
      Stat(14) = 0
   End If
   kaa = 0
   GrabData
   WriteCargo
   FormActive = 1
End Sub

Sub Form_KeyDown (KeyCode As Integer, Shift As Integer)
   PutCg KeyCode, Shift
End Sub

Sub Form_KeyPress (KeyAscii As Integer)
   s1$ = LCase$(Chr$(KeyAscii))
   Select Case s1$
      Case "g"
         CheckLimit
      Case "h", "?"
         DoHp Minerals
      Case "$"
         If Plan1.Supp > 0 Then Sig 14
         Plan1.Money = Plan1.Money + Plan1.Supp
         Plan1.Supp = 0
         AddTr 0
         AddNeu 0
   End Select
End Sub

Sub Form_Load ()


    ScaleMode = 3
    frmPTrans.Move Px(4), Py(4)
End Sub

Sub Form_Unload (Cancel As Integer)
   Stat(4) = 0
   If giGa1118 > 0 Then
      If giGa10EC(giGa1118) > 0 Then
         ErrGhost giGa10EC(giGa1118)
         UpdSbaseDat2 giGa1118
      End If
   End If
   If giGa111A > 0 Then
      If giGa1102(giGa111A) > 0 Then
         XLoadBaseD giGa1102(giGa111A)
         UpdPlanData2 giGa111A
      End If
      If giGa1146(giGa111A) > 0 Then
         gsG1B02 = " Blue 24"
         WarnBase giGa1146(giGa111A)
      End If
   End If
   If Stat(6) = 1 Then
      frmSbase.cmdUpDateTech = True
   End If
   kaa = 0
   Px(4) = Left
   Py(4) = Top
   Set frmPTrans = Nothing
End Sub

Sub ImgMain_MouseUp (Button As Integer, Shift As Integer, X As Single, Y As Single)







   i1 = X
   i2 = Y
   i3 = 0
   Select Case i1
      Case 0 To 425
         i3 = -1
      Case 445 To 800
         i3 = -10
      Case 820 To 1160
         i3 = -100
      Case 1180 To 1550
         i3 = -1000
      Case 2830 To 3200
         i3 = 1000
      Case 3220 To 3560
         i3 = 100
      Case 3580 To 3920
         i3 = 10
      Case 3940 To 4350
         i3 = 1
   End Select
   Select Case i2
      Case 0 To 320
         AddSu i3
      Case 340 To 700
         AddDu i3
      Case 720 To 1070
         Apply i3
      Case 1090 To 1490
         AddMo i3
      Case 1510 To 1880
         AddTr i3
      Case 1900 To 2270
         AddCl i3
      Case 2290 To 2630
         AddNeu i3
   End Select
End Sub

' Sub GrabData - Grab Data
Sub GrabData ()
   If giGa1118 = 0 Then
      ListErrM "GrabData ERROR!"
   End If
   If giGa10EC(giGa1118) = 0 Then
      ListErrM "GrabData Bad Pointer!"
   End If
   If guDA4.BeamTy > 0 Then ReadBeam guDA4.BeamTy, 1
   If guDA4.Bays = 0 And guDA4.Torp > 0 Then ReadTorp guDA4.Torp, 1
   XLoadEn guDA4.Eng, 1
   XLoadHul guDA4.Hull, 1
   EchoXfersC
   lblMaxCargo.Caption = Str(guGaE80.Cargo - guDA4.Tube) + " / " + Str(guGaE80.Cargo)
   lblMaxFuel.Caption = ZFmt(Str(guGaE80.Neut))
   lblPlanet.Caption = SClip(giGa111A)
   lblShip.Caption = guDA4.Nm
   lblClass.Caption = guGaE80.Nm
End Sub

' Sub PutCg - Put Cg
Sub PutCg (pi1 As Integer, pi4 As Integer)
    Static aa As Integer
    Static ba As Integer




   If aa = 1 Then Exit Sub
   aa = 1
   If ba = 0 Then
      ba = 1
   End If
   Select Case pi1
      Case &H25
         i2 = -1
      Case &H26
         If ba > 1 Then
            ba = ba - 1
            i3 = 1
         End If
      Case &H27
         i2 = 1
      Case &H28
         If ba < 7 Then
            ba = ba + 1
            i3 = 1
         End If
   End Select
   If pi4 = 1 Then i2 = i2 * 100
   If i3 = 1 Then
      Select Case ba
         Case 1
            shpBOX.Top = lblPN.Top
         Case 2
            shpBOX.Top = lblPD.Top
         Case 3
            shpBOX.Top = lblPT.Top
         Case 4
            shpBOX.Top = lblPM.Top
         Case 5
            shpBOX.Top = lblPS.Top
         Case 6
            shpBOX.Top = lblPC.Top
         Case 7
            shpBOX.Top = lblPMC.Top
      End Select
   End If
   If i2 <> 0 Then
      Select Case ba
         Case 1
            AddSu i2
         Case 2
            AddDu i2
         Case 3
            Apply i2
         Case 4
            AddMo i2
         Case 5
            AddTr i2
         Case 6
            AddCl i2
         Case 7
            AddNeu i2
      End Select
   End If
   aa = 0
End Sub

' Sub WriteCargo - Write Cargo
Sub WriteCargo ()
   lblSN.Caption = ZFmt(Str(guDA4.Neut))
   lblSD.Caption = ZFmt(Str(guDA4.Dura))
   lblST.Caption = ZFmt(Str(guDA4.Trit))
   lblSM.Caption = ZFmt(Str(guDA4.Moly))
   lblSS.Caption = ZFmt(Str(guDA4.Supp))
   lblSC.Caption = ZFmt(Str(guDA4.Col))
   lblSMC.Caption = ZFmt(Str(guDA4.Cash))
   lblCargoRoom.Caption = ZFmt(Str(CargoRoom()))
   lblPN.Caption = ZFmt(Str(Plan1.Neut))
   lblPD.Caption = ZFmt(Str(Plan1.Dura))
   lblPT.Caption = ZFmt(Str(Plan1.Trit))
   lblPM.Caption = ZFmt(Str(Plan1.Moly))
   lblPS.Caption = ZFmt(Str(Plan1.Supp))
   lblPC.Caption = ZFmt(Str(Plan1.Clan))
   lblPMC.Caption = ZFmt(Str(Plan1.Money))
End Sub

