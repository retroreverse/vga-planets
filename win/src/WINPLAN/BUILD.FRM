VERSION 2.00
Begin Form frmBuild 
   BackColor       =   &H00000000&
   BorderStyle     =   3
   ClientHeight    =   6075
   ClientLeft      =   105
   ClientTop       =   345
   ClientWidth     =   6930
   Height          =   6480
   Icon            =   BUILD.FRX:0000
   KeyPreview      =   -1
   Left            =   45
   LinkTopic       =   "Form1"
   MaxButton       =   0
   MinButton       =   0
   ScaleMode       =   3
   Top             =   0
   Width           =   7050
   Begin silgEdit numDefense 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H000000FF&
      Height          =   255
      Justification   =   BUILD.FRX:0302
      Left            =   6120
      TabIndex        =   53
      Text            =   " 0"
      Top             =   4320
      Width           =   615
   End
   Begin silgEdit numFactory 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H000000FF&
      Height          =   255
      Justification   =   BUILD.FRX:0348
      Left            =   6120
      TabIndex        =   52
      Text            =   " 0"
      Top             =   2760
      Width           =   615
   End
   Begin silgEdit numMine 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H000000FF&
      Height          =   255
      Justification   =   BUILD.FRX:038E
      Left            =   6120
      TabIndex        =   51
      Text            =   " 0"
      Top             =   1200
      Width           =   615
   End
   Begin MabryTips Tips1 
      BackColor       =   &H0080FFFF&
      Caption         =   "Tips1"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   270
      Interval        =   750
      Interval2       =   165
      Left            =   1440
      TipAlignment    =   0
      Top             =   5880
      UseTag          =   -1
      Width           =   540
      XOffset         =   4
      YOffset         =   16
   End
   Begin SSCommand cmdClose 
      BevelWidth      =   3
      Height          =   615
      Left            =   5760
      Picture         =   BUILD.FRX:03D4
      TabIndex        =   56
      Top             =   5280
      Width           =   855
   End
   Begin CommandButton cmdHelp 
      Caption         =   "&Help"
      Height          =   495
      Left            =   4680
      TabIndex        =   15
      Top             =   5400
      Width           =   735
   End
   Begin CommandButton cmdSell100 
      Caption         =   "100"
      Height          =   375
      Left            =   120
      TabIndex        =   16
      Top             =   2880
      Width           =   495
   End
   Begin CommandButton cmdSell10 
      Caption         =   "10"
      Height          =   375
      Left            =   120
      TabIndex        =   2
      Top             =   2400
      Width           =   375
   End
   Begin CommandButton cmdSell1 
      Caption         =   "1"
      Height          =   255
      Left            =   120
      TabIndex        =   1
      Top             =   2040
      Width           =   375
   End
   Begin CommandButton cmdFactory1 
      Caption         =   "1"
      Height          =   495
      Left            =   3000
      TabIndex        =   8
      Top             =   2040
      Width           =   375
   End
   Begin CommandButton cmdDefense10 
      Caption         =   "10"
      Height          =   375
      Left            =   3000
      TabIndex        =   13
      Top             =   4680
      Width           =   375
   End
   Begin CommandButton cmdDefense5 
      Caption         =   "5"
      Height          =   375
      Left            =   3000
      TabIndex        =   12
      Top             =   4200
      Width           =   375
   End
   Begin CommandButton cmdDefense1 
      Caption         =   "1"
      Height          =   495
      Left            =   3000
      TabIndex        =   11
      Top             =   3600
      Width           =   375
   End
   Begin CommandButton cmdFactory10 
      Caption         =   "10"
      Height          =   375
      Left            =   3000
      TabIndex        =   10
      Top             =   3120
      Width           =   375
   End
   Begin CommandButton cmdFactory5 
      Caption         =   "5"
      Height          =   375
      Left            =   3000
      TabIndex        =   9
      Top             =   2640
      Width           =   375
   End
   Begin CommandButton cmdMine10 
      Caption         =   "10"
      Height          =   375
      Left            =   3000
      TabIndex        =   7
      Top             =   1560
      Width           =   375
   End
   Begin CommandButton cmdMine5 
      Caption         =   "5"
      Height          =   375
      Left            =   3000
      TabIndex        =   6
      Top             =   1080
      Width           =   375
   End
   Begin CommandButton cmdMine1 
      Caption         =   "1"
      Height          =   495
      Left            =   3000
      TabIndex        =   5
      Top             =   480
      Width           =   375
   End
   Begin CommandButton cmdSet 
      Caption         =   "set"
      Enabled         =   0
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   6.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   255
      Left            =   4200
      TabIndex        =   47
      Top             =   120
      Visible         =   0
      Width           =   495
   End
   Begin CheckBox chkSell 
      BackColor       =   &H00000000&
      Caption         =   "&Auto Sell"
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   960
      TabIndex        =   46
      Tag             =   "Auto build will sell supplies for  megacredits to build structures"
      Top             =   2880
      Width           =   1335
   End
   Begin SpinButton spnPlanet 
      BackColor       =   &H00004000&
      ForeColor       =   &H00C00000&
      Height          =   735
      Left            =   240
      ShadeColor      =   &H000000FF&
      SpinBackColor   =   &H00004000&
      SpinForeColor   =   &H00800000&
      Top             =   960
      Width           =   375
   End
   Begin CommandButton cmdRefresh 
      Caption         =   "refresh"
      Enabled         =   0
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   6
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   255
      Left            =   5400
      TabIndex        =   44
      Top             =   120
      Visible         =   0
      Width           =   495
   End
   Begin VScrollBar vsbNTR 
      Height          =   1095
      Left            =   240
      Max             =   0
      Min             =   100
      TabIndex        =   3
      Top             =   3480
      Width           =   255
   End
   Begin VScrollBar vsbCTR 
      Height          =   1095
      Left            =   240
      Max             =   0
      Min             =   100
      TabIndex        =   4
      Top             =   4800
      Value           =   100
      Width           =   255
   End
   Begin CommandButton cmdUndo 
      Caption         =   "&Undo"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   495
      Left            =   3360
      TabIndex        =   14
      Top             =   5400
      Width           =   1215
   End
   Begin Label lblCHappy 
      BackStyle       =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   600
      TabIndex        =   55
      Top             =   5280
      Width           =   1575
   End
   Begin Label lblNHappy 
      BackColor       =   &H00FFFFFF&
      BackStyle       =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   600
      TabIndex        =   54
      Top             =   3960
      Width           =   1575
   End
   Begin Label Label16 
      BackColor       =   &H00000000&
      Caption         =   "Auto:"
      ForeColor       =   &H0000FFFF&
      Height          =   255
      Left            =   5280
      TabIndex        =   50
      Top             =   4320
      Width           =   495
   End
   Begin Label Label15 
      BackColor       =   &H00000000&
      Caption         =   "Auto:"
      ForeColor       =   &H0000FFFF&
      Height          =   255
      Left            =   5280
      TabIndex        =   49
      Top             =   2760
      Width           =   495
   End
   Begin Label Label14 
      BackColor       =   &H00000000&
      Caption         =   "Auto:"
      ForeColor       =   &H0000FFFF&
      Height          =   255
      Left            =   5280
      TabIndex        =   48
      Top             =   1200
      Width           =   495
   End
   Begin Image imgDefense 
      Height          =   1455
      Left            =   3480
      Top             =   3600
      Width           =   1695
   End
   Begin Image imgFactory 
      Height          =   1455
      Left            =   3480
      Top             =   480
      Width           =   1695
   End
   Begin Image imgMine 
      Height          =   1455
      Left            =   3480
      Top             =   2040
      Width           =   1695
   End
   Begin Image imgPlanet 
      Height          =   1455
      Left            =   1080
      Top             =   480
      Width           =   1575
   End
   Begin Label lblID 
      BackColor       =   &H00000000&
      ForeColor       =   &H0000FFFF&
      Height          =   255
      Left            =   45
      TabIndex        =   45
      Top             =   480
      Width           =   975
   End
   Begin Label lblMaxDefense 
      BackColor       =   &H00000000&
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   6240
      TabIndex        =   43
      Top             =   3960
      Width           =   615
   End
   Begin Label lblDefense 
      BackColor       =   &H00000000&
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   6240
      TabIndex        =   42
      Top             =   3600
      Width           =   615
   End
   Begin Label lblMaxFactory 
      BackColor       =   &H00000000&
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   6240
      TabIndex        =   41
      Top             =   2400
      Width           =   615
   End
   Begin Label lblFactory 
      BackColor       =   &H00000000&
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   6240
      TabIndex        =   40
      Top             =   2040
      Width           =   615
   End
   Begin Label lblMaxMine 
      BackColor       =   &H00000000&
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   6240
      TabIndex        =   39
      Top             =   840
      Width           =   615
   End
   Begin Label lblMine 
      BackColor       =   &H00000000&
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   6240
      TabIndex        =   38
      Top             =   480
      Width           =   615
   End
   Begin Line Line1 
      BorderColor     =   &H00C0C0C0&
      BorderWidth     =   3
      X1              =   192
      X2              =   192
      Y1              =   0
      Y2              =   408
   End
   Begin Label Label13 
      BackColor       =   &H00000000&
      Caption         =   "Funds"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H000080FF&
      Height          =   255
      Left            =   600
      TabIndex        =   37
      Top             =   2160
      Width           =   735
   End
   Begin Label Label1 
      BackColor       =   &H00000000&
      Caption         =   "Supplies"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H000080FF&
      Height          =   255
      Left            =   600
      TabIndex        =   36
      Top             =   2520
      Width           =   735
   End
   Begin Label lblMoney 
      BackColor       =   &H00000000&
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   1440
      TabIndex        =   35
      Top             =   2160
      Width           =   1335
   End
   Begin Label lblEleS 
      BackColor       =   &H00000000&
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   1440
      TabIndex        =   34
      Top             =   2520
      Width           =   1335
   End
   Begin Label lblNEst 
      BackColor       =   &H00000000&
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   600
      TabIndex        =   33
      Top             =   4200
      Width           =   2175
   End
   Begin Label lblCEst 
      BackColor       =   &H00000000&
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   600
      TabIndex        =   32
      Top             =   5520
      Width           =   2175
   End
   Begin Label lblNLove 
      BackColor       =   &H00000000&
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   600
      TabIndex        =   31
      Top             =   3720
      Width           =   2175
   End
   Begin Label lblCLove 
      BackColor       =   &H00000000&
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   600
      TabIndex        =   30
      Top             =   5040
      Width           =   2175
   End
   Begin Label lblNTR 
      BackColor       =   &H00000000&
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   2160
      TabIndex        =   29
      Top             =   3480
      Width           =   615
   End
   Begin Label lblCTR 
      BackColor       =   &H00000000&
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   2160
      TabIndex        =   28
      Top             =   4800
      Width           =   615
   End
   Begin Label Label12 
      BackColor       =   &H00000000&
      Caption         =   "Native Tax : "
      ForeColor       =   &H000080FF&
      Height          =   255
      Left            =   600
      TabIndex        =   27
      Top             =   3480
      Width           =   1455
   End
   Begin Label Label11 
      BackColor       =   &H00000000&
      Caption         =   "Colonist Tax :"
      ForeColor       =   &H000080FF&
      Height          =   255
      Left            =   600
      TabIndex        =   26
      Top             =   4800
      Width           =   1455
   End
   Begin Label Label10 
      BackColor       =   &H00000000&
      Caption         =   "Max:"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H000080FF&
      Height          =   255
      Left            =   5280
      TabIndex        =   25
      Top             =   3960
      Width           =   855
   End
   Begin Label Label9 
      BackColor       =   &H00000000&
      Caption         =   "&Defense"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H000080FF&
      Height          =   255
      Left            =   5280
      TabIndex        =   24
      Top             =   3600
      Width           =   855
   End
   Begin Label Label8 
      BackColor       =   &H00000000&
      Caption         =   "Cost: 10 mc + 1s."
      ForeColor       =   &H00C0C0C0&
      Height          =   255
      Left            =   5280
      TabIndex        =   23
      Top             =   4680
      Width           =   1575
   End
   Begin Label Label7 
      BackColor       =   &H00000000&
      Caption         =   "Cost: 3 mc + 1s."
      ForeColor       =   &H00C0C0C0&
      Height          =   255
      Left            =   5280
      TabIndex        =   22
      Top             =   3120
      Width           =   1575
   End
   Begin Label Label6 
      BackColor       =   &H00000000&
      Caption         =   "Max:"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H000080FF&
      Height          =   255
      Left            =   5280
      TabIndex        =   21
      Top             =   2400
      Width           =   855
   End
   Begin Label Label5 
      BackColor       =   &H00000000&
      Caption         =   "&Factories:"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H000080FF&
      Height          =   255
      Left            =   5280
      TabIndex        =   20
      Top             =   2040
      Width           =   855
   End
   Begin Label Label4 
      BackColor       =   &H00000000&
      Caption         =   "Cost: 4 mc + 1s."
      ForeColor       =   &H00C0C0C0&
      Height          =   255
      Left            =   5280
      TabIndex        =   19
      Top             =   1560
      Width           =   1455
   End
   Begin Label Label3 
      BackColor       =   &H00000000&
      Caption         =   "Max:"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H000080FF&
      Height          =   255
      Left            =   5280
      TabIndex        =   18
      Top             =   840
      Width           =   735
   End
   Begin Label Label2 
      BackColor       =   &H00000000&
      Caption         =   "&Mines:"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H000080FF&
      Height          =   255
      Left            =   5280
      TabIndex        =   17
      Top             =   480
      Width           =   735
   End
   Begin Label lblPlanet 
      BackColor       =   &H00000000&
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   120
      TabIndex        =   0
      Top             =   120
      Width           =   2415
   End
End
' --------------------------------------------------------------------------
' BUILD.FRM - Planet mines, factories, defense outposts, and tax rate dialog
' --------------------------------------------------------------------------
DefInt A-Z
Dim mVar1A As Integer
Dim mVar1C As Integer
Dim mVar1E As Integer
Dim mVarL20 As Long
Dim mVarL24 As Long
Dim mVar28 As Integer
Dim mVar2A As Integer
Dim mVar2C As Integer
Dim mVarI2E As Integer
Dim mVarI30 As Integer
Dim mVar32 As Long
Dim mVar36 As Integer
Dim mVar38 As Integer
Dim mVar3A As Integer
Dim mVar3C As Long
Sub cmdClose_Click ()
   Stat(2) = 0
   If Stat(7) = 1 Then gi1D92 = 1
   Unload frmBuild
End Sub

Sub cmdDefense1_Click ()
   TryAddDefense 1
End Sub

Sub cmdDefense10_Click ()
   TryAddDefense 10
End Sub

Sub cmdDefense5_Click ()
   TryAddDefense 5
End Sub

Sub cmdFactory1_Click ()
   TryAddFactory 1
End Sub

Sub cmdFactory10_Click ()
   TryAddFactory 10
End Sub

Sub cmdFactory5_Click ()
   TryAddFactory 5
End Sub

Sub cmdHelp_Click ()
   DoHp Planetary_Structure_Building
End Sub

Sub cmdMine1_Click ()
   UpdNewMine 1
End Sub

Sub cmdMine10_Click ()
   UpdNewMine 10
End Sub

Sub cmdMine5_Click ()
   UpdNewMine 5
End Sub

Sub cmdRefresh_Click ()












   If Stat(14) <> 0 Then
    Dim lVa1 As Long
    Dim iVa1 As Integer
      Unload frmMakeShip
      Stat(14) = 0
   End If
   mVarL20 = Plan1.Money
   mVarL24 = Plan1.Supp
   mVarI2E = Plan1.NTax
   mVarI30 = Plan1.CTax
   mVar28 = Plan1.Mines
   mVar2A = Plan1.Factories
   mVar2C = Plan1.Def
   mVar32 = Plan1.Money
   mVar3C = Plan1.Supp
   mVar36 = Plan1.Mines
   mVar38 = Plan1.Factories
   mVar3A = Plan1.Def
   lVa1 = Plan1.Clan
   If lVa1 <= 200 Then
      iVa1 = lVa1
   Else
      iVa1 = 200 + Sqr(lVa1 - 200)
   End If
   mVar1A = iVa1
   If lVa1 <= 100 Then
      iVa1 = lVa1
   Else
      iVa1 = 100 + Sqr(lVa1 - 100)
   End If
   mVar1C = iVa1
   If lVa1 <= 50 Then
      iVa1 = lVa1
   Else
      iVa1 = 50 + Sqr(lVa1 - 50)
   End If
   mVar1E = iVa1
   lblMoney.Caption = ZFmt(Str(mVarL20)) + " mc"
   lblEleS.Caption = ZFmt(Str(mVarL24)) + " kt"
   lblCTR.Caption = Str(mVarI30) + " %"
   lblNTR.Caption = Str(mVarI2E) + " %"
   lblMaxMine.Caption = Str(mVar1A)
   lblMine.Caption = Str(mVar28)
   lblFactory.Caption = Str(mVar2A)
   lblMaxFactory.Caption = Str(mVar1C)
   lblDefense.Caption = Str(mVar2C)
   lblMaxDefense.Caption = Str(mVar1E)
   lblPlanet.Caption = SClip(giGa111A)
   lblPlanet.Refresh
   PrefDumpData giGa111A
   numMine.Value = guGaF68.Mine
   numFactory.Value = guGaF68.Factory
   numDefense.Value = guGaF68.Defense
   chkSell.Value = guGaF68.Auto
   If Plan1.NTax > 100 Then Plan1.NTax = 100
   If Plan1.CTax > 100 Then Plan1.CTax = 100
   If Plan1.NTax < 0 Then Plan1.NTax = 0
   If Plan1.CTax < 0 Then Plan1.CTax = 0
   vsbNTR.Value = Plan1.NTax
   vsbCTR.Value = Plan1.CTax
   If Plan1.Native < 1 Then vsbNTR.Enabled = False
   lblID.Caption = "ID " + Str(giGa111A)
   sTe1$ = gsGa11F2 + "bmp\vpl" + LTrim$(Str(WrapCoordVal(giGa111A))) + ".BMP"
   BindBuildSurvy sTe1$, 1
   UpdMoraleT
End Sub

Sub cmdSell1_Click ()
   Sell 1
End Sub

Sub cmdSell10_Click ()
   Sell 10
End Sub

Sub cmdSell100_Click ()
   Sell 100
End Sub

Sub cmdSet_Click ()
   If frmNote.Visible = True Then
      frmNote.Hide
   End If
   If numMine.Value > 900 Then numMine.Value = 900
   If numFactory.Value > 900 Then numFactory = 900
   If numDefense.Value > 900 Then numDefense = 900
   If numMine.Value < 0 Then numMine.Value = 0
   If numFactory.Value < 0 Then numFactory.Value = 0
   If numDefense.Value < 0 Then numDefense.Value = 0
   guGaF68.Mine = numMine.Value
   guGaF68.Factory = numFactory.Value
   guGaF68.Defense = numDefense.Value
   guGaF68.Auto = chkSell.Value
   UpdPlanData2 giGa111A
   Plan1.NTax = vsbNTR.Value
   Plan1.CTax = vsbCTR.Value
   Plan1.Supp = mVar3C
   Plan1.Money = mVar32
   Plan1.Mines = mVar36
   Plan1.Factories = mVar38
   Plan1.Def = mVar3A
   XLoadBaseD giGa1102(giGa111A)
   UpdPlanData2 giGa111A
   If giGa1146(giGa111A) > 0 Then
      gsG1B02 = " Blue 3"
      WarnBase giGa1146(giGa111A)
   End If
End Sub

Sub cmdUndo_Click ()
   mVar32 = mVarL20
   mVar3C = mVarL24
   mVar36 = mVar28
   mVar38 = mVar2A
   mVar3A = mVar2C
   vsbNTR.Value = mVarI2E
   vsbCTR.Value = mVarI30
   cmdRefresh.Value = True
   If Stat(6) = 1 Then
      frmSbase.cmdUpDateTech = True
      frmSbase.lblMoney.Caption = "MC: " + ZFmt(Str(mVar32))
      frmSbase.lblEleS.Caption = "Sup: " + ZFmt(Str(mVar3C))
   End If
   If Stat(1) = 1 Then
      frmPlanet.lblMoney.Caption = "MC:" + ZFmt(Str(mVar32))
      frmPlanet.lblEleS.Caption = "Sup:" + ZFmt(Str(mVar3C))
   End If
End Sub

Sub Form_Activate ()
   FormActive = 1
End Sub

Sub Form_KeyDown (KeyCode As Integer, Shift As Integer)
    Dim iVa2 As Integer



   If KeyCode = KEY_PAGEUP Then
      cmdSet.Value = True
      iVa2 = frmPlanet.vsbPlanet.Value
      iVa2 = iVa2 + 1
      frmPlanet.vsbPlanet.Value = iVa2
      cmdRefresh.Value = True
      KeyCode = 0
   End If
   If KeyCode = KEY_PAGEDOWN Then
      cmdSet.Value = True
      iVa2 = frmPlanet.vsbPlanet.Value
      iVa2 = iVa2 - 1
      frmPlanet.vsbPlanet.Value = iVa2
      cmdRefresh.Value = True
      KeyCode = 0
   End If
   If KeyCode = &H1B Then
      cmdClose = True
   End If
End Sub

Sub Form_KeyPress (KeyAscii As Integer)
   sTe1$ = LCase(Chr$(KeyAscii))
   Select Case sTe1$
      Case "g"
        cmdClose = True
      Case "m"
        cmdMine1 = True
      Case "f"
        cmdFactory1 = True
      Case "d"
        cmdDefense1 = True
      Case "u"
        cmdUndo = True
      Case "h"
        cmdHelp = True
      Case "a"
        iVa2 = chkSell.Value + 1
        If iVa2 > 1 Then iVa2 = 0
        chkSell.Value = iVa2
   End Select
End Sub

Sub Form_Load ()
   sTe1$ = gsGa11F2 + "bmp\vpl37.BMP"
   imgFactory = LoadPicture(sTe1$)
   sTe1$ = gsGa11F2 + "bmp\vpl36.bmp"
   imgMine = LoadPicture(sTe1$)
   sTe1$ = gsGa11F2 + "bmp\vpl35.bmp"
   imgDefense = LoadPicture(sTe1$)
   frmBuild.Move Px(2), Py(2)
   numDefense.Tag = "Auto build until this many defense outposts are on the planet"
   numFactory.Tag = "Auto build until this many factories are on the planet"
   numMine.Tag = "Auto build until this many mines are on the planet"
   frmBuild.Caption = "Buildings"
End Sub

Sub Form_Unload (Cancel As Integer)
   cmdSet.Value = True
   If giGa111A > 0 Then UpdPlanData2 giGa111A
   Px(2) = Left
   Py(2) = Top
   Stat(2) = 0
   Set frmBuild = Nothing
End Sub

Sub spnPlanet_SpinDown ()

   cmdSet.Value = True
   iVa1 = frmPlanet.vsbPlanet.Value
   iVa1 = iVa1 - 1
   frmPlanet.vsbPlanet.Value = iVa1
   cmdRefresh.Value = True
End Sub

Sub spnPlanet_SpinUp ()

   cmdSet.Value = True
   iVa1 = frmPlanet.vsbPlanet.Value
   iVa1 = iVa1 + 1
   frmPlanet.vsbPlanet.Value = iVa1
   cmdRefresh.Value = True
End Sub

Sub vsbCTR_Change ()
   lblCTR.Caption = Str(vsbCTR.Value) + " %"
   UpdMoraleT
End Sub

Sub vsbCTR_Scroll ()
   lblCTR.Caption = Str(vsbCTR.Value) + " %"
   UpdMoraleT
End Sub

Sub vsbNTR_Change ()
   lblNTR.Caption = Str(vsbNTR.Value) + " %"
   UpdMoraleT
End Sub

Sub vsbNTR_Scroll ()
   lblNTR.Caption = Str(vsbNTR.Value) + " %"
   UpdMoraleT
End Sub

' Sub Sell - Sell
Sub Sell (pArg1 As Integer)
   If mVar3C < pArg1 Then pArg1 = mVar3C
   If mVar3C >= pArg1 Then
      mVar32 = mVar32 + pArg1
      mVar3C = mVar3C - pArg1
      lblMoney.Caption = ZFmt(Str(mVar32)) + " mc"
      lblEleS.Caption = ZFmt(Str(mVar3C)) + " kt"
      If Stat(6) = 1 Then
         frmSbase.cmdUpDateTech = True
         frmSbase.lblMoney.Caption = "MC:" + ZFmt(Str(mVar32))
         frmSbase.lblEleS.Caption = "Sup:" + ZFmt(Str(mVar3C))
      End If
      If Stat(1) = 1 Then
         frmPlanet.lblMoney.Caption = ZFmt(Str(mVar32)) + " mc"
         frmPlanet.lblEleS.Caption = ZFmt(Str(mVar3C)) + " kt"
      End If
   End If
End Sub

' Sub TryAddDefense - Try Add Defense
Sub TryAddDefense (pArg1 As Integer)
   While pArg1 > 0 And mVar3A < mVar1E And mVar32 >= 10 And mVar3C > 0
      mVar3A = mVar3A + 1
      mVar32 = mVar32 - 10
      mVar3C = mVar3C - 1
      pArg1 = pArg1 - 1
   Wend
   lblDefense.Caption = Str(mVar3A)
   lblMoney.Caption = ZFmt(Str(mVar32)) + " mc"
   lblEleS.Caption = ZFmt(Str(mVar3C)) + " kt"
   UpdMoraleT
End Sub

' Sub TryAddFactory - Try Add Factory
Sub TryAddFactory (pArg1 As Integer)
   While pArg1 > 0 And mVar38 < mVar1C And mVar32 >= 3 And mVar3C > 0
      mVar38 = mVar38 + 1
      mVar32 = mVar32 - 3
      mVar3C = mVar3C - 1
      pArg1 = pArg1 - 1
   Wend
   lblFactory.Caption = Str(mVar38)
   lblMoney.Caption = ZFmt(Str(mVar32)) + " mc"
   lblEleS.Caption = ZFmt(Str(mVar3C)) + " kt"
   UpdMoraleT
End Sub

' Sub UpdMoraleT - Upd Morale T
Sub UpdMoraleT ()








   iVa1 = (1000 - Sqr(Plan1.Clan) - vsbCTR.Value * 80 - Abs(50 - Plan1.Climate) * 3 - (mVar38 + mVar36) \ 3) \ 100
   GoSub L_1790
   lblCTR.ForeColor = QBColor(iVa2)
   lblCLove.ForeColor = QBColor(iVa2)
   lblCLove.Caption = sTe1$
   iVa3 = Int((Plan1.Clan / 100) * (vsbCTR.Value / 10))
   If gi10EA = 1 Then iVa3 = iVa3 * 2
   If Plan1.HappinessC < 30 Then iVa3 = 0
   lblNHappy.Caption = "H. Pts.: " + Str(Plan1.HappinessN)
   lblCHappy.Caption = "H. Pts.: " + Str(Plan1.HappinessC)
   lblCEst.Caption = ZFmt(Str(iVa3)) + " mc"
   If Stat(1) = 1 Then frmPlanet.lblTaxRate.Caption = Str(vsbCTR.Value) + " %"
   If Plan1.Native > 0 Then
      iVa1 = (1000 - Sqr(Plan1.Native) - vsbNTR.Value * 85 - (mVar38 + mVar36) \ 2 - (10 - Plan1.Gov) * 50) \ 100
      GoSub L_1790
      lblNTR.ForeColor = QBColor(iVa2)
      lblNLove.ForeColor = QBColor(iVa2)
      lblNLove.Caption = sTe1$
      iVa3 = Int((Plan1.Native / 100) * (vsbNTR.Value / 10) * (Plan1.Gov / 5))
      If iVa3 > Plan1.Clan Then iVa3 = Plan1.Clan
      If Plan1.NatRace = 6 Then iVa3 = iVa3 * 2
      If Plan1.HappinessN < 30 Then iVa3 = 0
      lblNEst.Caption = ZFmt(Str(iVa3)) + " mc"
      lblNEst.Visible = True
      lblNLove.Visible = True
      lblNHappy.Visible = True
      Label12.Visible = True
      lblNTR.Visible = True
      vsbNTR.Visible = True
      vsbNTR.Enabled = True
      If Stat(1) = 1 Then frmPlanet.lblNTaxRate.Caption = Str(vsbNTR.Value) + " %"
   Else
      lblNEst.Visible = False
      lblNLove.Visible = False
      Label12.Visible = False
      lblNTR.Visible = False
      vsbNTR.Visible = False
      lblNHappy.Visible = False
   End If
Exit Sub

L_1790:
   Select Case iVa1
      Case Is < -5
         iVa2 = 12
         sTe1$ = "Hate you!"
      Case Is < 0
         iVa2 = 12
         sTe1$ = "Are angry at you!"
      Case 0
         iVa2 = 14
         sTe1$ = "Are undecided about you"
      Case Is < 5
         iVa2 = 11
         sTe1$ = "Like your leadership"
      Case Is > 4
         iVa2 = 10
         sTe1$ = "Love you!"
   End Select
Return
End Sub

' Sub UpdNewMine - Upd New Mine
Sub UpdNewMine (pArg1 As Integer)
   While pArg1 > 0 And mVar36 < mVar1A And mVar32 >= 4 And mVar3C > 0
      mVar36 = mVar36 + 1
      mVar32 = mVar32 - 4
      mVar3C = mVar3C - 1
      pArg1 = pArg1 - 1
   Wend
   lblMine.Caption = Str(mVar36)
   lblMoney.Caption = ZFmt(Str(mVar32)) + " mc"
   lblEleS.Caption = ZFmt(Str(mVar3C)) + " kt"
   UpdMoraleT
End Sub

