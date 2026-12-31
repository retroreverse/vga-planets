VERSION 2.00
Begin Form frmMakeShip 
   BackColor       =   &H00404040&
   BorderStyle     =   3
   Caption         =   "Build Starships"
   ClientHeight    =   6075
   ClientLeft      =   90
   ClientTop       =   360
   ClientWidth     =   6885
   FontBold        =   -1
   FontItalic      =   0
   FontName        =   "Times New Roman"
   FontSize        =   9.75
   FontStrikethru  =   0
   FontUnderline   =   0
   Height          =   6480
   Icon            =   MAKESHIP.FRX:0000
   Left            =   30
   LinkTopic       =   "Form1"
   MaxButton       =   0
   MinButton       =   0
   ScaleMode       =   3
   Top             =   15
   Width           =   7005
   Begin CommandButton cmdLoad 
      Caption         =   "Load"
      Height          =   255
      Left            =   5700
      TabIndex        =   51
      Top             =   4080
      Visible         =   0
      Width           =   555
   End
   Begin CommandButton cmdHelp 
      Caption         =   "&Help"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "MS Sans Serif"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Left            =   5520
      TabIndex        =   50
      Top             =   4440
      Width           =   1095
   End
   Begin CommandButton cmdUpdate 
      Caption         =   "Update"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   8.25
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   255
      Left            =   5160
      TabIndex        =   49
      Top             =   4080
      Visible         =   0
      Width           =   495
   End
   Begin CommandButton cmdUndo 
      Caption         =   "Undo All"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "MS Sans Serif"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Left            =   5160
      TabIndex        =   38
      Top             =   3600
      Width           =   1575
   End
   Begin CommandButton cmdMakeTorp 
      Caption         =   "Build Torpedo Tubes"
      Height          =   375
      Left            =   2640
      TabIndex        =   36
      Top             =   5640
      Width           =   2295
   End
   Begin CommandButton cmdMakeBeam 
      Caption         =   "Build Beams"
      Height          =   375
      Left            =   2640
      TabIndex        =   35
      Top             =   5280
      Width           =   2295
   End
   Begin CommandButton cmdMakeHull 
      Caption         =   "Build Hulls"
      Height          =   375
      Left            =   240
      TabIndex        =   34
      Top             =   5280
      Width           =   2295
   End
   Begin CommandButton cmdMakeEngine 
      Caption         =   "Build Engines"
      Height          =   375
      Left            =   240
      TabIndex        =   33
      Top             =   5640
      Width           =   2295
   End
   Begin CommandButton cmdBuild 
      Caption         =   "Build Ship"
      Enabled         =   0
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "MS Sans Serif"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   495
      Left            =   5160
      TabIndex        =   32
      Top             =   5040
      Width           =   1575
   End
   Begin CommandButton cmdNoBuild 
      Caption         =   "Do Not Build"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "MS Sans Serif"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Left            =   5160
      TabIndex        =   31
      Top             =   5640
      Width           =   1575
   End
   Begin CommandButton cmdTorp 
      Caption         =   "&Torpedoes"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   8.25
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   255
      Left            =   3240
      TabIndex        =   26
      Top             =   3120
      Width           =   975
   End
   Begin CommandButton cmdBeam 
      Caption         =   "&Beams"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   8.25
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   255
      Left            =   3240
      TabIndex        =   25
      Top             =   2760
      Width           =   975
   End
   Begin CommandButton cmdEngine 
      Caption         =   "&Engines"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   8.25
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   255
      Left            =   3240
      TabIndex        =   24
      Top             =   2400
      Width           =   975
   End
   Begin Label Label8 
      BackStyle       =   0
      Caption         =   "Engines:"
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Left            =   5040
      TabIndex        =   48
      Top             =   1320
      Width           =   855
   End
   Begin Label lblEngineCount 
      Alignment       =   2
      BackColor       =   &H00000000&
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   6000
      TabIndex        =   47
      Top             =   1320
      Width           =   735
   End
   Begin Label lblTech 
      Alignment       =   2
      BackColor       =   &H00000000&
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   6000
      TabIndex        =   46
      Top             =   1560
      Width           =   735
   End
   Begin Label Label6 
      BackStyle       =   0
      Caption         =   "Tech: "
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Left            =   5040
      TabIndex        =   45
      Top             =   1560
      Width           =   855
   End
   Begin Label lblMaxTube 
      Alignment       =   2
      BackColor       =   &H00000000&
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   6000
      TabIndex        =   30
      Top             =   1080
      Width           =   735
   End
   Begin Label lblMaxBeam 
      Alignment       =   2
      BackColor       =   &H00000000&
      Caption         =   " "
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   6000
      TabIndex        =   44
      Top             =   840
      Width           =   735
   End
   Begin Label lblMaxCargo 
      Alignment       =   2
      BackColor       =   &H00000000&
      Caption         =   " "
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   6000
      TabIndex        =   43
      Top             =   600
      Width           =   735
   End
   Begin Label lblMaxFuel 
      Alignment       =   2
      BackColor       =   &H00000000&
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   6000
      TabIndex        =   42
      Top             =   360
      Width           =   735
   End
   Begin Label lblMass 
      Alignment       =   2
      BackColor       =   &H00000000&
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   6000
      TabIndex        =   41
      Top             =   120
      Width           =   735
   End
   Begin Line Line2 
      BorderColor     =   &H0000FF00&
      X1              =   208
      X2              =   456
      Y1              =   232
      Y2              =   232
   End
   Begin Line Line1 
      BorderColor     =   &H0000FF00&
      X1              =   208
      X2              =   456
      Y1              =   128
      Y2              =   128
   End
   Begin Label Label5 
      BackStyle       =   0
      Caption         =   "Tubes:"
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Left            =   5040
      TabIndex        =   40
      Top             =   1080
      Width           =   615
   End
   Begin Label Label1 
      BackStyle       =   0
      Caption         =   "Beams:"
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Left            =   5040
      TabIndex        =   39
      Top             =   840
      Width           =   615
   End
   Begin Label lblHullCount 
      Alignment       =   2
      BackStyle       =   0
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Left            =   120
      TabIndex        =   37
      Top             =   4920
      Width           =   3015
   End
   Begin Image imgRaceSim 
      Height          =   1575
      Left            =   3240
      Top             =   3600
      Width           =   1815
   End
   Begin Label lblTorp 
      BackStyle       =   0
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Left            =   4320
      TabIndex        =   29
      Top             =   3120
      Width           =   2415
   End
   Begin Label lblBeam 
      BackStyle       =   0
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Left            =   4320
      TabIndex        =   28
      Top             =   2760
      Width           =   2415
   End
   Begin Label lblEngine 
      BackStyle       =   0
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Left            =   4320
      TabIndex        =   27
      Top             =   2400
      Width           =   2415
   End
   Begin Label Label4 
      BackStyle       =   0
      Caption         =   "Cargo:"
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Left            =   5040
      TabIndex        =   23
      Top             =   600
      Width           =   615
   End
   Begin Label Label3 
      BackStyle       =   0
      Caption         =   "Max Fuel:"
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Left            =   5040
      TabIndex        =   22
      Top             =   360
      Width           =   855
   End
   Begin Label Label2 
      BackStyle       =   0
      Caption         =   "Mass:"
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Left            =   5040
      TabIndex        =   21
      Top             =   120
      Width           =   495
   End
   Begin Label lblHullName 
      BackStyle       =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   3240
      TabIndex        =   20
      Top             =   2040
      Width           =   3495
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
      Left            =   120
      TabIndex        =   19
      Top             =   4200
      Width           =   3000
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
      Left            =   120
      TabIndex        =   18
      Top             =   3960
      Width           =   3000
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
      Left            =   120
      TabIndex        =   17
      Top             =   3720
      Width           =   3000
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
      Left            =   120
      TabIndex        =   16
      Top             =   4440
      Width           =   3000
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
      Left            =   120
      TabIndex        =   15
      Top             =   3480
      Width           =   3000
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
      Left            =   120
      TabIndex        =   14
      Top             =   3240
      Width           =   3000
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
      Left            =   120
      TabIndex        =   13
      Top             =   3000
      Width           =   3000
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
      Left            =   120
      TabIndex        =   12
      Top             =   2760
      Width           =   3000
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
      Left            =   120
      TabIndex        =   11
      Top             =   2520
      Width           =   3000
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
      Left            =   120
      TabIndex        =   10
      Top             =   2280
      Width           =   3000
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
      Left            =   120
      TabIndex        =   9
      Top             =   2040
      Width           =   3000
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
      Left            =   120
      TabIndex        =   8
      Top             =   1800
      Width           =   3000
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
      Left            =   120
      TabIndex        =   7
      Top             =   1560
      Width           =   3000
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
      Left            =   120
      TabIndex        =   6
      Top             =   1320
      Width           =   3000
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
      Left            =   120
      TabIndex        =   5
      Top             =   1080
      Width           =   3000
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
      Left            =   120
      TabIndex        =   4
      Top             =   840
      Width           =   3000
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
      Left            =   120
      TabIndex        =   3
      Top             =   600
      Width           =   3000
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
      Left            =   120
      TabIndex        =   2
      Top             =   360
      Width           =   3000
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
      Left            =   120
      TabIndex        =   1
      Top             =   120
      Width           =   3000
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
      Left            =   120
      TabIndex        =   0
      Top             =   4680
      Width           =   3000
   End
   Begin Image imgShip 
      Height          =   1575
      Left            =   3240
      Top             =   120
      Width           =   1695
   End
End
' --------------------------------------------------------------------------
' MAKESHIP.FRM - Starbase starship assembly order dialog
' --------------------------------------------------------------------------
DefInt A-Z
Dim mVa1A As Integer
Dim mVa1C As Integer
Dim mVa1E As Integer
Dim mVa20 As Integer
Dim mVa22 As Integer
Dim mVa24 As Integer
Dim mi26 As Integer
Sub cmdBeam_Click ()
   If mVa1A > 0 Then
      Ans = mVa1A
      frmPickBeam.Show 1
      mVa1E = Ans
      mVa20 = NumV
      Unload frmPickBeam
      ShowStored
   End If
End Sub

Sub cmdBuild_Click ()

   If mVa1A > 0 Then
      If mVa1C > 0 Then
         Base1.BuildHull = mVa1A
         Base1.BuildEngn = mVa1C
         Base1.BuildBeam = mVa1E
         Base1.BuildBeamN = mVa20
         Base1.BuildTube = mVa24
         Base1.BuildTubeN = mVa22
         Base1.BuildFight = 0
         For iV1 = 1 To 9
            Base1.Engine(iV1) = guGaB44.E(iV1)
         Next iV1
         For iV1 = 1 To 20
            Base1.HullNo(iV1) = guGaB44.H(iV1)
         Next iV1
         For iV1 = 1 To 10
            Base1.BeamSt(iV1) = guGaB44.B(iV1)
            Base1.TubeSt(iV1) = guGaB44.T(iV1)
         Next iV1
         Plan1.Dura = guGaB44.Dura
         Plan1.Trit = guGaB44.Trit
         Plan1.Moly = guGaB44.Moly
         Plan1.Money = guGaB44.Mc
      End If
   End If
   XLoadBaseD giGa1102(giGa111A)
   UpdPlanData2 giGa111A
   gsG1B02 = " Blue 29"
   WarnBase giGa1146(giGa111A)
   mVa1A = 0
   mVa1C = 0
   mVa1E = 0
   mVa20 = 0
   mVa22 = 0
   mVa24 = 0
   imgShip.Picture = LoadPicture("")
   If Base1.BuildHull > 0 Then
      iV2 = giGa115C(Base1.BuildHull)
      i3 = gu11A6(iV2).Pic
      GetBmpA i3
      frmSbase.imgBuild = LoadPicture(gsGa11F2 + "temp.bmp")
   Else
      frmSbase.imgBuild = LoadPicture("")
   End If
   frmSbase.cmdUpDateTech = True
   Stat(14) = 0
   Unload frmMakeShip
End Sub

Sub cmdEngine_Click ()
   If mVa1A > 0 Then
      Ans = mVa1A
      frmPickEngine.Show 1
      mVa1C = Ans
      Unload frmPickEngine
      ShowStored
   End If
End Sub

Sub cmdHelp_Click ()
   DoHp Building_of_Starship_Hulls
End Sub

Sub cmdMakeBeam_Click ()
   Ans = 1
   frmMakeWeap.Show 1
   Unload frmMakeWeap
End Sub

Sub cmdMakeEngine_Click ()
   frmMakeEng.Show 1
   Unload frmMakeEng
End Sub

Sub cmdMakeHull_Click ()
   frmMakeHull.Show 1
   Unload frmMakeHull
   UpdateShipOrder
End Sub

Sub cmdMakeTorp_Click ()
   Ans = 0
   frmMakeWeap.Show 1
   Unload frmMakeWeap
End Sub

Sub cmdNoBuild_Click ()
   Unload frmMakeShip
End Sub

Sub cmdTorp_Click ()
   If mVa1A > 0 Then
      Ans = mVa1A
      frmPickTorp.Show 1
      mVa24 = Ans
      mVa22 = NumV
      Unload frmPickTorp
      ShowStored
   End If
End Sub

Sub cmdUndo_Click ()
   mVa1A = 0
   mVa1C = 0
   mVa1E = 0
   mVa20 = 0
   mVa22 = 0
   mVa24 = 0
   RefreshBuild
   Sig 12
   imgShip.Picture = LoadPicture("")
   If Stat(1) = 1 Then
      frmPlanet.lblEleD = ZFmt(Str(guGaB44.Dura))
      frmPlanet.lblEleT = ZFmt(Str(guGaB44.Trit))
      frmPlanet.lblEleM = ZFmt(Str(guGaB44.Moly))
      frmPlanet.lblMoney = ZFmt(Str(guGaB44.Mc))
   End If
   frmSbase.cmdUpDateTech = True
   frmSbase.lblMoney.Caption = "MC: " + ZFmt(Str(guGaB44.Mc))
End Sub

Sub cmdUpdate_Click ()
   If Base1.BuildHull > 0 Then
      frmCancelShip.Show 1
      Unload frmCancelShip
      If Ans = 1 Then
         frmMakeShip.Hide
         Stat(14) = -1
         mi26 = 1
         Exit Sub
      End If
      mi26 = 0
      Base1.BuildHull = 0
      Base1.BuildEngn = 0
      Base1.BuildBeam = 0
      Base1.BuildBeamN = 0
      Base1.BuildTube = 0
      Base1.BuildTubeN = 0
      Base1.BuildFight = 0
      mVa1A = 0
      mVa1C = 0
      mVa1E = 0
      mVa20 = 0
      mVa22 = 0
      mVa24 = 0
   End If
   RefreshBuild
End Sub

Sub Form_Activate ()
   FormActive = 1
End Sub

Sub Form_Load ()
   frmMakeShip.Move Px(14), Py(14)
End Sub

Sub Form_Unload (Cancel As Integer)


   If mi26 = 0 Then
      If Base1.BuildHull > 0 Then
         iV1 = giGa115C(Base1.BuildHull)
         iV2 = gu11A6(iV1).Pic
         GetBmpA iV2
         frmSbase.imgBuild = LoadPicture(gsGa11F2 + "temp.bmp")
      Else
         frmSbase.imgBuild = LoadPicture("")
      End If
      mVa1A = 0
      mVa1C = 0
      mVa1E = 0
      mVa20 = 0
      mVa22 = 0
      mVa24 = 0
      For i3 = 1 To 9
         Base1.Engine(i3) = guGaB44.E(i3)
      Next i3
      For i3 = 1 To 20
         Base1.HullNo(i3) = guGaB44.H(i3)
      Next i3
      For i3 = 1 To 10
         Base1.BeamSt(i3) = guGaB44.B(i3)
         Base1.TubeSt(i3) = guGaB44.T(i3)
      Next i3
      Plan1.Dura = guGaB44.Dura
      Plan1.Trit = guGaB44.Trit
      Plan1.Moly = guGaB44.Moly
      Plan1.Money = guGaB44.Mc
      XLoadBaseD giGa1102(giGa111A)
      UpdPlanData2 giGa111A
      gsG1B02 = " Blue 30"
      If giGa1146(giGa111A) > 0 Then WarnBase giGa1146(giGa111A)
      imgShip.Picture = LoadPicture("")
      Px(14) = Left
      Py(14) = Top
      Stat(14) = 0
      If Stat(1) = 1 Then
         frmPlanet.lblEleD = ZFmt(Str(Plan1.Dura))
         frmPlanet.lblEleT = ZFmt(Str(Plan1.Trit))
         frmPlanet.lblEleM = ZFmt(Str(Plan1.Moly))
         frmPlanet.lblMoney = ZFmt(Str(Plan1.Money))
         frmPlanet.lblEleS = ZFmt(Str(Plan1.Supp))
      End If
      frmSbase.lblMoney = "MC: " + ZFmt(Str(Plan1.Money))
      frmSbase.lblEleS = "Sup: " + ZFmt(Str(Plan1.Supp))
      frmSbase.cmdUpDateTech = True
   End If
   Set frmMakeShip = Nothing
End Sub

Sub lblHull_Click (Index As Integer)
   iV2 = Index
   i3 = giGa115C(iV2)
   If i3 > 0 Then
      If Base1.HTech >= gu11A6(i3).Tech Then
         If guGaB44.H(iV2) > 0 Then
            If mVa1A > 0 Then
               lblHull(mVa1A).BackColor = QBColor(0)
            End If
            If mVa1A <> iV2 Then
               mVa1C = 0
               mVa1E = 0
               mVa20 = 0
               mVa22 = 0
               mVa24 = 0
               s1$ = gsGa11F2 + "bmp\vpl" + Trim(Str(gu11A6(i3).Pic)) + ".bmp"
               If giG1B06 = False Then imgShip.Picture = LoadPicture(s1$)
            End If
            mVa1A = iV2
            lblHull(mVa1A).BackColor = QBColor(7)
            ShowStored
         End If
      End If
   End If
End Sub

Sub lblHull_DblClick (Index As Integer)
   cmdMakeHull = True
End Sub

' Sub RefreshBuild - Refresh Build
Sub RefreshBuild ()
   For iV1 = 1 To 10
      guGaB44.B(iV1) = Base1.BeamSt(iV1)
      guGaB44.T(iV1) = Base1.TubeSt(iV1)
   Next iV1
   For iV1 = 1 To 9
      guGaB44.E(iV1) = Base1.Engine(iV1)
   Next iV1
   For iV1 = 1 To 20
      guGaB44.H(iV1) = Base1.HullNo(iV1)
   Next iV1
   For iV1 = 1 To 20
      lblHull(iV1).BackColor = QBColor(0)
   Next iV1
   guGaB44.Dura = Plan1.Dura
   guGaB44.Trit = Plan1.Trit
   guGaB44.Moly = Plan1.Moly
   guGaB44.Mc = Plan1.Money
   Select Case gi10EA
      Case 1
         iV2 = 21
      Case 2
         iV2 = 48
      Case 3
         iV2 = 52
      Case 4
         iV2 = 71
      Case 5
         iV2 = 83
      Case 6
         iV2 = 93
      Case 7
         iV2 = 94
      Case 8
         iV2 = 115
      Case 9
         iV2 = 126
      Case 10
         iV2 = 138
      Case 11
         iV2 = 151
   End Select
   s1$ = gsGa11F2 + "bmp\vpl" + LTrim$(Str(iV2)) + ".bmp"
   If giG1B06 = False Then imgRaceSim.Picture = LoadPicture(s1$)
   UpdateShipOrder
   ShowStored
   cmdBuild.Enabled = False
End Sub

' Sub ShowStored - Show Stored
Sub ShowStored ()
   If mVa1A > 0 Then
      iV1 = giGa115C(mVa1A)
      If iV1 > 0 Then
         iV2 = guGaB44.H(mVa1A)
         If iV2 = 1 Then
            lblHullCount.Caption = " 1 hull in storage"
         Else
            lblHullCount.Caption = Str(iV2) + " hulls in storage"
         End If
         If iV2 > 0 Then lblHullCount.Visible = True
         lblHullName.Caption = gu11A6(iV1).Nm
         lblMass.Caption = gu11A6(iV1).Mass
         lblMaxFuel.Caption = gu11A6(iV1).Neut
         lblMaxCargo.Caption = gu11A6(iV1).Cargo
         lblTech.Caption = gu11A6(iV1).Tech
         lblEngineCount.Caption = gu11A6(iV1).Engines
         i3 = gu11A6(iV1).Tube
         lblMaxTube.Caption = Str(i3)
         If i3 > 0 Then
            cmdTorp.Enabled = True
            cmdTorp.Visible = True
            If mVa24 > 0 Then
               lblTorp.Caption = Str(mVa22) + " " + gu118E(mVa24).Nm
            Else
               lblTorp.Caption = "Needed"
            End If
         Else
            cmdTorp.Enabled = False
            lblTorp.Caption = ""
         End If
         i4 = gu11A6(iV1).BeamTy
         lblMaxBeam.Caption = Str(i4)
         If i4 > 0 Then
            cmdBeam.Enabled = True
            If mVa1E > 0 Then
               lblBeam.Caption = Str(mVa20) + " " + gu11BE(mVa1E).Nm
            Else
               lblBeam.Caption = "Needed"
            End If
         Else
            cmdBeam.Enabled = False
            lblBeam.Caption = ""
         End If
         i5 = gu11A6(iV1).Bays
         If i5 > 0 Then
            cmdTorp.Visible = False
            If i5 > 1 Then
               lblTorp.Caption = Str(i5) + " Fighter Bays"
            Else
               lblTorp.Caption = " 1 Fighter Bay"
            End If
         End If
         i6 = gu11A6(iV1).Engines
         cmdEngine.Enabled = True
         If mVa1C = 0 Then
            If i6 > 1 Then
               lblEngine.Caption = "Needs Engines"
            Else
               lblEngine.Caption = "Needs Engine"
            End If
            cmdBuild.Enabled = False
         Else
            cmdBuild.Enabled = True
            lblEngine.Caption = Str(gu11A6(iV1).Engines) + " " + gu1176(mVa1C).Nm
         End If
      End If
   Else
      lblHullCount.Visible = False
      lblMass.Caption = "---"
      lblMaxFuel.Caption = "---"
      lblMaxCargo.Caption = "---"
      lblEngine.Caption = ""
      lblBeam.Caption = ""
      lblTorp.Caption = ""
      cmdTorp.Enabled = False
      cmdEngine.Enabled = False
      cmdBeam.Enabled = False
      cmdTorp.Visible = True
      lblHullName.Caption = "No Hull Selected"
      lblMaxTube.Caption = "---"
      lblMaxBeam.Caption = "---"
      lblTech.Caption = "---"
      lblEngineCount.Caption = "---"
   End If
End Sub

' Sub UpdateShipOrder - Update Ship Order
Sub UpdateShipOrder ()
   For iV1 = 1 To 20
      If giGa115C(iV1) > 0 Then
         iV2 = giGa115C(iV1)
         lblHull(iV1).Caption = Trim(gu11A6(iV2).Nm)
         If Base1.HTech >= gu11A6(iV2).Tech Then
            If guGaB44.H(iV1) > 0 Then
               lblHull(iV1).ForeColor = QBColor(10)
            Else
               lblHull(iV1).ForeColor = QBColor(6)
            End If
         Else
            lblHull(iV1).ForeColor = QBColor(8)
         End If
      End If
   Next iV1
End Sub

