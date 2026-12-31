VERSION 2.00
Begin Form frmWayPoint 
   AutoRedraw      =   -1
   BackColor       =   &H00000000&
   BorderStyle     =   3
   Caption         =   "Set Waypoint"
   ClientHeight    =   6795
   ClientLeft      =   105
   ClientTop       =   345
   ClientWidth     =   9405
   Height          =   7200
   Icon            =   WAYPNT.FRX:0000
   KeyPreview      =   -1
   Left            =   45
   LinkTopic       =   "Form1"
   MaxButton       =   0
   MinButton       =   0
   ScaleMode       =   3
   Top             =   0
   Width           =   9525
   Begin sivbLB lblOBJNAME 
      Alignment       =   1
      BackColor       =   &H00808080&
      BackgroundStyle =   1
      BorderEffect    =   2
      BorderStyle     =   1
      ChiselColor     =   &H00000000&
      ChiselText      =   1
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   8.25
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      LabelStyle      =   0
      Left            =   2520
      TabIndex        =   32
      Top             =   6480
      Width           =   4215
      WordWrap        =   0
   End
   Begin sivbLB lblXY 
      Alignment       =   1
      BackColor       =   &H00808080&
      BackgroundStyle =   1
      BorderEffect    =   2
      BorderStyle     =   1
      ChiselColor     =   &H00000000&
      ChiselText      =   1
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   285
      LabelStyle      =   0
      Left            =   2520
      TabIndex        =   33
      Top             =   6150
      Width           =   3495
      WordWrap        =   0
   End
   Begin SSCommand cmdClose 
      Height          =   495
      Left            =   8040
      Picture         =   WAYPNT.FRX:0302
      TabIndex        =   37
      Top             =   6270
      Width           =   1335
   End
   Begin CommandButton cmdHyper 
      Caption         =   "&Hyper"
      Height          =   375
      Left            =   8280
      TabIndex        =   36
      Top             =   600
      Width           =   1095
   End
   Begin CommandButton cmdLock 
      Caption         =   "&Clear 1"
      Height          =   375
      Left            =   8280
      TabIndex        =   11
      Top             =   1440
      Visible         =   0
      Width           =   1095
   End
   Begin CommandButton cmdClear 
      Caption         =   "Clear &All"
      Height          =   375
      Left            =   6840
      TabIndex        =   18
      Top             =   6360
      Width           =   1095
   End
   Begin CommandButton cmdUpdateScroll 
      Caption         =   "update"
      Enabled         =   0
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   6
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   255
      Left            =   1920
      TabIndex        =   34
      Top             =   6600
      Visible         =   0
      Width           =   495
   End
   Begin CommandButton cmdMainXY 
      Caption         =   "&Enter (X,Y)"
      Height          =   375
      Left            =   8280
      TabIndex        =   10
      Top             =   120
      Width           =   1095
   End
   Begin Timer Timer1 
      Enabled         =   0
      Interval        =   1300
      Left            =   1680
      Top             =   6720
   End
   Begin SSPanel PanLock 
      AutoSize        =   3
      BackColor       =   &H00000000&
      BevelOuter      =   0
      BorderWidth     =   1
      ForeColor       =   &H0000FF00&
      Height          =   855
      Left            =   120
      TabIndex        =   22
      Top             =   6000
      Width           =   2175
      Begin OptionButton optNone 
         BackColor       =   &H00000000&
         Caption         =   "&No Lock"
         ForeColor       =   &H0000FFFF&
         Height          =   255
         Left            =   240
         TabIndex        =   2
         Top             =   480
         Width           =   1215
      End
      Begin OptionButton optPlanet 
         BackColor       =   &H00000000&
         Caption         =   "Lock onto &planet"
         ForeColor       =   &H0000FFFF&
         Height          =   255
         Left            =   240
         TabIndex        =   1
         Top             =   240
         Value           =   -1
         Width           =   1935
      End
      Begin OptionButton optShip 
         BackColor       =   &H00000000&
         Caption         =   "Lock onto &ship"
         ForeColor       =   &H0000FFFF&
         Height          =   255
         Left            =   240
         TabIndex        =   0
         Top             =   0
         Width           =   1815
      End
   End
   Begin SSPanel panAUX 
      BevelInner      =   2
      BevelWidth      =   3
      BorderWidth     =   2
      ForeColor       =   &H00FFFFFF&
      Height          =   3975
      Left            =   6120
      TabIndex        =   20
      Top             =   2280
      Visible         =   0
      Width           =   3255
      Begin sivbLB lblWPN 
         Alignment       =   1
         BackColor       =   &H00FF8080&
         BackgroundStyle =   1
         BorderEffect    =   2
         BorderStyle     =   1
         Caption         =   "1"
         ChiselColor     =   &H00000000&
         ChiselText      =   1
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   12
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H000000FF&
         Height          =   495
         LabelStyle      =   0
         Left            =   1080
         TabIndex        =   24
         Top             =   1920
         Width           =   495
         WordWrap        =   0
      End
      Begin sivbLB csLabel1 
         Alignment       =   1
         BackColor       =   &H00C0C0C0&
         BackgroundStyle =   1
         BorderEffect    =   0
         BorderStyle     =   0
         Caption         =   "Auto Waypoint"
         ChiselColor     =   &H00404040&
         ChiselText      =   2
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   12
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H000000C0&
         Height          =   255
         LabelStyle      =   0
         Left            =   600
         TabIndex        =   21
         Top             =   120
         Width           =   1935
         WordWrap        =   0
      End
      Begin sivbLB lblFcode 
         Alignment       =   1
         BackColor       =   &H00C0C0C0&
         BackgroundStyle =   1
         BorderEffect    =   2
         BorderStyle     =   1
         Caption         =   "lblFcode"
         ChiselText      =   1
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   15
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FF0000&
         Height          =   375
         LabelStyle      =   0
         Left            =   240
         TabIndex        =   30
         Top             =   2640
         Width           =   1215
         WordWrap        =   0
      End
      Begin sivbLB lblTask 
         Alignment       =   1
         BackColor       =   &H00C0C0C0&
         BackgroundStyle =   1
         BorderEffect    =   2
         BorderStyle     =   1
         ChiselText      =   1
         Height          =   255
         LabelStyle      =   0
         Left            =   240
         TabIndex        =   31
         Top             =   1560
         Width           =   2775
         WordWrap        =   0
      End
      Begin sivbLB lblAuxMission 
         Alignment       =   1
         BackColor       =   &H00C0C0C0&
         BackgroundStyle =   1
         BorderEffect    =   2
         BorderStyle     =   1
         ChiselText      =   1
         Height          =   255
         LabelStyle      =   0
         Left            =   240
         TabIndex        =   29
         Top             =   1200
         Width           =   2775
         WordWrap        =   0
      End
      Begin sivbLB lblMission 
         Alignment       =   1
         BackColor       =   &H00C0C0C0&
         BackgroundStyle =   1
         BorderEffect    =   2
         BorderStyle     =   1
         ChiselText      =   1
         Height          =   255
         LabelStyle      =   0
         Left            =   240
         TabIndex        =   28
         Top             =   840
         Width           =   2775
         WordWrap        =   0
      End
      Begin sivbLB lblY 
         Alignment       =   1
         BackColor       =   &H00C0C0C0&
         BackgroundStyle =   1
         BorderEffect    =   2
         BorderStyle     =   1
         ChiselText      =   1
         Height          =   255
         LabelStyle      =   0
         Left            =   1680
         TabIndex        =   27
         Top             =   480
         Width           =   1335
         WordWrap        =   0
      End
      Begin sivbLB lblX 
         Alignment       =   1
         BackColor       =   &H00C0C0C0&
         BackgroundStyle =   1
         BorderEffect    =   2
         BorderStyle     =   1
         ChiselText      =   1
         Height          =   255
         LabelStyle      =   0
         Left            =   240
         TabIndex        =   26
         Top             =   480
         Width           =   1335
         WordWrap        =   0
      End
      Begin CommandButton cmdFcode 
         Caption         =   "Friendly Code"
         Height          =   255
         Left            =   1680
         TabIndex        =   15
         Top             =   2760
         Width           =   1335
      End
      Begin CommandButton cmdTask 
         Caption         =   "Task"
         Height          =   255
         Left            =   1680
         TabIndex        =   14
         Top             =   2400
         Width           =   1335
      End
      Begin CommandButton cmdMIssion 
         Caption         =   "Mission"
         Height          =   255
         Left            =   1680
         TabIndex        =   13
         Top             =   2160
         Width           =   1335
      End
      Begin CommandButton cmdXY 
         Caption         =   "Enter (x,y)"
         Height          =   255
         Left            =   1680
         TabIndex        =   12
         Top             =   1920
         Width           =   1335
      End
      Begin SSPanel Panel3D1 
         BevelInner      =   1
         BevelOuter      =   1
         BorderWidth     =   1
         Caption         =   "Panel3D1"
         ForeColor       =   &H00C0C0C0&
         Height          =   735
         Left            =   120
         TabIndex        =   25
         Top             =   3120
         Width           =   3015
         Begin SSOption optDEL 
            Caption         =   "Delete when completed"
            ForeColor       =   &H00000000&
            Height          =   255
            Left            =   360
            TabIndex        =   17
            Top             =   360
            Value           =   -1
            Width           =   2415
         End
         Begin SSOption optPOP 
            Caption         =   "Repeat when completed"
            ForeColor       =   &H00000000&
            Height          =   255
            Left            =   360
            TabIndex        =   16
            TabStop         =   0
            Top             =   120
            Width           =   2415
         End
      End
      Begin CheckBox chkOnOff 
         BackColor       =   &H00C0C0C0&
         Caption         =   "Off"
         ForeColor       =   &H00000000&
         Height          =   255
         Left            =   240
         TabIndex        =   23
         Top             =   2280
         Width           =   1335
      End
      Begin Line Line1 
         BorderColor     =   &H00FF0000&
         BorderWidth     =   15
         X1              =   1560
         X2              =   1800
         Y1              =   2880
         Y2              =   2880
      End
      Begin Shape shpONOFF 
         BackColor       =   &H0000FF00&
         BackStyle       =   1
         Height          =   255
         Left            =   240
         Top             =   1920
         Width           =   735
      End
   End
   Begin SSPanel panWP 
      BevelInner      =   2
      BevelWidth      =   3
      BorderWidth     =   2
      FloodColor      =   &H00FF8080&
      ForeColor       =   &H00C0C0C0&
      Height          =   2175
      Left            =   6120
      TabIndex        =   19
      Top             =   0
      Width           =   2055
      Begin OptionButton optAW 
         BackColor       =   &H00C0C0C0&
         Caption         =   "6 Auto Waypoint"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H000000FF&
         Height          =   255
         HelpContextID   =   6
         Index           =   6
         Left            =   240
         TabIndex        =   9
         Top             =   1680
         Width           =   1695
      End
      Begin OptionButton optAW 
         BackColor       =   &H00C0C0C0&
         Caption         =   "5 Auto Waypoint"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H000000FF&
         Height          =   255
         HelpContextID   =   5
         Index           =   5
         Left            =   240
         TabIndex        =   8
         Top             =   1440
         Width           =   1695
      End
      Begin OptionButton optAW 
         BackColor       =   &H00C0C0C0&
         Caption         =   "4 Auto Waypoint"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H000000FF&
         Height          =   255
         HelpContextID   =   4
         Index           =   4
         Left            =   240
         TabIndex        =   7
         Top             =   1200
         Width           =   1695
      End
      Begin OptionButton optAW 
         BackColor       =   &H00C0C0C0&
         Caption         =   "3 Auto Waypoint"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H000000FF&
         Height          =   255
         HelpContextID   =   3
         Index           =   3
         Left            =   240
         TabIndex        =   6
         Top             =   960
         Width           =   1695
      End
      Begin OptionButton optAW 
         BackColor       =   &H00C0C0C0&
         Caption         =   "2 Auto Waypoint"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H000000FF&
         Height          =   255
         Index           =   2
         Left            =   240
         TabIndex        =   5
         Top             =   720
         Width           =   1695
      End
      Begin OptionButton optAW 
         BackColor       =   &H00C0C0C0&
         Caption         =   "1 Auto Waypoint "
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H000000C0&
         Height          =   255
         Index           =   1
         Left            =   240
         TabIndex        =   4
         Top             =   480
         Width           =   1695
      End
      Begin OptionButton optMain 
         BackColor       =   &H00C0C0C0&
         Caption         =   "&Main Waypoint"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FF0000&
         Height          =   375
         Left            =   240
         TabIndex        =   3
         Top             =   120
         Value           =   -1
         Width           =   1695
      End
   End
   Begin Label lblAuxDX 
      Alignment       =   2
      BackColor       =   &H00000000&
      BorderStyle     =   1
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   8280
      TabIndex        =   35
      Top             =   1920
      Visible         =   0
      Width           =   975
   End
End
' --------------------------------------------------------------------------
' WAYPNT.FRM - Ship waypoint and intercept target info panel
' --------------------------------------------------------------------------
DefInt A-Z
Sub chkOnOff_Click ()



   If chkOnOff.Tag = "noloopX" Then Exit Sub
   iValue000001 = guF72.Used(Obj)
   iValue000001 = chkOnOff.Value
   If iValue000001 <> 0 Then iValue000001 = 1
   guF72.Used(Obj) = iValue000001
   If guF72.Used(Obj) = 1 Then
      If guDA4.XDis <> 0 Or guDA4.YDis <> 0 Then
         guDA4.XDis = 0
         guDA4.YDis = 0
         giG134E(giGa1118) = 0
         giG1364(giGa1118) = 0
         Sig 2
         If Stat(5) = 1 Then
            MapPickPt 2
            WDrawSh
            ShowOrbitLs
         End If
         If Stat(7) = 1 Then
            If frmChartPan.chkWayPoint.Value = True Then
               gi1D92 = 1
            End If
         End If
      End If
      chkOnOff.Caption = "ON"
      shpONOFF.BackColor = QBColor(10)
      If guF72.XPos(Obj) = 0 Then
         guF72.XPos(Obj) = guDA4.XPosn
         guF72.YPos(Obj) = guDA4.YPosn
      End If
   Else
      chkOnOff.Caption = "OFF"
      shpONOFF.BackColor = QBColor(12)
   End If
   WayPntShow
End Sub

Sub cmdClear_Click ()
   PrefReadData giGa1118
   For iValue000001 = 1 To 6
      guF72.Used(iValue000001) = 0
      guF72.XPos(iValue000001) = guDA4.XPosn
      guF72.YPos(iValue000001) = guDA4.YPosn
      guF72.Mission(iValue000001) = 0
      guF72.AuxMission(iValue000001) = 0
      guF72.FCode(iValue000001) = "   "
      guF72.Warp(iValue000001) = 0
      guF72.Repeat(iValue000001) = 0
   Next iValue000001
   UpdSbaseDat2 giGa1118
   Obj = 0
   UpdWayPointS 0
   optMain.Value = True
End Sub

Sub cmdClose_Click ()
   iValue000001 = 0
   For iValue000002 = 1 To 6
      If guF72.Used(iValue000002) = 1 Then
         iValue000001 = 1
      End If
   Next iValue000002
   If iValue000001 = 1 Then frmShip.ledAuto.Visible = True
   UpdWayPointS 0
   Stat(10) = 0
   Unload frmWayPoint
   If Stat(7) = 1 Then gi1D92 = 1
End Sub

Sub cmdFcode_Click ()
   frmFcode.Tag = "AuxX"
   MsgTxt = guF72.FCode(Obj)
   Ans = 0
   frmFcode.Show 1
   frmFcode.Tag = ""
   lblFcode.Caption = guF72.FCode(Obj)
End Sub

Sub cmdHyper_Click ()
    frmHyper.Show
    frmHyper.Move Left, Top
    If Left < 0 Or Top < 0 Then
       frmHyper.Move 0, 0
    End If
End Sub

Sub cmdLock_Click ()
   If Obj > 0 Then
      guF72.Used(Obj) = 0
      guF72.XPos(Obj) = guDA4.XPosn
      guF72.YPos(Obj) = guDA4.YPosn
      guF72.Mission(Obj) = 0
      guF72.AuxMission(Obj) = 0
      guF72.FCode(Obj) = "   "
      guF72.Warp(Obj) = 0
      guF72.Repeat(Obj) = 0
   End If
   UpdWayPointS Obj
End Sub

Sub cmdMainXY_Click ()






   frmXY.Tag = "MainWPX"
   frmXY.Show 1
   iValue000001 = optShip.Value
   iValue000002 = optPlanet.Value
   iValue00003 = optNone.Value
   optNone.Value = True
   MapPickPt 1
   optShip.Value = iValue000001
   optPlanet.Value = iValue000002
   optNone.Value = iValue00003
   For iValue00004 = 1 To 500
      If guDA4.XDis + guDA4.XPosn = giGa104C(iValue00004) Then
         If guDA4.YDis + guDA4.YPosn = giGa1062(iValue00004) Then
            frmWayPoint.lblOBJNAME.Caption = SClip(iValue00004) + "  (" + Str(iValue00004) + " )"
            frmWayPoint.lblOBJNAME.Visible = True
         End If
      End If
   Next iValue00004
   If Stat(5) = 1 Then
      MapPickPt 1
      WDrawSh
      ShowOrbitLs
   End If
   giG134E(giGa1118) = guDA4.XDis
   giG1364(giGa1118) = guDA4.YDis
   If Stat(7) = 1 Then
      If frmChartPan.chkWayPoint.Value = True Then
         gi1D92 = 1
      End If
   End If
End Sub

Sub cmdMIssion_Click ()
   Ans = 0
   guF72.AuxMission(Obj) = 0
   frmMIssion.Show 1
   iValue000001 = Ans
   iValue000002 = NumV
   iValue00003 = W2
   If Ans = 7 Then
      MsgTxt = "Enter Ship ID to TOW"
      frmGetInt.Show 1
      If NumV > 0 And NumV < 501 And NumV <> giGa1118 Then
         guF72.AuxMission(Obj) = NumV
      Else
         MsgTxt = "Warning: The ID Number that you gave is not a valid ship ID.  The ship ID's range from 1 to 500."
         If NumV = giGa1118 Then MsgTxt = "This ship can not TOW itself!"
         frmWarning.Show 1
         Ans = 0
      End If
   End If
   If Ans = 8 Then
      MsgTxt = "Enter Ship to Intercept"
      frmGetInt.Show 1
      If NumV > 0 And NumV < 501 And NumV <> giGa1118 Then
         guF72.AuxMission(Obj) = NumV
      Else
         MsgTxt = "Warning: The ID Number that you gave is not a valid ship ID.  The ship ID's range from 1 to 500."
         If NumV = giGa1118 Then MsgTxt = "This ship can not intercept itself!"
         frmWarning.Show 1
         Ans = 0
      End If
   End If
   guF72.Mission(Obj) = Ans
   If iValue000001 > 19 Then
      guF72.Mission(Obj) = iValue000001
      guF72.AuxMission(Obj) = iValue000002
      If iValue00003 > 0 And iValue000002 = 0 Then guF72.AuxMission(Obj) = iValue00003
   End If
   lblMission.Caption = ShpOrd(Ans)
   If NumV > 0 And Ans > 0 And (Ans = 7 Or Ans = 8) Then
      lblAuxMission.Caption = "Ship ID " + Str(NumV)
      lblAuxMission.Visible = True
   Else
      lblAuxMission.Visible = False
   End If
   Ans = 0
End Sub

Sub cmdTask_Click ()
   Stat(11) = 1
   frmTask.Show
   frmTask.cmdRefresh = True
End Sub

Sub cmdUpdateScroll_Click ()
   UpdWayPointS Ans
End Sub

Sub cmdXY_Click ()
   frmXY.Tag = "AuxX"
   frmXY.Move frmWayPoint.Left + 900, frmWayPoint.Top + 1200
   frmXY.Show 1
   frmXY.Tag = ""
   iValue000001 = optShip.Value
   iValue000002 = optPlanet.Value
   iValue00003 = optNone.Value
   optNone.Value = True
   WayPntShow
   optShip.Value = iValue000001
   optPlanet.Value = iValue000002
   optNone.Value = iValue00003
   For iValue00004 = 1 To 500
      If guF72.XPos(Obj) = giGa104C(iValue00004) Then
         If guF72.YPos(Obj) = giGa1062(iValue00004) Then
            frmWayPoint.lblOBJNAME.Caption = SClip(iValue00004) + "  (" + Str(iValue00005) + " )"
            frmWayPoint.lblOBJNAME.Visible = True
         End If
      End If
   Next iValue00004
End Sub

' Sub DrawW - Draw W
Sub DrawW ()
    Static mVarI000000DC As Integer
   iValue000001 = 200
   iValue000002 = 200
   mVarI000000DC = mVarI000000DC + 1
   If mVarI000000DC > 1 Then mVarI000000DC = 0
   iValue00003 = guF72.XPos(Obj) - giGa11FE
   iValue00004 = guF72.YPos(Obj) - giGa1200
   If Abs(iValue00003) < 200 And Abs(iValue00004) < 200 Then
      If guF72.Used(Obj) = 1 Then
         If mVarI000000DC = 1 Then
            iValue00005 = 15
         Else
            iValue00005 = 10
         End If
         frmWayPoint.Line (iValue000001 + iValue00003, iValue000002 - 10 - iValue00004)-(iValue000001 + iValue00003, iValue000002 + 10 - iValue00004), QBColor(iValue00005)
         frmWayPoint.Line (iValue000001 - 10 + iValue00003, iValue000002 - iValue00004)-(iValue000001 + iValue00003 + 10, iValue000002 - iValue00004), QBColor(iValue00005)
      Else
         If mVarI000000DC = 1 Then
            iValue00005 = 15
         Else
            iValue00005 = 12
         End If
         frmWayPoint.Line (iValue000001 + iValue00003, iValue000002 - 10 - iValue00004)-(iValue000001 + iValue00003, iValue000002 + 10 - iValue00004), QBColor(iValue00005)
         frmWayPoint.Line (iValue000001 - 10 + iValue00003, iValue000002 - iValue00004)-(iValue000001 + iValue00003 + 10, iValue000002 - iValue00004), QBColor(iValue00005)
      End If
   End If
End Sub

Sub Form_Activate ()
   sText000001$ = "TASK" + LTrim$(Str(gi10EA)) + ".DAT"
   iValue000001 = FreeFile
   Open gs11F6 + sText000001$ For Binary As iValue000001
      iValue000002 = LOF(iValue000001)
   Close iValue000001
   If iValue000002 < 40 Then
      guFDA.CTaxFlag = 0
      guFDA.CTaxMode = 0
      guFDA.CTaxVal1 = 0
      guFDA.CTaxVal2 = 0
      guFDA.NTaxFlag = 0
      guFDA.NTaxMode = 0
      guFDA.NTaxVal1A = 0
      guFDA.NTaxVal2 = 0
      For iValue00003 = 1 To 10
         guFDA.Nm = "Task " + Str$(iValue00003)
         XKeepTsk iValue00003
      Next iValue00003
   End If
   FormActive = 1
End Sub

Sub Form_KeyDown (KeyCode As Integer, Shift As Integer)
    Static mVarI000000102 As Integer








If mVarI000000102 = 1 Then Exit Sub
   mVarI000000102 = 1
   Select Case KeyCode
      Case &H25
         iValue000002 = -1
      Case &H26
         iValue00003 = 1
      Case &H27
         iValue000002 = 1
      Case &H28
         iValue00003 = -1
      Case 71
         Exit Sub
   End Select
   iValue00004 = 1
   If Shift = 1 Then iValue00004 = 10
   iValue00006 = 200
   iValue00007 = 200
   If optMain = True Then
      guDA4.XDis = guDA4.XDis + iValue000002 * iValue00004
      guDA4.YDis = guDA4.YDis + iValue00003 * iValue00004
      MapPickPt 0
      WDrawSh
      ShowOrbitLs
      giG134E(giGa1118) = guDA4.XDis
      giG1364(giGa1118) = guDA4.YDis
      If Stat(7) = 1 Then
         If frmChartPan.chkWayPoint.Value = True Then
            gi1D92 = 1
         End If
      End If
      If guDA4.XDis > 250 Then guDA4.XDis = 250
      If guDA4.XDis < -250 Then guDA4.XDis = -250
      If guDA4.YDis > 250 Then guDA4.YDis = 250
      If guDA4.YDis < -250 Then guDA4.YDis = -250
   End If
   If Obj > 0 Then
      guF72.XPos(Obj) = guF72.XPos(Obj) + iValue000002 * iValue00004
      guF72.YPos(Obj) = guF72.YPos(Obj) + iValue000002 * iValue00004
      WayPntShow
   End If
   If KeyCode = &H24 Then
     If frmRace.Visible = True Then frmRace.SetFocus
     If frmbutbar.Visible = True Then frmbutbar.SetFocus
   End If
   If KeyCode = &H1B Then
      cmdClose = True
   End If
   mVarI000000102 = 0
End Sub

Sub Form_KeyPress (KeyAscii As Integer)
   sText000001$ = LCase(Chr$(KeyAscii))
   Select Case sText000001$
      Case "s"
         optShip = True
      Case "p"
         optPlanet = True
      Case "n"
         optNone = True
      Case "a"
         cmdClear = True
      Case "g"
         cmdClose = True
         KeyAscii = 0
      Case "e"
         cmdMainXY = True
      Case "h"
         If cmdHyper.Visible = True Then
            cmdHyper = True
         End If
      Case "c"
         If cmdLock.Visible = True Then
            cmdLock = True
         End If
      Case "m"
         optMain = True
   End Select
End Sub

Sub Form_Load ()
   frmWayPoint.Move Px(10), Py(10)
End Sub

Sub Form_MouseDown (Button As Integer, Shift As Integer, X As Single, Y As Single)



   iValue000001 = 200
   iValue000002 = 200
   iValue00004 = 1 And Button
   iValue00005 = 2 And Button
   iValue00006 = 4 And Button
   iValue00007 = Int(X)
   iValue00008 = Int(Y)
   If iValue00007 > 410 Then Exit Sub
   If iValue00008 > 410 Then Exit Sub
   If iValue00004 = 1 And optMain = True Then
      guDA4.XDis = iValue00007 - iValue000001
      guDA4.YDis = iValue000002 - iValue00008
      MapPickPt 0
      WDrawSh
      ShowOrbitLs
      giG134E(giGa1118) = guDA4.XDis
      giG1364(giGa1118) = guDA4.YDis
      If Stat(7) = 1 Then
         If frmChartPan.chkWayPoint.Value = True Then
            gi1D92 = 1
         End If
      End If
      If Stat(24) = 1 Then frmFleet.cmdFill = True
   End If
   If iValue00004 = 1 And Obj > 0 Then
      guF72.XPos(Obj) = giGa11FE + (iValue00007 - iValue000001)
      guF72.YPos(Obj) = giGa1200 - (iValue00008 - iValue000002)
      WayPntShow
   End If
   If iValue00005 = 2 And Obj > 0 Then
      giGa11FE = giGa11FE + (iValue00007 - iValue000001)
      giGa1200 = giGa1200 - (iValue00008 - iValue000002)
      WayPntShow
   End If
End Sub

Sub Form_Unload (Cancel As Integer)
   Stat(10) = 0
   Px(10) = Left
   Py(10) = Top
   If frmHyper.Visible = True Then
      Unload frmHyper
   End If
End Sub

Sub optAW_Click (Index As Integer)
   UpdWayPointS Index
End Sub

Sub optDEL_Click (Value As Integer)


    If optDEL.Tag = "noloopX" Then Exit Sub
    guF72.Repeat(Obj) = 0
End Sub

Sub optMain_Click ()
   UpdWayPointS 0
End Sub

Sub optPOP_Click (Value As Integer)
   If optPOP.Tag = "noloopX" Then Exit Sub
   guF72.Repeat(Obj) = 1
End Sub

Sub Timer1_Timer ()
   If Obj > 0 Then DrawW
End Sub

' Sub UpdWayPointS - Upd Way Point S
Sub UpdWayPointS (pArgI0000001 As Integer)



   Obj = pArgI0000001
   iValue000002 = guDA4.XDis + guDA4.XPosn
   iValue00003 = guDA4.YDis + guDA4.YPosn
   If Obj > 0 Then
      cmdLock.Visible = True
      cmdLock.Caption = "Clear" + Str$(Obj)
   Else
      cmdLock.Visible = False
   End If
   If pArgI0000001 > 1 Then
      For iValue00004 = 1 To pArgI0000001 - 1
            If guF72.XPos(iValue00004) > 0 Then
               iValue000002 = guF72.XPos(iValue00004)
               iValue00003 = guF72.YPos(iValue00004)
            End If
      Next iValue00004
   End If
   If pArgI0000001 = 0 Then
      MapPickPt 1
      panAUX.Enabled = False
      panAUX.Visible = False
      Timer1.Enabled = False
      cmdMainXY.Enabled = True
      cmdMainXY.Visible = True
      lblXY.Visible = True
   Else
      If guF72.XPos(pArgI0000001) > 700 And guF72.YPos(pArgI0000001) > 700 And guF72.XPos(pArgI0000001) < 4000 And guF72.YPos(pArgI0000001) < 4000 Then
         giGa11FE = guF72.XPos(pArgI0000001)
         giGa1200 = guF72.YPos(pArgI0000001)
      Else
         giGa11FE = iValue000002
         giGa1200 = iValue00003
      End If
      panAUX.Enabled = True
      panAUX.Visible = True
      Timer1.Enabled = True
      cmdMainXY.Enabled = False
      cmdMainXY.Visible = False
      lblXY.Visible = False
      chkOnOff.Tag = "noloopX"
      If guF72.Used(pArgI0000001) = 1 Then
         chkOnOff.Value = 1
         chkOnOff.Caption = "ON"
         shpONOFF.BackColor = QBColor(10)
      Else
         chkOnOff.Value = 0
         chkOnOff.Caption = "OFF"
         shpONOFF.BackColor = QBColor(12)
      End If
      chkOnOff.Tag = ""
      lblWPN = pArgI0000001
      WayPntShow
      lblX.Caption = "X: " + Str$(guF72.XPos(Obj))
      lblY.Caption = "Y: " + Str$(guF72.YPos(Obj))
      sText000001$ = guF72.FCode(Obj)
      For iValue00004 = 1 To Len(sText000001$)
         iValue00005 = Asc(Mid$(sText000001$, iValue00004, 1))
         If iValue00005 < 32 Or iValue00005 > 240 Then
            iValue00005 = 32
            Mid$(sText000001$, iValue00004, 1) = "A"
         End If
      Next iValue00004
      guF72.FCode(Obj) = sText000001$
      lblFcode.Caption = sText000001$
      lblMission.Caption = ShpOrd(guF72.Mission(Obj))
      iValue00006 = guF72.Mission(Obj)
      If iValue00006 = 7 Or iValue00006 = 8 And guF72.AuxMission(Obj) > 0 Then
         lblAuxMission.Visible = True
         lblAuxMission.Caption = "Ship ID Number: " + Str(guF72.AuxMission(Obj))
      Else
         lblAuxMission.Visible = False
      End If
      If Stat(11) = 1 Then
         iValue00007 = guF72.Warp(Obj)
         If PickB > 0 Then
            XKeepTsk PickB
            frmTask.taskl(PickB).BorderEffect = 1
            frmTask.taskl(PickB).BackColor = QBColor(8)
         End If
         PickB = iValue00007
         If PickB > 10 Then PickB = 0
         If PickB < 0 Then PickB = 0
         If PickB > 0 Then
            ReadTask PickB
            frmTask.taskl(PickB).BorderEffect = 2
            frmTask.taskl(PickB).BackColor = QBColor(9)
            frmTask.cmdRefresh = True
         End If
      Else
         iValue00007 = guF72.Warp(Obj)
         PickB = iValue00007
         If iValue00007 > 0 Then
            ReadTask PickB
         Else
            guFDA.Nm = ""
         End If
      End If
      lblTask.Caption = "Task: " + Trim(guFDA.Nm)
      optPOP.Tag = "noloopX"
      optDEL.Tag = "noloopX"
      If guF72.Repeat(Obj) = 1 Then
         optPOP.Value = True
      Else
         optDEL.Value = True
         guF72.Repeat(Obj) = 0
      End If
      optPOP.Tag = ""
      optDEL.Tag = ""
   End If
End Sub

