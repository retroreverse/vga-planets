VERSION 2.00
Begin Form frmChartPan 
   BackColor       =   &H00808080&
   ClientHeight    =   3375
   ClientLeft      =   165
   ClientTop       =   450
   ClientWidth     =   4680
   ControlBox      =   0
   Height          =   3780
   Icon            =   CHARTPAN.FRX:0000
   KeyPreview      =   -1
   Left            =   105
   LinkTopic       =   "Form1"
   MaxButton       =   0
   ScaleMode       =   3
   Top             =   105
   Width           =   4800
   Begin VideoSoftElastic VSElastic1 
      Align           =   5
      AutoSizeChildren =   7
      BackColor       =   &H00C0C0C0&
      BevelInnerWidth =   0
      BevelOuterWidth =   0
      BorderWidth     =   0
      ConvInfo        =   CHARTPAN.FRX:0302
      Height          =   3375
      Left            =   0
      TabIndex        =   30
      Top             =   0
      Width           =   4680
      Begin VideoSoftElastic VSE1 
         AutoSizeChildren =   7
         BackColor       =   &H00C0C0C0&
         BevelInnerWidth =   0
         BevelOuterWidth =   0
         ConvInfo        =   CHARTPAN.FRX:0311
         Height          =   1650
         Left            =   0
         TabIndex        =   33
         Top             =   0
         Width           =   4680
         Begin SSCommand cmdColor 
            Height          =   350
            Left            =   1320
            Picture         =   CHARTPAN.FRX:0320
            TabIndex        =   48
            Top             =   1275
            Visible         =   0
            Width           =   615
         End
         Begin SSCommand cmdUP 
            Height          =   350
            Left            =   840
            Picture         =   CHARTPAN.FRX:0622
            TabIndex        =   47
            Top             =   1275
            Visible         =   0
            Width           =   495
         End
         Begin CommandButton cmdHYPCLEAR 
            Height          =   195
            Left            =   2895
            TabIndex        =   44
            Top             =   1425
            Width           =   495
         End
         Begin SSCommand cmdClose 
            Height          =   495
            Left            =   3975
            Picture         =   CHARTPAN.FRX:0774
            TabIndex        =   43
            Tag             =   "Goodbye"
            Top             =   1080
            Width           =   615
         End
         Begin CommandButton cmdCenter 
            Caption         =   "&Center"
            FontBold        =   -1
            FontItalic      =   0
            FontName        =   "Times New Roman"
            FontSize        =   8.25
            FontStrikethru  =   0
            FontUnderline   =   0
            Height          =   345
            Left            =   120
            TabIndex        =   1
            Top             =   1275
            Width           =   735
         End
         Begin SSCommand cmdSurvey 
            BevelWidth      =   3
            Height          =   480
            Left            =   2880
            Picture         =   CHARTPAN.FRX:097E
            TabIndex        =   3
            Top             =   0
            Visible         =   0
            Width           =   525
         End
         Begin SSCommand cmdMax 
            Height          =   405
            Left            =   4095
            Picture         =   CHARTPAN.FRX:0B88
            TabIndex        =   8
            Top             =   0
            Visible         =   0
            Width           =   390
         End
         Begin SSCommand cmdRestore 
            Height          =   405
            Left            =   4095
            Picture         =   CHARTPAN.FRX:0C6A
            TabIndex        =   9
            Tag             =   "Half size control panel"
            Top             =   0
            Width           =   390
         End
         Begin SSCommand cmdHYP 
            Height          =   465
            Left            =   2880
            Picture         =   CHARTPAN.FRX:0D4C
            TabIndex        =   6
            Top             =   960
            Width           =   525
         End
         Begin SSCommand cmdFact 
            Height          =   465
            Left            =   2880
            Picture         =   CHARTPAN.FRX:12B2
            TabIndex        =   4
            Top             =   495
            Visible         =   0
            Width           =   525
         End
         Begin SSCommand cmdSbase 
            Height          =   465
            Left            =   3390
            Picture         =   CHARTPAN.FRX:14BC
            TabIndex        =   5
            Top             =   495
            Visible         =   0
            Width           =   525
         End
         Begin SSCommand cmdShip 
            BevelWidth      =   3
            Height          =   465
            Left            =   3390
            Picture         =   CHARTPAN.FRX:16C6
            TabIndex        =   7
            Top             =   960
            Visible         =   0
            Width           =   525
         End
         Begin SSCommand cmdPlanet 
            BevelWidth      =   3
            Height          =   495
            Left            =   2895
            Picture         =   CHARTPAN.FRX:18D0
            TabIndex        =   27
            Tag             =   "Go to planet that you own at this location in space"
            Top             =   0
            Visible         =   0
            Width           =   525
         End
         Begin CommandButton cmdScan 
            Caption         =   "&Visual"
            FontBold        =   -1
            FontItalic      =   0
            FontName        =   "Times New Roman"
            FontSize        =   8.25
            FontStrikethru  =   0
            FontUnderline   =   0
            Height          =   345
            Left            =   1920
            TabIndex        =   2
            Top             =   1275
            Visible         =   0
            Width           =   900
         End
         Begin Shape ledNOTE 
            BackColor       =   &H0000FF00&
            BorderColor     =   &H0000FF00&
            BorderWidth     =   4
            Height          =   480
            Left            =   3465
            Top             =   15
            Visible         =   0
            Width           =   495
         End
         Begin Image cmdNotes 
            Height          =   480
            Left            =   3465
            Picture         =   CHARTPAN.FRX:1ADA
            Top             =   15
            Visible         =   0
            Width           =   480
         End
         Begin Label lblOBJ 
            Alignment       =   2
            BackColor       =   &H00000000&
            FontBold        =   -1
            FontItalic      =   0
            FontName        =   "Times New Roman"
            FontSize        =   8.25
            FontStrikethru  =   0
            FontUnderline   =   0
            ForeColor       =   &H0000FFFF&
            Height          =   195
            Left            =   120
            TabIndex        =   34
            Top             =   105
            Width           =   2655
         End
         Begin Label lblClass 
            BackColor       =   &H00000000&
            FontBold        =   -1
            FontItalic      =   0
            FontName        =   "Times New Roman"
            FontSize        =   8.25
            FontStrikethru  =   0
            FontUnderline   =   0
            ForeColor       =   &H000000FF&
            Height          =   210
            Left            =   120
            TabIndex        =   35
            Top             =   285
            Width           =   1815
         End
         Begin Label lblID 
            Alignment       =   2
            BackColor       =   &H00000000&
            FontBold        =   -1
            FontItalic      =   0
            FontName        =   "Times New Roman"
            FontSize        =   8.25
            FontStrikethru  =   0
            FontUnderline   =   0
            ForeColor       =   &H00FFFFFF&
            Height          =   210
            Left            =   1920
            TabIndex        =   36
            Top             =   285
            Width           =   855
         End
         Begin Label lblXY 
            BackColor       =   &H00000000&
            FontBold        =   -1
            FontItalic      =   0
            FontName        =   "Times New Roman"
            FontSize        =   8.25
            FontStrikethru  =   0
            FontUnderline   =   0
            ForeColor       =   &H0000FF00&
            Height          =   195
            Left            =   120
            TabIndex        =   37
            Top             =   480
            Width           =   1455
         End
         Begin Label lblSpeed 
            BackColor       =   &H00000000&
            FontBold        =   -1
            FontItalic      =   0
            FontName        =   "Times New Roman"
            FontSize        =   8.25
            FontStrikethru  =   0
            FontUnderline   =   0
            ForeColor       =   &H0000FF00&
            Height          =   195
            Left            =   1560
            TabIndex        =   38
            Top             =   480
            Width           =   1215
         End
         Begin Label lblInfo1 
            BackColor       =   &H00000000&
            FontBold        =   -1
            FontItalic      =   0
            FontName        =   "Times New Roman"
            FontSize        =   8.25
            FontStrikethru  =   0
            FontUnderline   =   0
            ForeColor       =   &H0000FF00&
            Height          =   210
            Left            =   120
            TabIndex        =   39
            Top             =   1065
            Width           =   2655
         End
         Begin Label lblInfo2 
            BackColor       =   &H00000000&
            FontBold        =   -1
            FontItalic      =   0
            FontName        =   "Times New Roman"
            FontSize        =   8.25
            FontStrikethru  =   0
            FontUnderline   =   0
            ForeColor       =   &H0000FF00&
            Height          =   180
            Left            =   120
            TabIndex        =   40
            Top             =   885
            Width           =   2655
         End
         Begin Label lblInfo3 
            BackColor       =   &H00000000&
            FontBold        =   -1
            FontItalic      =   0
            FontName        =   "Times New Roman"
            FontSize        =   8.25
            FontStrikethru  =   0
            FontUnderline   =   0
            ForeColor       =   &H0000FF00&
            Height          =   210
            Left            =   120
            TabIndex        =   41
            Top             =   675
            Width           =   2655
         End
         Begin Label Label2 
            Alignment       =   2
            BackColor       =   &H00808080&
            BackStyle       =   0
            Caption         =   "N - M"
            FontBold        =   -1
            FontItalic      =   0
            FontName        =   "Times New Roman"
            FontSize        =   8.25
            FontStrikethru  =   0
            FontUnderline   =   0
            ForeColor       =   &H00000000&
            Height          =   210
            Left            =   3975
            TabIndex        =   28
            Top             =   810
            Width           =   645
         End
         Begin Label lblDist 
            Alignment       =   2
            BackColor       =   &H00000000&
            FontBold        =   -1
            FontItalic      =   0
            FontName        =   "Times New Roman"
            FontSize        =   9.75
            FontStrikethru  =   0
            FontUnderline   =   0
            ForeColor       =   &H000000FF&
            Height          =   300
            Left            =   3975
            TabIndex        =   29
            Top             =   465
            Width           =   645
         End
      End
      Begin VideoSoftElastic VSE2 
         AutoSizeChildren =   7
         BackColor       =   &H00C0C0C0&
         BevelInner      =   2
         BevelInnerWidth =   3
         BevelOuterWidth =   0
         BorderWidth     =   0
         ConvInfo        =   CHARTPAN.FRX:1DDC
         Height          =   1635
         Left            =   0
         TabIndex        =   31
         Top             =   1680
         Width           =   4695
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
            Left            =   4320
            TipAlignment    =   0
            Top             =   960
            UseTag          =   -1
            Width           =   540
            XOffset         =   4
            YOffset         =   16
         End
         Begin CommandButton cmdSetColor 
            Caption         =   "Set"
            Height          =   195
            Left            =   3720
            TabIndex        =   49
            Top             =   1560
            Visible         =   0
            Width           =   255
         End
         Begin SSCheck chkRMC 
            Caption         =   "RMC"
            FontBold        =   -1
            FontItalic      =   0
            FontName        =   "Times New Roman"
            FontSize        =   8.25
            FontStrikethru  =   0
            FontUnderline   =   0
            ForeColor       =   &H00000000&
            Height          =   255
            Left            =   1080
            TabIndex        =   46
            Top             =   1320
            Width           =   855
         End
         Begin CommandButton cmdResize 
            Height          =   375
            Left            =   1680
            TabIndex        =   45
            Top             =   1560
            Visible         =   0
            Width           =   255
         End
         Begin SSCommand cmdNorm 
            Height          =   255
            Left            =   3240
            Picture         =   CHARTPAN.FRX:1DEB
            TabIndex        =   42
            Top             =   1320
            Width           =   390
         End
         Begin SSCheck chkWayPoint 
            Caption         =   "&Waypoints"
            FontBold        =   -1
            FontItalic      =   0
            FontName        =   "Times New Roman"
            FontSize        =   9.75
            FontStrikethru  =   0
            FontUnderline   =   0
            ForeColor       =   &H00000000&
            Height          =   240
            Left            =   1695
            TabIndex        =   16
            Top             =   120
            Width           =   1335
         End
         Begin SSCheck chkMine 
            Caption         =   "MineFi&elds"
            FontBold        =   -1
            FontItalic      =   0
            FontName        =   "Times New Roman"
            FontSize        =   9.75
            FontStrikethru  =   0
            FontUnderline   =   0
            ForeColor       =   &H00000000&
            Height          =   240
            Left            =   1695
            TabIndex        =   17
            Top             =   360
            Value           =   -1
            Width           =   1335
         End
         Begin SSCheck chkION 
            Caption         =   "&Ion Storms"
            FontBold        =   -1
            FontItalic      =   0
            FontName        =   "Times New Roman"
            FontSize        =   9.75
            FontStrikethru  =   0
            FontUnderline   =   0
            ForeColor       =   &H00000000&
            Height          =   255
            Left            =   1695
            TabIndex        =   18
            Top             =   600
            Width           =   1335
         End
         Begin SSCheck chkBoom 
            Caption         =   "E&xplosions"
            FontBold        =   -1
            FontItalic      =   0
            FontName        =   "Times New Roman"
            FontSize        =   9.75
            FontStrikethru  =   0
            FontUnderline   =   0
            ForeColor       =   &H00000000&
            Height          =   240
            Left            =   3255
            TabIndex        =   19
            Top             =   120
            Width           =   1350
         End
         Begin SSCheck chkGrid 
            Caption         =   "G&rid"
            FontBold        =   -1
            FontItalic      =   0
            FontName        =   "Times New Roman"
            FontSize        =   9.75
            FontStrikethru  =   0
            FontUnderline   =   0
            ForeColor       =   &H00000000&
            Height          =   240
            Left            =   3255
            TabIndex        =   20
            Top             =   360
            Width           =   1350
         End
         Begin SSCheck chkHYP 
            Caption         =   "HYP &Lines"
            FontBold        =   -1
            FontItalic      =   0
            FontName        =   "Times New Roman"
            FontSize        =   9.75
            FontStrikethru  =   0
            FontUnderline   =   0
            ForeColor       =   &H00000000&
            Height          =   255
            Left            =   3255
            TabIndex        =   21
            Top             =   600
            Width           =   1350
         End
         Begin SSOption optScale 
            Caption         =   "1X"
            FontBold        =   -1
            FontItalic      =   0
            FontName        =   "Times New Roman"
            FontSize        =   9.75
            FontStrikethru  =   0
            FontUnderline   =   0
            ForeColor       =   &H00000000&
            Height          =   255
            Index           =   3
            Left            =   120
            TabIndex        =   12
            Top             =   570
            Value           =   -1
            Width           =   615
         End
         Begin SSOption optScale 
            Caption         =   "2X"
            FontBold        =   -1
            FontItalic      =   0
            FontName        =   "Times New Roman"
            FontSize        =   9.75
            FontStrikethru  =   0
            FontUnderline   =   0
            ForeColor       =   &H00000000&
            Height          =   240
            Index           =   4
            Left            =   840
            TabIndex        =   13
            TabStop         =   0
            Top             =   120
            Width           =   630
         End
         Begin SSOption optScale 
            Caption         =   "3X"
            FontBold        =   -1
            FontItalic      =   0
            FontName        =   "Times New Roman"
            FontSize        =   9.75
            FontStrikethru  =   0
            FontUnderline   =   0
            ForeColor       =   &H00000000&
            Height          =   240
            Index           =   5
            Left            =   840
            TabIndex        =   14
            TabStop         =   0
            Top             =   360
            Width           =   630
         End
         Begin SSOption optScale 
            Caption         =   "4X"
            FontBold        =   -1
            FontItalic      =   0
            FontName        =   "Times New Roman"
            FontSize        =   9.75
            FontStrikethru  =   0
            FontUnderline   =   0
            ForeColor       =   &H00000000&
            Height          =   255
            Index           =   6
            Left            =   840
            TabIndex        =   15
            TabStop         =   0
            Top             =   570
            Width           =   630
         End
         Begin SSOption optScale 
            Caption         =   ".5x"
            FontBold        =   -1
            FontItalic      =   0
            FontName        =   "Times New Roman"
            FontSize        =   9.75
            FontStrikethru  =   0
            FontUnderline   =   0
            ForeColor       =   &H00000000&
            Height          =   240
            Index           =   2
            Left            =   120
            TabIndex        =   11
            TabStop         =   0
            Top             =   345
            Width           =   615
         End
         Begin SSOption optScale 
            Caption         =   ".25"
            FontBold        =   -1
            FontItalic      =   0
            FontName        =   "Times New Roman"
            FontSize        =   9.75
            FontStrikethru  =   0
            FontUnderline   =   0
            ForeColor       =   &H00000000&
            Height          =   240
            Index           =   1
            Left            =   120
            TabIndex        =   10
            TabStop         =   0
            Top             =   120
            Width           =   615
         End
         Begin SSCheck chkAutoScroll 
            Caption         =   "A&uto S"
            FontBold        =   -1
            FontItalic      =   0
            FontName        =   "Times New Roman"
            FontSize        =   9.75
            FontStrikethru  =   0
            FontUnderline   =   0
            ForeColor       =   &H00000000&
            Height          =   240
            Left            =   120
            TabIndex        =   23
            Top             =   1320
            Width           =   855
         End
         Begin SSCheck chkOntop 
            Caption         =   "&On Top"
            FontBold        =   -1
            FontItalic      =   0
            FontName        =   "Times New Roman"
            FontSize        =   9.75
            FontStrikethru  =   0
            FontUnderline   =   0
            ForeColor       =   &H00000000&
            Height          =   240
            Left            =   2040
            TabIndex        =   24
            Top             =   1320
            Value           =   -1
            Width           =   1020
         End
         Begin CommandButton cmdPlotMinerals 
            Caption         =   "Plo&t Minerals"
            FontBold        =   -1
            FontItalic      =   0
            FontName        =   "Times New Roman"
            FontSize        =   9.75
            FontStrikethru  =   0
            FontUnderline   =   0
            Height          =   255
            Left            =   120
            TabIndex        =   22
            Top             =   960
            Width           =   1560
         End
         Begin SSCommand cmdFind 
            Height          =   465
            Left            =   3990
            Picture         =   CHARTPAN.FRX:1F55
            TabIndex        =   25
            Top             =   1080
            Width           =   525
         End
         Begin Label lblPlot 
            Alignment       =   2
            BackColor       =   &H00000000&
            FontBold        =   -1
            FontItalic      =   0
            FontName        =   "Times New Roman"
            FontSize        =   9.75
            FontStrikethru  =   0
            FontUnderline   =   0
            ForeColor       =   &H00FF0000&
            Height          =   255
            Left            =   1815
            TabIndex        =   32
            Top             =   960
            Width           =   1920
         End
      End
   End
   Begin CommandButton cmdStats 
      Height          =   255
      Left            =   360
      TabIndex        =   26
      Top             =   3480
      Visible         =   0
      Width           =   255
   End
   Begin CommandButton cmdFindRefresh 
      Height          =   255
      Left            =   0
      TabIndex        =   0
      Top             =   3480
      Visible         =   0
      Width           =   255
   End
End
' --------------------------------------------------------------------------
' CHARTPAN.FRM - Starmap control panel, zoom scale, and object inspector
' --------------------------------------------------------------------------
DefInt A-Z
Dim mu1A As Long
Dim mu1E As Long
Dim mVarI022 As Integer
Dim mVarI024 As Integer
Dim mVarI026 As Integer
Dim mVarI028 As Integer
Sub chkAutoScroll_Click (Value As Integer)
   If Value = True Then
      giG16BC = 1
      frmChart.cmdPopPan.Visible = False
      frmChart.scrX.Visible = False
      frmChart.scrY.Visible = False
   Else
      giG16BC = 0
      frmChart.cmdPopPan.Visible = True
      frmChart.scrX.Visible = True
      frmChart.scrY.Visible = True
   End If
End Sub

Sub chkBoom_Click (Value As Integer)
   If mVarI024 = 1 Then Exit Sub
   gi1D92 = 1
End Sub

Sub chkGrid_Click (Value As Integer)
   If mVarI024 = 1 Then Exit Sub
   gi1D92 = 1
End Sub

Sub chkHYP_Click (Value As Integer)
   If mVarI024 = 1 Then Exit Sub
   gi1D92 = 1
End Sub

Sub chkION_Click (Value As Integer)
   If mVarI024 = 1 Then Exit Sub
   gi1D92 = 1
End Sub

Sub chkMine_Click (Value As Integer)
   FuelUsage
   If iValu1 = 1 Then Exit Sub
   gi1D92 = 1
End Sub

Sub chkOntop_Click (Value As Integer)


   If Ans = -222 Then Exit Sub
   If Value = False Then
      If mVarI022 > 0 Then
         iValu2 = SetWindowWord(Me.hWnd, GWW_HWNDPARENT, mVarI022)
         mVarI022 = 0
      End If
   Else
      mVarI022 = SetWindowWord(Me.hWnd, GWW_HWNDPARENT, frmChart.hWnd)
   End If
End Sub

Sub chkRMC_Click (Value As Integer)
   giG1B10 = Value
End Sub

Sub chkWayPoint_Click (Value As Integer)
   If mVarI024 = 1 Then Exit Sub
   gi1D92 = 1
End Sub

Sub cmdCenter_Click ()
   iValu1 = SelP + SelE + SelS + SelX + SelM
   If iValu1 > 0 Then
      If SelP > 0 Then
         glG12B6 = giGa104C(SelP)
         glG12BA = giGa1062(SelP)
      End If
      If SelE > 0 Then
         glG12B6 = giGa1092(SelE)
         glG12BA = giGa10A8(SelE)
      End If
      If SelS > 0 Then
         glG12B6 = giG137A(SelS)
         glG12BA = giG1390(SelS)
      End If
      If SelX > 0 Then
         glG12B6 = giG142A(SelX)
         glG12BA = giG1440(SelX)
      End If
      If SelM > 0 Then
         glG12B6 = giG12DE(SelM)
         glG12BA = giG12F4(SelM)
      End If
   Else
      If Cx > 500 And Cx < 3500 And Cy > 500 And Cy < 3500 Then
         glG12B6 = Cx
         glG12BA = Cy
      Else
         glG12B6 = 2000
         glG12BA = 2000
      End If
   End If
   glG12B6 = glG12B6 + 4
   glG12BA = glG12BA
   MapBlue
   MapBx 1
End Sub

Sub cmdClose_Click ()
   Stat(7) = -1
   frmChart.Timer1.Enabled = False
   frmChart.Hide
   frmChartPan.Hide
   Px(23) = frmChartPan.Left
   Py(23) = frmChartPan.Top
End Sub

Sub cmdColor_Click ()
   frmColor.Show
   frmColor.Tag = "frmChartPanX"
End Sub

Sub cmdFact_Click ()








   iValu1 = 0
   For iValu2 = 1 To 500
      If Cx = giGa104C(iValu2) Then
         If Cy = giGa1062(iValu2) Then
            If giGa1078(iValu2) = gi10EA Then
               iValu1 = iValu2
               Exit For
            End If
         End If
      End If
   Next iValu2
   If iValu1 > 0 Then SelP = iValu1
   If SelP > 0 Then
      If giGa1078(SelP) = gi10EA Then
         If giGa111A > 0 Then
            XLoadBaseD giGa1102(giGa111A)
            UpdPlanData2 giGa111A
            If giGa1146(giGa111A) > 0 Then
               gsG1B02 = " Blue 31"
               WarnBase giGa1146(giGa111A)
            End If
         End If
         giGa111A = SelP
         ReadShipDt giGa1102(giGa111A)
         PrefDumpData giGa111A
         If giGa1146(giGa111A) > 0 Then PrepRace giGa1146(giGa111A)
         If Stat(1) = 1 Then LoadPlanFrm
         If Stat(6) = 1 Then XBaseShowF
         frmBuild.cmdRefresh = True
         Stat(2) = 1
         frmBuild.Show 1
         If Stat(1) = 1 Then LoadPlanFrm
         If Stat(6) = 1 Then XBaseShowF
      End If
   End If
End Sub

Sub cmdFind_Click ()
   frmFind.Show
   Stat(15) = 1
End Sub

Sub cmdFindRefresh_Click ()
   gsG1B02 = "cmdFindRefresh 1"
   On Error GoTo L_a78
   SelP = 0
   SelE = 0
   SelS = 0
   SelM = 0
   SelX = 0
   Select Case NumV
      Case 1
         gsG1B02 = "cmdFindRefresh 2"
         SelE = Ans
         glG12B6 = giGa1092(SelE)
         glG12BA = giGa10A8(SelE)
         Cx = glG12B6
         Cy = glG12BA
         gi1D92 = 1
      Case 2, 3
         gsG1B02 = "cmdFindRefresh 3"
         SelP = Ans
         glG12B6 = giGa104C(SelP)
         glG12BA = giGa1062(SelP)
         Cx = glG12B6
         Cy = glG12BA
         gi1D92 = 1
      Case 4
         gsG1B02 = "cmdFindRefresh 4"
         SelM = Ans
         glG12B6 = giG12DE(SelM)
         glG12BA = giG12F4(SelM)
         Cx = glG12B6
         Cy = glG12BA
         gi1D92 = 1
      Case 5
         gsG1B02 = "cmdFindRefresh 5"
         SelS = Ans
         glG12B6 = giG137A(SelS)
         glG12BA = giG1390(SelS)
         Cx = glG12B6
         Cy = glG12BA
         gi1D92 = 1
      Case 6
         gsG1B02 = "cmdFindRefresh 6"
         SelX = Ans
         glG12B6 = giG142A(SelX)
         glG12BA = giG1440(SelX)
         Cx = glG12B6
         Cy = glG12BA
         gi1D92 = 1
   End Select
   cmdStats = True
   Exit Sub
L_a78:
   LoadLocaleC
Resume Next
End Sub

Sub cmdHYP_Click ()
    Dim uE6 As Long
    Dim uE8 As Long
    Dim uEA As Long
   iValu1 = frmChart.Height + 200
   iValu2 = frmChart.Width + 800
   iValu3 = iValu2 \ 32
   iValu4 = iValu1 \ 32
   iValu5 = (Cx - glG12B6) * glG12B2 \ 4 + iValu3
   iValu6 = (glG12BA - Cy) * glG12B2 \ 4 + iValu4
   iValu7 = 20 * glG12B2 \ 4
   iValu8 = (Cx - glG12B6) * glG12B2 \ 4 + iValu3
   iValu9 = (glG12BA - Cy) * glG12B2 \ 4 + iValu4
   iValu10 = 350 * glG12B2 \ 4
   frmChart.Circle (iValu8, iValu9), iValu10, QBColor(14)
   iValu10 = 340 * glG12B2 \ 4
   frmChart.Circle (iValu8, iValu9), iValu10, QBColor(6)
   iValu10 = 360 * glG12B2 \ 4
   frmChart.Circle (iValu8, iValu9), iValu10, QBColor(6)
   For iValu11 = 5 To 2 Step -1
      giG16E0(iValu11) = giG16E0(iValu11 - 1)
      giG16F6(iValu11) = giG16F6(iValu11 - 1)
   Next iValu11
   giG16E0(1) = Cx
   giG16F6(1) = Cy
End Sub

Sub cmdHYPCLEAR_Click ()
   For iValu1 = 1 To 5
      giG16E0(iValu1) = 0
      giG16F6(iValu1) = 0
   Next iValu1
   MapBlue
End Sub

Sub cmdMax_Click ()








   VSElastic1.AutoSizeChildren = 0
   VSE1.Align = 1
   VSE2.Visible = True
   VSE2.Align = 2
   DoEvents
   Height = Height * 2
   VSE1.Height = Height * .45
   VSE2.Height = (Height - VSE1.Height) * .8
   cmdMax.Visible = False
   cmdRestore.Visible = True
   VSE1.Align = 0
   VSE2.Align = 0
   VSE1.Top = 0
   VSE2.Top = VSE1.Top + VSE1.Height
   VSElastic1.AutoSizeChildren = 7
   giG1D68 = 1
End Sub

Sub cmdNorm_Click ()
   frmChartPan.WindowState = 0
   mVarI028 = 1
   Height = 3780
   Width = 4785
   mVarI028 = 0
   cmdResize_Click
   VSElastic1.AutoSizeChildren = 0
   VSE1.Align = 1
   VSE2.Align = 2
   DoEvents
   VSE1.Height = Height * .45
   VSE2.Height = Height * .45
   Caption = "Star Chart Control Panel"
   cmdMax.Visible = False
   cmdRestore.Visible = True
   VSE1.Align = 0
   VSE2.Align = 0
   VSElastic1.AutoSizeChildren = 7
   giG1D68 = 1
End Sub

Sub cmdNotes_Click ()
   SyncItems
End Sub

Sub cmdPlanet_Click ()
   iValu1 = 0
   For iValu2 = 1 To 500
      If Cx = giGa104C(iValu2) Then
         If Cy = giGa1062(iValu2) Then
            If giGa1078(iValu2) = gi10EA Then
               iValu1 = iValu2
               Exit For
            End If
         End If
      End If
   Next iValu2
   If iValu1 > 0 Then SelP = iValu1
   If SelP > 0 Then
      If giGa1078(SelP) = gi10EA Then
         If giGa111A > 0 Then
            XLoadBaseD giGa1102(giGa111A)
            UpdPlanData2 giGa111A
            If giGa1146(giGa111A) > 0 Then
               gsG1B02 = " Blue 32"
               WarnBase giGa1146(giGa111A)
            End If
         End If
         giGa111A = SelP
         ReadShipDt giGa1102(giGa111A)
         PrefDumpData giGa111A
         If giGa1146(giGa111A) > 0 Then PrepRace giGa1146(giGa111A)
         If Stat(1) <> 1 Then
            Stat(1) = 1
            frmPlanet.Show
         End If
         LoadPlanFrm
         DrawPlanM
         FindOrbitP
         frmPlanet.vsbPlanet.Tag = "noloopX"
         frmPlanet.vsbPlanet.Value = giGa111A
         frmPlanet.vsbPlanet.Tag = ""
         If giGa1146(giGa111A) > 0 Then
            If Stat(6) = 1 Then
               XBaseShowF
               XShowBas
               XStarOrbt
               If Stat(14) <> 0 Then
                  Unload frmMakeShip
                  Stat(14) = 0
               End If
            End If
         Else
            If Stat(6) = 1 Then
               frmSbase.Hide
               Stat(6) = -1
               If Stat(14) <> 0 Then
                  Unload frmMakeShip
                  Stat(14) = 0
               End If
            End If
         End If
         frmPlanet.SetFocus
      End If
   End If
End Sub

Sub cmdPlotMinerals_Click ()
   iValu1 = chkOntop.Value
   chkOntop.Value = False
   frmPlotMineral.Show 1
   MapBlue
   MapBx 1
   Unload frmPlotMineral
   chkOntop.Value = iValu1
End Sub

Sub cmdRestore_Click ()








   VSE2.Visible = False
   Height = Height / 2
   VSE1.Align = 5
   Caption = "Star Chart Control Panel"
   cmdMax.Visible = True
   cmdRestore.Visible = False
   giG1D68 = 0
   gi1D92 = 1
End Sub

Sub cmdSbase_Click ()


   iValu1 = 0
   For iValu2 = 1 To 500
      If Cx = giGa104C(iValu2) Then
         If Cy = giGa1062(iValu2) Then
            If giGa1078(iValu2) = gi10EA Then
               iValu1 = iValu2
               Exit For
            End If
         End If
      End If
   Next iValu2
    If Stat(14) <> 0 Then
       Unload frmMakeShip
       Stat(14) = 0
    End If
   If iValu1 > 0 Then SelP = iValu1
   If SelP > 0 Then
      If giGa1078(SelP) = gi10EA Then
         If giGa111A > 0 Then
            XLoadBaseD giGa1102(giGa111A)
            UpdPlanData2 giGa111A
            If giGa1146(giGa111A) > 0 Then
               gsG1B02 = " Blue 33"
               WarnBase giGa1146(giGa111A)
            End If
         End If
         giGa111A = SelP
         ReadShipDt giGa1102(giGa111A)
         PrefDumpData giGa111A
         If giGa1146(giGa111A) > 0 Then
            PrepRace giGa1146(giGa111A)
            If Stat(6) = 1 Then
               frmSbase.Show
               frmSbase.SetFocus
               XBaseShowF
               XShowBas
               XStarOrbt
            Else
               frmSbase.Show
               XBaseShowF
               XShowBas
               XStarOrbt
               Stat(6) = 1
            End If
         Else
            If Stat(6) = 1 Then
               Stat(6) = -1
               frmSbase.Hide
               If Stat(14) <> 0 Then
                  Unload frmMakeShip
                  Stat(14) = 0
               End If
            End If
         End If
      End If
   End If
End Sub

Sub cmdScan_Click ()
   If SelE > 0 Then
      Ans = SelE
      If Stat(8) = 1 Then
         frmVScan.cmdRefresh = True
      Else
         Load frmVScan
         If Top < Screen.Height \ 2 Then
            frmVScan.Top = Screen.Height \ 2
         Else
            frmVScan.Top = 0
         End If
         frmVScan.Left = frmChartPan.Left
         Stat(8) = 1
         frmVScan.Show
         frmVScan.cmdRefresh = True
      End If
   End If
   If SelP > 0 Then
      If giGa1078(SelP) = gi10EA Then
         If Stat(12) <> 1 Then
            Stat(12) = 1
            frmMDetect.Show
         Else
            frmMDetect.SetFocus
         End If
         Ans = SelP
         frmMDetect.cmdRefresh = True
      End If
   End If
   DoEvents
   Sig 14
End Sub

Sub cmdSetColor_Click ()
   If Ans >= 0 And Ans <= 15 Then
      If SelP > 0 And SelP <= 500 Then
         giG1B42(SelP) = Ans
         MapBx 0
         MapBx 1
      End If
   End If
End Sub

Sub cmdShip_Click ()








   iValu1 = 0
   For iValu2 = 1 To giG1D70
      If Cx = giGa1092(iValu2) Then
         If Cy = giGa10A8(iValu2) Then
            If giGa10BE(iValu2) = gi10EA Then
               iValu1 = iValu2
               Exit For
            End If
         End If
      End If
   Next iValu2
   If SelE > 0 Then
      If giGa10BE(SelE) = gi10EA Then iValu1 = 0
   End If
   If iValu1 > 0 Then SelE = iValu1
   If SelE > 0 Then
      If giGa10BE(SelE) = gi10EA Then
         If Stat(5) <> 1 Then
            Stat(5) = 1
            frmShip.Show
         End If
         If giGa10EC(giGa1118) > 0 Then
            ErrGhost giGa10EC(giGa1118)
            UpdSbaseDat2 giGa1118
         End If
         giGa1118 = SelE
         If giGa10EC(giGa1118) > 0 Then
            WShowShip
            WDrawSh
            ShowOrbitLs
            giGa11FE = guDA4.XPosn
            giGa1200 = guDA4.YPosn
            If Stat(10) = 1 Then
               Ans = 0
               Obj = 0
               frmWayPoint.optMain = True
               Obj = 0
            End If
            frmShip.Show
         End If
      End If
   End If
End Sub

Sub cmdStats_Click ()






   On Error GoTo L_3340
   gsG1B02 = "cmdStat 1"
   frmChartPan.lblXY = " (" + Str(Cx) + " ," + Str(Cy) + " )"
    Dim iValu2 As Integer
    Dim lValu1 As Long
    Dim lValu2 As Long
   iValu1 = 0
   If SelP > 0 Or SelE > 0 Or SelM > 0 Or SelS > 0 Or SelX > 0 Or SelU > 0 Then
      If SelM > 0 Then
         gsG1B02 = "cmdStat 2"
         iValu2 = SelM
         If giG1320(iValu2) = 12 Then
            sText1$ = "Crystal Web Mines"
         Else
            sText1$ = Tribe(giG1320(iValu2), 3) + " Mines"
         End If
         gsG1B02 = "cmdStat 3"
         frmChartPan.lblOBJ = sText1$
         frmChartPan.lblClass = " Mines"
         If giG1320(iValu2) = 12 Then
            frmChartPan.lblClass = " Web Mines"
         End If
         gsG1B02 = "cmdStat 4"
         frmChartPan.lblID = " ID " + Str(SelM)
         gsG1B02 = "cmdStat 5"
         frmChartPan.lblInfo1 = " Radius : " + Str(Cnt13A(iValu2))
         gsG1B02 = "cmdStat 6"
         frmChartPan.lblInfo2 = ""
         frmChartPan.lblInfo3 = ""
         frmChartPan.lblSpeed = ""
         iValu3 = 0
      End If
      If SelX > 0 Then
         iValu2 = SelX
         gsG1B02 = "cmdStat 7"
         frmChartPan.lblOBJ.Caption = " Ship Explosion"
         frmChartPan.lblClass = " Energy"
         frmChartPan.lblID = " ID " + Str(SelX)
         frmChartPan.lblInfo1 = ""
         frmChartPan.lblInfo2 = ""
         frmChartPan.lblInfo3 = ""
         frmChartPan.lblSpeed = ""
      End If
      If SelS > 0 Then
         gsG1B02 = "cmdStat 8"
         iValu2 = SelS
         Select Case giG13BC(iValu2)
            Case Is < 50
               sText2$ = "  Harmless"
            Case Is < 100
               sText2$ = "  Moderate"
            Case Is < 150
               sText2$ = "  Strong"
            Case Is < 200
               sText2$ = "  Dangerous"
            Case Is < 500
               sText2$ = "  Very DANGEROUS!"
         End Select
         If giG13BC(SelS) Mod 2 = 0 Then
            sText1$ = " Weakening"
         Else
            sText1$ = " Strengthening"
         End If
         gsG1B02 = "cmdStat 9"
         frmChartPan.lblOBJ.Caption = sText2$
         If giG13BC(SelS) >= 150 Then
            frmChartPan.lblClass = " Ion Storm"
         Else
            frmChartPan.lblClass = " Ion Disturbance"
         End If
         gsG1B02 = "cmdStat 10"
         frmChartPan.lblID = " ID " + Str(SelS)
         frmChartPan.lblInfo1 = " Radius  : " + Str(giG13A6(iValu2))
         frmChartPan.lblInfo2 = " Voltage : " + Str(giG13BC(iValu2)) + sText1$
         frmChartPan.lblInfo3 = " Heading : " + Str(giG13E8(iValu2))
         frmChartPan.lblSpeed = " Warp: " + Str(giG13D2(iValu2))
      End If
      If SelP > 0 Then
         gsG1B02 = "cmdStat 11"
         iValu2 = SelP
         frmChartPan.lblOBJ.Caption = SClip(iValu2)
         frmChartPan.lblClass = " Planet"
         frmChartPan.lblID = " ID " + Str(SelP)
         frmChartPan.lblInfo1 = ""
         frmChartPan.lblInfo2 = ""
         frmChartPan.lblInfo3 = ""
         frmChartPan.lblSpeed = ""
         If giGa1078(SelP) = gi10EA Then
            gsG1B02 = "cmdStat 12"
            iValu3 = 1
            iValu4 = 1
            iValu5 = 1
            cmdScan.Caption = "Minerals"
            cmdScan.Tag = "Scan planet for minerals"
            cmdPlanet.Visible = True
            If giGa1146(SelP) > 0 Then iValu6 = 1
         Else
            If giGa1102(SelP) > 0 Then
               iValu1 = 1
            End If
         End If
         iValu7 = 1
         cmdColor.Visible = True
      Else
         cmdColor.Visible = False
      End If
      If SelE > 0 Then
         gsG1B02 = "cmdStat 13"
         iValu2 = SelE
         cmdScan.Caption = "Scan"
         cmdScan.Tag = "Visual scan of selected starship"
         If giGa10BE(iValu2) = gi10EA Then
            ReadUnitRec giGa10EC(iValu2)
            frmChartPan.lblOBJ = guGaE12.Nm
            frmChartPan.lblClass = " Ship"
            frmChartPan.lblID = " ID " + Str(SelE)
            frmChartPan.lblSpeed = " Warp: " + Str(guGaE12.Warp)
            gsG1B02 = "BlueStat 14-f"
            lValu1 = giG134E(SelE)
            lValu2 = giG1364(SelE)
            sText1$ = "   Dist: " + Str(Int(Sqr(lValu1 ^ 2 + lValu2 ^ 2)))
            frmChartPan.lblInfo2 = " Fuel: " + Str(guGaE12.Neut) + sText1$
            frmChartPan.lblInfo1 = " " + Left$(gu11A6(guGaE12.Hull).Nm, 20)
            frmChartPan.lblInfo3 = " Damage: " + Str(guGaE12.Damage)
            iValu3 = 1
            iValu8 = 1
            iValu9 = 1
         Else
            iValu10 = 0
            For iValu11 = 1 To giGa11DE
               If guGaF50(iValu11).ID = iValu2 Then
                  sText1$ = guGaF50(iValu11).Nm
                  iValu10 = iValu11
               End If
            Next iValu11
            If iValu10 = 0 Then
               sText1$ = Tribe(giGa10BE(iValu2), 3) + " Ship"
            End If
            frmChartPan.lblOBJ.Caption = sText1$
            frmChartPan.lblClass = " Enemy Ship"
            frmChartPan.lblID = "ID " + Str(SelE)
            If iValu10 > 0 Then
               frmChartPan.lblSpeed = " Warp: " + Str(guGaF50(iValu10).Warp)
               frmChartPan.lblInfo1 = " " + Left$(gu11A6(guGaF50(iValu10).Hull).Nm, 20)
               iValu3 = 1
            Else
               gsG1B02 = "cmdStat 18"
               frmChartPan.lblSpeed = " Warp: ?"
               frmChartPan.lblInfo1 = " Hull: Unknown"
            End If
            gsG1B02 = "cmdStat 19"
            frmChartPan.lblInfo2 = " Mass: " + Str(giGa10D4(iValu2))
            frmChartPan.lblInfo3 = " Race: " + Tribe(giGa10BE(iValu2), 3)
            iValu8 = 1
         End If
         iValu7 = 1
      End If
      If SelU > 0 Then
         gsG1B02 = "cmdStat 20"
         iValu2 = SelU
         frmChartPan.lblOBJ.Caption = " " + Objs(iValu2).Nm
         frmChartPan.lblClass = "Type: " + Str$(Objs(iValu2).ObjTyp)
         frmChartPan.lblID = " ID " + Str$(iValu2)
         frmChartPan.lblInfo1 = Objs(iValu2).RName
         frmChartPan.lblInfo2 = Objs(iValu2).HName
         frmChartPan.lblInfo3 = ""
         frmChartPan.lblSpeed = ""
         If Objs(iValu2).Heading > 0 Then frmChartPan.lblInfo3 = "Heading: " + Str$(Objs(iValu2).Heading)
         If Objs(iValu2).Warp > 0 Then frmChartPan.lblSpeed = "Warp:" + Str$(Objs(iValu2).Warp)
      End If
   Else
      gsG1B02 = "cmdStat 21"
      frmChartPan.lblOBJ = "Space. . ."
      frmChartPan.lblClass = ""
      frmChartPan.lblID = ""
      frmChartPan.lblSpeed = ""
      frmChartPan.lblInfo2 = ""
      frmChartPan.lblInfo1 = ""
      frmChartPan.lblInfo3 = ""
   End If
   iVal12 = 0
   gsG1B02 = "cmdStat 22"
   For iValu2 = 1 To giG1D70
      If giGa1092(iValu2) = Cx Then
         If giGa10A8(iValu2) = Cy Then
            iVal12 = iVal12 + 1
            If giGa10BE(iValu2) = gi10EA Then iValu9 = 1
         End If
      End If
   Next iValu2
   For iValu2 = 1 To 500
      If giGa104C(iValu2) = Cx Then
         If giGa1062(iValu2) = Cy Then
            If giGa1078(iValu2) = gi10EA Then
               iValu4 = 1
               iValu5 = 1
               If giGa1146(iValu2) > 0 Then iVal13 = 1
            Else
               If giGa1102(iValu2) > 0 Then iValu1 = 1
            End If
         End If
      End If
   Next iValu2
   If iValu4 = 0 Then
      frmChartPan.cmdPlanet.Visible = False
   Else
      frmChartPan.cmdPlanet.Visible = True
   End If
   If iValu9 = 0 Then
      frmChartPan.cmdShip.Visible = False
   Else
      frmChartPan.cmdShip.Visible = True
   End If
   If iVal13 = 0 Then
      frmChartPan.cmdSbase.Visible = False
   Else
      frmChartPan.cmdSbase.Visible = True
   End If
   gsG1B02 = "cmdStat 23"
   If iValu7 = 0 Then
      frmChartPan.cmdNotes.Visible = False
      frmChartPan.ledNOTE.Visible = False
   Else
      frmChartPan.cmdNotes.Visible = True
      iVal14 = 0
      If SelP > 0 Then
         TraceObj 1, SelP, iVal14
      End If
      If SelE > 0 Then
         TraceObj 2, SelE, iVal14
      End If
      If iVal14 = 1 Then
         frmChartPan.ledNOTE.Visible = True
      Else
         frmChartPan.ledNOTE.Visible = False
      End If
   End If
   gsG1B02 = "cmdStat 24"
   If iValu5 = 0 Then
      frmChartPan.cmdFact.Visible = False
   Else
      frmChartPan.cmdFact.Visible = True
   End If
   If iValu3 = 0 Then
      frmChartPan.cmdScan.Visible = False
   Else
      frmChartPan.cmdScan.Visible = True
   End If
   If iValu1 = 1 Then
      frmChartPan.cmdSurvey.Visible = True
   Else
      frmChartPan.cmdSurvey.Visible = False
   End If
   If iVal12 > 1 Then
      cmdUP.Visible = True
   Else
      cmdUP.Visible = False
   End If
   Exit Sub

L_3340:
   LoadLocaleC
Resume Next
End Sub

Sub cmdSurvey_Click ()
   iValu1 = 0
   For iValu2 = 1 To 500
      If Cx = giGa104C(iValu2) Then
         If Cy = giGa1062(iValu2) Then
           iValu1 = iValu2
           Exit For
         End If
      End If
   Next iValu2
   If iValu1 > 0 Then SelP = iValu1
   If SelP > 0 Then
      If giGa1102(SelP) > 0 Then
         If giGa111A > 0 Then
            XLoadBaseD giGa1102(giGa111A)
            UpdPlanData2 giGa111A
            If giGa1146(giGa111A) > 0 Then
               gsG1B02 = " Blue 34"
               WarnBase giGa1146(giGa111A)
            End If
         End If
         giGa111A = SelP
         ReadShipDt giGa1102(giGa111A)
         PrefDumpData giGa111A
         If giGa1146(giGa111A) > 0 Then PrepRace giGa1146(giGa111A)
         If Stat(1) = 1 Then
            frmPlanet.Hide
            Stat(1) = -1
         End If
         frmSurvey.Show
         frmSurvey.cmdRefresh = True
      End If
   End If
End Sub

Sub cmdUP_Click ()

   iValu1 = SelE + 1
   If iValu1 > 500 Then iValu1 = 1
   iValu2 = 0
   For iValu3 = iValu1 To 500
      If Cx = giGa1092(iValu3) Then
         If Cy = giGa10A8(iValu3) Then
            iValu2 = iValu3
            Exit For
         End If
      End If
    Next iValu3
    If iValu2 = 0 Then
       For iValu3 = 1 To giG1D70
          If Cx = giGa1092(iValu3) Then
             If Cy = giGa10A8(iValu3) Then
                iValu2 = iValu3
                Exit For
             End If
          End If
       Next iValu3
    End If
    If iValu2 > 0 And Cx > 0 Then
       Sig 14
       SelP = 0
       SelE = iValu2
       SelM = 0
       SelS = 0
       SelX = 0
       SelU = 0
       frmChartPan.cmdStats.Value = True
       MapBx 1
    End If
End Sub

Sub Form_Activate ()


   If chkMine.Value = True Then FuelUsage
   If FormActive = 1 Then
      gi1D92 = 1
      FormActive = 0
   End If
   If chkOntop.Value <> True Then
      FormActive = 1
   End If
End Sub

Sub Form_Deactivate ()

  Px(23) = frmChartPan.Left
  Py(23) = frmChartPan.Top
  glGa125E(23) = frmChartPan.Height
  glGa1248(23) = frmChartPan.Width
End Sub

Sub Form_KeyDown (KeyCode As Integer, Shift As Integer)


   If KeyCode = &H24 Then
     If frmRace.Visible = True Then frmRace.SetFocus
     If frmbutbar.Visible = True Then frmbutbar.SetFocus
   End If
   If KeyCode = &H1B Then
      cmdClose = True
   End If
End Sub

Sub Form_KeyPress (KeyAscii As Integer)
   sText1$ = LCase(Chr$(KeyAscii))
   Select Case sText1$
      Case "d"
         gi1D92 = 1
      Case "n"
         Sig 3
         glG169C = Cx
         glG16A0 = Cy
         MapBlue
      Case "m"
         Sig 4
         glG1694 = Cx
         glG1698 = Cy
         MapBlue
      Case ","
         Sig 4
         glG1694 = 0
         glG1698 = 0
         glG169C = 0
         glG16A0 = 0
         For iValu2 = 1 To 5
            giG16E0(iValu2) = 0
            giG16F6(iValu2) = 0
         Next iValu2
         MapBlue
      Case "g"
         cmdClose = True
      Case "y"
         If cmdSurvey.Visible = True Then
            cmdSurvey = True
         End If
      Case "'"
         SyncItems
      Case "s"
         If cmdShip.Visible = True Then
            cmdShip = True
         End If
      Case "b"
         If cmdSbase.Visible = True Then
            cmdSbase = True
         End If
      Case "p"
         If cmdPlanet.Visible = True Then
            cmdPlanet = True
         End If
      Case "h"
         cmdHYP = True
      Case "j"
         If cmdFact.Visible = True Then
            cmdFact = True
         End If
      Case "v"
         If cmdScan.Visible = True Then
            cmdScan = True
         End If
      Case "c"
         cmdCenter = True
      Case "."
         optScale(1) = True
      Case "5"
         optScale(2) = True
      Case "1"
         optScale(3) = True
      Case "2"
         optScale(4) = True
      Case "3"
         optScale(5) = True
      Case "4"
         optScale(6) = True
      Case "w"
         chkWayPoint.Value = Not (chkWayPoint.Value)
      Case "e"
         chkMine.Value = Not (chkMine.Value)
      Case "i"
         chkION.Value = Not (chkION.Value)
      Case "x"
         chkBoom.Value = Not (chkBoom.Value)
      Case "r"
         chkGrid.Value = Not (chkGrid.Value)
      Case "l"
         chkHYP.Value = Not (chkHYP.Value)
      Case "t"
         cmdPlotMinerals = True
      Case "o"
         chkOntop.Value = Not (chkOntop.Value)
      Case "u"
         chkAutoScroll.Value = Not (chkAutoScroll.Value)
      Case "a"
         If cmdMax.Visible = True Then
            cmdMax = True
            DoEvents
         End If
         cmdNorm = True
      Case "f", "*"
         cmdFind = True
      Case "-"
         For iValu2 = 1 To 6
            If optScale(iValu2) = True Then iValu3 = iValu2
         Next iValu2
         If iValu3 > 1 Then
            optScale(iValu3 - 1) = True
         End If
      Case "+"
         For iValu2 = 1 To 6
            If optScale(iValu2) = True Then iValu3 = iValu2
         Next iValu2
         If iValu3 < 6 Then
            optScale(iValu3 + 1) = True
         End If
   End Select
End Sub

Sub Form_Load ()







   On Error GoTo L_4a82
   gsG1B02 = "ChartPan Load 1"
   mVarI024 = 1
   mVarI026 = 1
   If WindowState = 0 Then
      frmChartPan.Move Px(23), Py(23)
      If glGa1248(23) > 50 Then
         iValu1 = 0
         If Height <> glGa125E(23) Then iValu1 = 1
         If Width <> glGa1248(23) Then iValu1 = 1
         mVarI028 = 1
         frmChartPan.Height = glGa125E(23)
         frmChartPan.Width = glGa1248(23)
         mVarI028 = 0
         If iValu1 = 1 Then cmdResize_Click
      End If
   End If
   If giG16AE > 0 Or glG16A6 > 0 Then
      gsG1B02 = "ChartPan Load 2"
      If (giG16AE And 1) = 1 Then chkWayPoint.Value = True
      If (giG16AE And 2) = 2 Then chkMine.Value = True
      If (giG16AE And 4) = 4 Then chkION.Value = True
      If (giG16AE And 8) = 8 Then chkBoom.Value = True
      If (giG16AE And 16) = 16 Then chkGrid.Value = True
      If (giG16AE And 32) = 32 Then chkHYP.Value = True
      If (giG16AE And 64) = 64 Then chkAutoScroll.Value = True
      Ans = -222
      If (giG16AE And 128) = 128 Then
         chkOntop.Value = False
         iValu1 = 0
      Else
         chkOntop.Value = True
         iValu1 = 1
      End If
      optScale(giG16A4) = True
   End If
   If chkOntop.Value = True Then
      mVarI022 = SetWindowWord(Me.hWnd, GWW_HWNDPARENT, frmChart.hWnd)
   End If
   Ans = 0
   If chkAutoScroll.Value = True Then
      giG16BC = 1
   Else
      giG16BC = 0
   End If
   If giG1B10 Then
      chkRMC.Value = True
   Else
      chkRMC.Value = False
   End If
   mVarI024 = 0
   Ans = 777
   frmChart.Show
   DoEvents
   Ans = 0
   If giG1D66 = 13 Then
      frmChartPan.Tips1.Enabled = False
   Else
      frmChartPan.Tips1.Enabled = True
   End If
   If giG1D68 = 1 Then
      VSE2.Visible = True
   Else
      VSE2.Visible = False
   End If
   If giG1D68 = 1 Then
      VSElastic1.AutoSizeChildren = 0
      VSE1.Align = 1
      VSE2.Visible = True
      VSE2.Align = 2
      VSE1.Height = Height * .45
      VSE2.Height = (Height - VSE1.Height) * .8
      cmdMax.Visible = False
      cmdRestore.Visible = True
      VSE1.Align = 0
      VSE2.Align = 0
      VSE1.Top = 0
      VSE2.Top = VSE1.Top + VSE1.Height
      VSElastic1.AutoSizeChildren = 7
   Else
      If glGa125E(23) < 20 Then Height = Height / 2
      frmChartPan.Show
      DoEvents
      VSE1.Align = 5
      VSE2.Visible = False
      cmdMax.Visible = True
      cmdRestore.Visible = False
   End If
   cmdSurvey.Tag = "Planetary mineral survey"
   cmdMax.Tag = "Full size control panel"
   cmdSbase.Tag = "Go to starbase at this location"
   cmdFact.Tag = "Build factories, mines and defense"
   cmdHYP.Tag = "Draw 350 LY hyper circle around current object"
   cmdShip.Tag = "Go to starship at this location that you own"
   cmdHYPCLEAR.Tag = "Clear all hyper circles"
   cmdScan.Tag = "Visual ship scan"
   cmdColor.Tag = "Mark planet with a color"
   cmdUP.Tag = "Next ship at this point"
   cmdCenter.Tag = "Center map on current object"
   optScale(1).Tag = "25% Zoom"
   optScale(2).Tag = "50% Zoom"
   optScale(3).Tag = "Normal Zoom"
   optScale(4).Tag = "200% Zoom"
   optScale(5).Tag = "300% Zoom"
   optScale(6).Tag = "400% Zoom"
   chkWayPoint.Tag = "Show waypoints of all ships"
   chkMine.Tag = "Show mine fields"
   chkION.Tag = "Show ion storms"
   chkBoom.Tag = "Show ship explosions"
   chkGrid.Tag = "Show grid lines"
   chkHYP.Tag = "Show hyper jump lines for ships with a friendly code of HYP"
   cmdFind.Tag = "Find object"
   cmdNorm.Tag = "Adjust panel size to default size"
   chkOntop.Tag = "Control panel is always on top of starchart"
   chkRMC.Tag = "Right mouse click centers map"
   chkAutoScroll.Tag = "Toggle between auto scroll and scroll bars"
   frmChartPan.Caption = "Star Chart Control Panel"
   Exit Sub
L_4a82:
   LoadLocaleC
Resume Next
End Sub

Sub Form_MouseUp (Button As Integer, Shift As Integer, X As Single, Y As Single)
   Beep
End Sub

Sub Form_Resize ()


   If mVarI028 = 0 Then cmdResize = True
End Sub

Sub Form_Unload (Cancel As Integer)

   If iValu1 > 0 Then
      iValu2 = SetWindowWord(Me.hWnd, GWW_HWNDPARENT, mVarI022)
      iValu1 = 0
   End If
   Stat(7) = 0
   giG16AE = 0
   If chkWayPoint.Value = True Then giG16AE = giG16AE Or 1
   If chkMine.Value = True Then giG16AE = giG16AE Or 2
   If chkION.Value = True Then giG16AE = giG16AE Or 4
   If chkBoom.Value = True Then giG16AE = giG16AE Or 8
   If chkGrid.Value = True Then giG16AE = giG16AE Or 16
   If chkHYP.Value = True Then giG16AE = giG16AE Or 32
   If chkAutoScroll.Value = True Then giG16AE = giG16AE Or 64
   If chkOntop.Value = False Then giG16AE = giG16AE Or 128
   Px(23) = frmChartPan.Left
   Py(23) = frmChartPan.Top
   glGa125E(23) = frmChartPan.Height
   glGa1248(23) = frmChartPan.Width
   glG16B8 = frmChart.WindowState
   For iValu3 = 1 To 6
      If optScale(iValu3) = True Then giG16A4 = iValu3
   Next iValu3
   Unload frmChart
End Sub

Sub optScale_Click (Index As Integer, Value As Integer)
   Select Case Index
      Case 1
         glG12B2 = 1
      Case 2
         glG12B2 = 2
      Case 3
         glG12B2 = 4
      Case 4
         glG12B2 = 8
      Case 5
         glG12B2 = 12
      Case 6
         glG12B2 = 16
   End Select
   iValu2 = 200 - glG12B2 * 12
   frmChart.scrX.SmallChange = iValu2
   frmChart.scrY.SmallChange = iValu2
   If mVarI024 = 1 Then Exit Sub
   MapBlue
   MapBx 1
End Sub

Sub cmdResize_Click ()
    Static mVarI0160 As Integer



   If mVarI0160 = 0 Then
      mVarI0160 = 1
      Exit Sub
   End If
   giG1D96 = 0
   If Height < glGa125E(23) Then giG1D96 = 1
   If Width < glGa1248(23) Then giG1D96 = 1
   VSElastic1.Visible = False
   fValu1! = frmChartPan.ScaleHeight
   fValu2! = frmChartPan.ScaleWidth
   If VSE2.Visible = False Then fValu1! = fValu1! * 2.5
   fValu3! = fValu1! / 210
   fValu4! = fValu2! / 300
   fValu3! = Int(fValu3! * 4) / 4
   fValu4! = Int(fValu4! * 4) / 4
   If fValu3! < fValu4! Then
      fValu5! = fValu3!
   Else
      fValu5! = fValu4!
   End If
   fValu6! = giG16C8(5)
   fValu6! = fValu6! / 100
   fValu5! = fValu5! * fValu6!
   If fValu5! < .1 Then fValu5! = .1
   If giG1D98 = 1 Then
      If fValu5! < 1 Then fValu5! = 1
   End If
   fValu7! = fValu5! * 9.75
   fValu8! = fValu5! * 12
   fValu9! = fValu5! * 8.25
   chkAutoScroll.FontSize = fValu9!
   chkBoom.FontSize = fValu9!
   chkGrid.FontSize = fValu9!
   chkHYP.FontSize = fValu9!
   chkION.FontSize = fValu9!
   chkMine.FontSize = fValu9!
   chkOntop.FontSize = fValu9!
   chkWayPoint.FontSize = fValu9!
   chkRMC.FontSize = fValu9!
   cmdCenter.FontSize = fValu9!
   cmdPlotMinerals.FontSize = fValu9!
   cmdScan.FontSize = fValu9!
   Label2.FontSize = fValu9!
   lblOBJ.FontSize = fValu9!
   lblClass.FontSize = fValu9!
   lblDist.FontSize = fValu7!
   lblID.FontSize = fValu9!
   lblInfo1.FontSize = fValu9!
   lblInfo2.FontSize = fValu9!
   lblInfo3.FontSize = fValu9!
   lblPlot.FontSize = fValu9!
   lblSpeed.FontSize = fValu9!
   lblXY.FontSize = fValu9!
   For iValu1 = 1 To 6
      optScale(iValu1).FontSize = fValu9!
   Next iValu1
   VSElastic1.Visible = True
   If mVarI026 = 1 Then
      mVarI026 = 0
      Exit Sub
   End If
   If Ans <> 777 And Stat(7) = 1 And mVarI024 <> 1 And giG1D96 = 1 Then
      gi1D92 = 1
   End If
End Sub

' Sub SyncItems - Sync Items
Sub SyncItems ()

   If SelP > 0 Then
      If Stat(3) <> 1 Then
         frmNote.Tag = Str(SelP)
         frmNote.cmdLoadP = True
         frmNote.Tag = ""
         Stat(3) = 1
      Else
         frmNote.cmdSave = True
         frmNote.Tag = Str(SelP)
         frmNote.cmdLoadP = True
         frmNote.Tag = ""
         frmNote.SetFocus
      End If
   End If
   If SelE > 0 Then
      If Stat(13) <> 1 Then
         frmNoteS.Show
         Stat(13) = 1
      Else
         frmNoteS.cmdSave = True
         frmNoteS.SetFocus
      End If
      frmNoteS.Tag = Str(SelE)
      frmNoteS.cmdLoad = True
   End If
End Sub

