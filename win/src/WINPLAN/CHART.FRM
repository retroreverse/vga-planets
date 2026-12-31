VERSION 2.00
Begin Form frmChart 
   BackColor       =   &H00000000&
   Caption         =   "Starcharts"
   ClientHeight    =   5925
   ClientLeft      =   240
   ClientTop       =   345
   ClientWidth     =   6945
   FontBold        =   -1
   FontItalic      =   0
   FontName        =   "Times New Roman"
   FontSize        =   8.25
   FontStrikethru  =   0
   FontTransparent =   0
   FontUnderline   =   0
   ForeColor       =   &H00C0C0C0&
   Height          =   6330
   Icon            =   CHART.FRX:0000
   KeyPreview      =   -1
   Left            =   180
   LinkTopic       =   "Form4"
   ScaleMode       =   3
   Top             =   0
   Visible         =   0
   Width           =   7065
   Begin Timer Timer1 
      Interval        =   100
      Left            =   6600
      Top             =   5640
   End
   Begin HScrollBar scrX 
      Height          =   240
      LargeChange     =   100
      Left            =   0
      Max             =   3100
      Min             =   900
      SmallChange     =   100
      TabIndex        =   2
      Top             =   5640
      Value           =   900
      Visible         =   0
      Width           =   6735
   End
   Begin VScrollBar scrY 
      Height          =   5655
      LargeChange     =   100
      Left            =   6600
      Max             =   900
      Min             =   3100
      SmallChange     =   100
      TabIndex        =   1
      Top             =   0
      Value           =   900
      Visible         =   0
      Width           =   255
   End
   Begin SSCommand cmdPopPan 
      BevelWidth      =   3
      Height          =   255
      Left            =   6720
      Picture         =   CHART.FRX:0302
      TabIndex        =   0
      Top             =   5640
      Width           =   255
   End
End
' --------------------------------------------------------------------------
' CHART.FRM - Scrollable 2D starmap canvas and waypoint plotting window
' --------------------------------------------------------------------------
DefLng A-Z
Declare Function GetDC Lib "User" (ByVal hWnd As Integer) As Integer
Declare Function ReleaseDC Lib "User" (ByVal hWnd As Integer, ByVal hDC As Integer) As Integer
Declare Function GetDeviceCaps Lib "GDI" (ByVal hDC As Integer, ByVal nIndex As Integer) As Integer
Dim mVar22 As Long
Dim mVar26 As Long
Dim mVar2A As Long
Dim mVar2E As Long
Dim mVar32 As Long
Dim mVar36 As Long
Dim mVar3A As Long
Dim mVar3E As Long
Dim mVar42 As Integer
Dim mVar44 As Long
Const mVar48 = 88
Const mVar4A = 90
' Sub CenterView - Center View
Sub CenterView ()





























































































































   If mVar44 > 1000 Then mVar44 = 1000
    Static mVar4C As Integer
   If mVar4C = 1 Then Exit Sub
   mVar4C = 1
   If gi1D92 = 1 Then
      If mVar44 > 3 Then
         MapBlue
         MapBx 1
         mVar44 = 0
      End If
      gi1D92 = 0
   End If
   mVar4C = 0
End Sub

Sub cmdPopPan_Click ()
   frmChartPan.SetFocus
End Sub

Sub cmdPopPan_KeyDown (KeyCode As Integer, Shift As Integer)


   If KeyCode = &H24 Then
     If frmRace.Visible = True Then frmRace.SetFocus
     If frmbutbar.Visible = True Then frmbutbar.SetFocus
   End If
   If KeyCode = &H1B Then
      frmChartPan.cmdClose = True
   End If
End Sub

Sub cmdPopPan_KeyPress (KeyAscii As Integer)
   If lVa1 = 1 Then Exit Sub
   Mark KeyAscii%
End Sub

' Function DistBetweenTwoPoints - Dist Between Two Points
Function DistBetweenTwoPoints% (pArg1 As Long, pArg2 As Integer)

   iVa1% = GetDC(0)
   If (pArg2% = 0) Then
    Dim iVa3 As Integer
    Const mVar6E = 1440
      iVa3% = GetDeviceCaps(iVa1%, mVar48)
   Else
      iVa3% = GetDeviceCaps(iVa1%, mVar4A)
   End If
   iVa1% = ReleaseDC(0, iVa1%)
   DistBetweenTwoPoints = (pArg1& / mVar6E%) * iVa3
End Function

' Sub FitScroll - Fit Scroll
Sub FitScroll ()

   On Error GoTo L_42c
   gsG1B02 = "FitScroll 1"
   If WindowState = 0 Or WindowState = 2 Then
      If ScaleWidth < 100 Then
         Width = Screen.Width * .9
         Height = Screen.Height * .9
      End If
      If ScaleHeight < 100 Then
         Height = Screen.Height * .9
         Width = Screen.Width * .9
      End If
      lVa1 = frmChart.ScaleWidth - cmdPopPan.Width
      lVa2 = frmChart.ScaleHeight - cmdPopPan.Height
      cmdPopPan.Move lVa1, lVa2
      scrX.Width = lVa1
      scrX.Top = lVa2 + 1
      scrY.Left = lVa1
      scrY.Height = lVa2
      scrY.Top = 0
      If giG16BC = 0 Then
         scrY.Visible = True
         scrX.Visible = True
         cmdPopPan.Visible = True
      Else
         scrY.Visible = False
         scrX.Visible = False
         cmdPopPan.Visible = False
      End If
   End If
   Exit Sub

L_42c:
   LoadLocaleC
Resume Next
End Sub

Sub Form_Activate ()








   Timer1.Enabled = True
   frmChart.Tag = ""
End Sub

Sub Form_Deactivate ()
   If WindowState = 0 Then
      Px(7) = Left
      Py(7) = Top
      glGa1248(7) = Width
      glGa125E(7) = Height
   End If
   giGa1274(7) = WindowState
End Sub

Sub Form_KeyDown (KeyCode As Integer, Shift As Integer)






   If KeyCode = &H24 Then
     If frmRace.Visible = True Then frmRace.SetFocus
     If frmbutbar.Visible = True Then frmbutbar.SetFocus
   End If
   If KeyCode = &H1B Then
      frmChartPan.cmdClose = True
   End If
   If KeyCode = &H25 Then
      lVa1 = 200 - glG12B2 * 12
      glG12B6 = glG12B6 - lVa1
      MapBlue
      MapBx 1
      KeyCode = 0
   End If
   If KeyCode = &H27 Then
      lVa1 = 200 - glG12B2 * 12
      glG12B6 = glG12B6 + lVa1
      MapBlue
      MapBx 1
      KeyCode = 0
   End If
   If KeyCode = &H26 Then
      lVa1 = 200 - glG12B2 * 12
      glG12BA = glG12BA + lVa1
      MapBlue
      MapBx 1
      KeyCode = 0
   End If
   If KeyCode = &H28 Then
      lVa1 = 200 - glG12B2 * 12
      glG12BA = glG12BA - lVa1
      MapBlue
      MapBx 1
      KeyCode = 0
   End If
End Sub

Sub Form_KeyPress (KeyAscii As Integer)
   Mark KeyAscii%
End Sub

Sub Form_Load ()


   On Error GoTo L_88a
   gsG1B02 = "Chart Load 1"
   mVar42 = 1
   If glG12B2 = 0 Then
      glG12B2 = 4
      glG12B6 = 2000
      glG12BA = 2000
   End If
   WindowState = giGa1274(7)
   If WindowState = 0 Then
      frmChart.Move Px(7), Py(7)
      Ans = 777
      frmChart.Height = glGa125E(7)
      frmChart.Width = glGa1248(7)
      Ans = 0
   End If
   If WindowState = 2 Then
      giG1692 = 1
   Else
      giG1692 = 0
   End If
   FormActive = 0
   frmChart.Show
   DoEvents
   FitScroll
   DoEvents
   mVar42 = 0
   Exit Sub
   frmChart.Caption = "Starcharts"
L_88a:
   LoadLocaleC
Resume Next
End Sub

Sub Form_MouseDown (Button As Integer, Shift As Integer, X As Single, Y As Single)
   lVa1 = X
   lVa2 = Y
   If Button = 1 Then
      PlotCross lVa1, lVa2, Shift
   End If
   If Button = 2 Then
      RedrawView lVa1, lVa2
   End If
   If Stat(5) = 1 Then
      If (Cx > 700 And Cx < 3300) And (Cy > 700 And Cy < 3300) Then
         frmShip.cmdLock.Visible = True
      Else
         frmShip.cmdLock.Visible = False
      End If
   End If
End Sub

Sub Form_MouseMove (Button As Integer, Shift As Integer, X As Single, Y As Single)








   If frmChart.Top <> mVar3A Then
      SyncScroll
      mVar3A = frmChart.Left
      mVar3E = frmChart.Top
   Else
      If frmChart.Left <> mVar3E Then
         SyncScroll
         mVar3A = frmChart.Left
         mVar3E = frmChart.Top
      End If
   End If
    Dim uRe1 As POINTAPI
    Static mVar11A As Integer
    Static mVar11C As Integer
    Static u11E As Integer
   If mVar11A = 1 Then Exit Sub
   mVar11A = 1
   Call GetCursorPos(uRe1)
   lVa1 = uRe1.X
   lVa2 = uRe1.Y
   If lVa1 < mVar22 Then mVar11C = 1
   If lVa1 > mVar32 Then mVar11C = 1
   If lVa2 < mVar26 Then mVar11C = 1
   If lVa2 > mVar36 Then mVar11C = 1
   lVa3 = (18 - glG12B2) * 2
   While mVar11C = 1 And giG16BC = 1
      While giG1D78 = 0
         DoEvents
      Wend
      giG1D78 = 0
      Call GetCursorPos(uRe1)
      lVa4 = WindowFromPoint(uRe1.Y, uRe1.X)
      If lVa4 <> frmChart.hWnd Then
         GoTo L_cd8
      End If
      lVa1 = uRe1.X
      lVa2 = uRe1.Y
      If lVa1 > mVar2A And lVa2 < mVar2E Then
         GoTo L_cd8
      End If
      If lVa2 < mVar26 Then
        lVa5 = 1
        If glG12BA < 4000 Then glG12BA = glG12BA + lVa3
      End If
      If lVa2 > mVar36 Then
        lVa5 = 1
        If glG12BA > 0 Then glG12BA = glG12BA - lVa3
      End If
      If lVa1 < mVar22 Then
        lVa5 = 1
        If glG12B6 > 0 Then glG12B6 = glG12B6 - lVa3
      End If
      If lVa1 > mVar32 Then
        lVa5 = 1
        If glG12B6 < 4000 Then glG12B6 = glG12B6 + lVa3
      End If
      If lVa5 = 0 Then GoTo L_cd8
      lVa5 = 0
      MapBlue
      MapBx 1
   Wend

L_cd8:
   mVar11C = 0
   mVar11A = 0
   Exit Sub
End Sub

Sub Form_Paint ()

   gi1D92 = 1
End Sub

Sub Form_QueryUnload (Cancel As Integer, UnloadMode As Integer)
   Unload frmChartPan
End Sub

Sub Form_Resize ()
   mVar3A = frmChart.Left
   mVar3E = frmChart.Top
   SyncScroll
   If Ans = 777 Or mVar42 = 1 Then Exit Sub
   FitScroll
   DoEvents
   If Height > 1400 And Width > 1400 Then
      gi1D92 = 1
   End If
   If (Height < 1400 And Width < 1400) Or WindowState = 1 Then
      frmChartPan.Hide
   Else
      If frmChartPan.Visible = False Then
         frmChartPan.Show
      End If
   End If
   If frmChart.WindowState = 2 Then
      giG1692 = 1
   Else
      giG1692 = 0
   End If
End Sub

Sub Form_Unload (Cancel As Integer)
   If mVar42 = 1 Then
      Cancel = True
      Exit Sub
   End If
   Stat(7) = 0
   If WindowState = 0 Then
      Px(7) = Left
      Py(7) = Top
      glGa1248(7) = Width
      glGa125E(7) = Height
   End If
   giGa1274(7) = WindowState
   If frmPickOBJ.Visible = True Then Unload frmPickOBJ
   Unload frmChartPan
End Sub

Sub scrX_Change ()
   If giG16BE = 1 Then Exit Sub
   giG16BE = 1
   glG12B6 = scrX.Value
   glG12BA = scrY.Value
   MapBlue
   MapBx 1
   giG16BE = 0
End Sub

Sub scrX_KeyDown (KeyCode As Integer, Shift As Integer)


   If KeyCode = &H24 Then
     If frmRace.Visible = True Then frmRace.SetFocus
     If frmbutbar.Visible = True Then frmbutbar.SetFocus
   End If
   If KeyCode = &H1B Then
      frmChartPan.cmdClose = True
   End If
End Sub

Sub scrX_KeyPress (KeyAscii As Integer)
   Mark KeyAscii%
End Sub

Sub scrX_Scroll ()
   If giG16BE = 1 Then Exit Sub
   giG16BE = 1
   glG12B6 = scrX.Value
   glG12BA = scrY.Value
   MapBlue
   MapBx 1
   giG16BE = 0
End Sub

Sub scrY_Change ()
   If giG16BE = 1 Then Exit Sub
   giG16BE = 1
   glG12B6 = scrX.Value
   glG12BA = scrY.Value
   MapBlue
   MapBx 1
   giG16BE = 0
End Sub

Sub scrY_KeyDown (KeyCode As Integer, Shift As Integer)


   If KeyCode = &H24 Then
     If frmRace.Visible = True Then frmRace.SetFocus
     If frmbutbar.Visible = True Then frmbutbar.SetFocus
   End If
   If KeyCode = &H1B Then
      frmChartPan.cmdClose = True
   End If
End Sub

Sub scrY_KeyPress (KeyAscii As Integer)
   Mark KeyAscii%
End Sub

Sub scrY_Scroll ()
   If giG16BE = 1 Then Exit Sub
   giG16BE = 1
   glG12B6 = scrX.Value
   glG12BA = scrY.Value
   MapBlue
   MapBx 1
   giG16BE = 0
End Sub

Sub Timer1_Timer ()


   giG1D78 = 1
    Static mVa232 As Integer
   mVa232 = mVa232 + 1
   mVar44 = mVar44 + 1
   If mVa232 > 3 Then
      CenterView
      mVa232 = 0
   End If
End Sub

' Sub Mark - Mark
Sub Mark (pAra1 As Integer)
   If pAra1 = 13 Then
      frmChartPan.SetFocus
   End If
   sTe1$ = LCase(Chr$(pAra1))
   Select Case sTe1$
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
         MapBlue
      Case "c"
         frmChartPan.Show
         frmChartPan.SetFocus
      Case "p"
         If Stat(1) = 1 Then frmPlanet.SetFocus
      Case "b"
         If Stat(6) = 1 Then frmSbase.SetFocus
      Case "s"
         If Stat(5) = 1 Then frmShip.Show
      Case "w"
         If Stat(5) = 1 Then frmShip.cmdLock = True
      Case "g"
         frmChartPan.cmdClose = True
      Case "v"
         frmChartPan.cmdScan = True
      Case "."
         frmChartPan.optScale(1) = True
      Case "5"
         frmChartPan.optScale(2) = True
      Case "1"
         frmChartPan.optScale(3) = True
      Case "2"
         frmChartPan.optScale(4) = True
      Case "3"
         frmChartPan.optScale(5) = True
      Case "4"
         frmChartPan.optScale(6) = True
      Case "-"
         For lVa1 = 1 To 6
            If frmChartPan.optScale(lVa1) = True Then lVa2 = lVa1
         Next lVa1
         If lVa2 > 1 Then
            frmChartPan.optScale(lVa2 - 1) = True
         End If
      Case "+"
         For lVa1 = 1 To 6
            If frmChartPan.optScale(lVa1) = True Then lVa2 = lVa1
         Next lVa1
         If lVa2 < 6 Then
            frmChartPan.optScale(lVa2 + 1) = True
         End If
   End Select
   pAra1 = 0
End Sub

' Sub PlotCross - Plot Cross
Sub PlotCross (pArg5 As Long, pArg6 As Long, pArg2 As Integer)
















   MapBx 0
    Dim iVa1 As Integer
    Dim lVa12 As Long
   lVa1 = frmChart.Height + 200
   lVa2 = frmChart.Width + 800
   lVa3 = lVa2 \ 32
   lVa4 = lVa1 \ 32
   Cx = glG12B6 - 4 * (lVa3 - pArg5) \ glG12B2
   Cy = glG12BA - 4 * (pArg6 - lVa4) \ glG12B2
   lVa7 = 0
   lVa8 = 0
   lVa9 = 210 - glG12B2 * 10
   For iVa1 = 1 To 500
      lVa10 = Abs(Cx - giGa104C(iVa1))
      If lVa10 < 100 Then
         lVa11 = Abs(Cy - giGa1062(iVa1))
         If lVa11 < 100 Then
            lVa12 = lVa10 ^ 2 + lVa11 ^ 2
            If lVa12 < lVa9 Then
               lVa7 = lVa7 + 1
               lVa13 = iVa1
            End If
         End If
      End If
   Next iVa1
   For iVa1 = 1 To giG1D70
      lVa10 = Cx - giGa1092(iVa1)
      If lVa10 < 100 Then
         lVa11 = Abs(Cy - giGa10A8(iVa1))
         If lVa11 < 100 Then
            lVa12 = Abs(lVa10 ^ 2 + lVa11 ^ 2)
            If lVa12 < lVa9 Then
               lVa8 = lVa8 + 1
               lVa14 = iVa1
            End If
         End If
      End If
   Next iVa1
   If frmChartPan.chkMine = True And pArg2 = 0 Then
      For iVa1 = 1 To giG1D6E
         If giG1320(iVa1) > 0 Then
            If Cnt13A(iVa1) > 0 Then
               lVa10 = Abs(Cx - giG12DE(iVa1)) - Cnt13A(iVa1)
               If lVa10 < Cnt13A(iVa1) + 10 Then
                  lVa11 = Abs(Cy - giG12F4(iVa1)) - Cnt13A(iVa1)
                  If lVa11 < Cnt13A(iVa1) + 10 Then
                     If lVa10 < 0 Then lVa10 = 0
                     If lVa11 < 0 Then lVa11 = 0
                     lVa12 = Sqr(lVa10 ^ 2 + lVa11 ^ 2)
                     If lVa12 <= 5 Then
                        lVa15 = lVa15 + 1
                        lVa16 = iVa1
                     End If
                  End If
               End If
            End If
         End If
      Next iVa1
   End If
   If frmChartPan.chkION = True And pArg2 = 0 Then
      For iVa1 = 1 To 50
         If giG13BC(iVa1) > 0 Then
            lVa10 = Abs(Cx - giG137A(iVa1)) - giG13A6(iVa1)
            If lVa10 < giG13A6(iVa1) + 10 Then
               lVa11 = Abs(Cy - giG1390(iVa1)) - giG13A6(iVa1)
               If lVa11 < giG13A6(iVa1) + 10 Then
                  If lVa10 < 0 Then lVa10 = 0
                  If lVa11 < 0 Then lVa11 = 0
                  lVa12 = Sqr(lVa10 ^ 2 + lVa11 ^ 2)
                  If lVa12 <= 5 Then
                     lVa17 = lVa17 + 1
                     lVa18 = iVa1
                  End If
               End If
            End If
         End If
      Next iVa1
   End If
   If frmChartPan.chkBoom = True Then
      For iVa1 = 1 To 50
         If giG142A(iVa1) > 0 Then
            lVa10 = Abs(Cx - giG142A(iVa1))
            If lVa10 < 100 Then
               lVa11 = Abs(Cy - giG1440(iVa1))
               If lVa11 < 100 Then
                  lVa12 = lVa10 ^ 2 + lVa11 ^ 2
                  If lVa12 < 185 Then
                     lVa19 = lVa19 + 1
                     lVa20 = iVa1
                  End If
               End If
            End If
         End If
      Next iVa1
   End If
   For iVa1 = 1 To ObjN
      If Objs(iVa1).ObjTyp > 0 Then
         lVa10 = Abs(Cx - Objs(iVa1).X)
         If lVa10 < 100 Then
            lVa11 = Abs(Cy - Objs(iVa1).Y)
            If lVa11 < 100 Then
               lVa12 = lVa10 ^ 2 + lVa11 ^ 2
               If lVa12 < 185 Then
                  lVa21 = lVa21 + 1
                  lV22 = iVa1
               End If
            End If
         End If
      End If
   Next iVa1
   SelP = 0
   SelE = 0
   SelM = 0
   SelS = 0
   SelX = 0
   SelU = 0
   If (lVa7 + lVa8 + lVa15 + lVa17 + lVa19 + lVa21) > 1 Then
      frmPickOBJ.Show 1
      If frmChartPan.chkOntop = False Then gi1D92 = 1
   Else
      SelP = 0
      SelE = 0
      SelM = 0
      SelS = 0
      SelX = 0
      SelU = 0
      If lVa7 = 1 Then
         SelP = lVa13
      End If
      If lVa8 = 1 Then
         SelE = lVa14
      End If
      If lVa15 = 1 Then
         SelM = lVa16
      End If
      If lVa17 = 1 Then
         SelS = lVa18
      End If
      If lVa19 = 1 Then
         SelX = lVa20
      End If
      If lVa21 = 1 Then
         SelU = lV22
      End If
   End If
   If SelE > 0 Then
      Cx = giGa1092(SelE)
      Cy = giGa10A8(SelE)
   End If
   If SelP > 0 Then
      Cx = giGa104C(SelP)
      Cy = giGa1062(SelP)
   End If
   If SelM > 0 Then
      Cx = giG12DE(SelM)
      Cy = giG12F4(SelM)
   End If
   If SelS > 0 Then
      Cx = giG137A(SelS)
      Cy = giG1390(SelS)
   End If
   If SelX > 0 Then
      Cx = giG142A(SelX)
      Cy = giG1440(SelX)
   End If
   If SelU > 0 Then
      Cx = Objs(SelU).X
      Cy = Objs(SelU).Y
   End If
   frmChartPan.cmdStats.Value = True
   MapBx 1
   frmChart.SetFocus
End Sub

' Sub RedrawView - Redraw View
Sub RedrawView (pArg5 As Long, pAr7 As Long)







  If giG1B10 Then
     lVa1 = frmChart.Height + 200
     lVa2 = frmChart.Width + 800
     lVa3 = lVa2 \ 32
     lVa4 = lVa1 \ 32
     lV6 = glG12B6 - 4 * (lVa3 - pArg5) \ glG12B2
     lVa8 = glG12BA - 4 * (pAr7 - lVa4) \ glG12B2
     glG12B6 = lV6
     glG12BA = lVa8
     MapBlue
     MapBx 1
     Exit Sub
   End If
   MapBx 0
   lVa1 = frmChart.Height + 200
   lVa2 = frmChart.Width + 800
   lVa3 = lVa2 \ 32
   lVa4 = lVa1 \ 32
   Cx = glG12B6 - 4 * (lVa3 - pArg5) \ glG12B2
   Cy = glG12BA - 4 * (pAr7 - lVa4) \ glG12B2
    Dim iVa1 As Integer
    Dim lVa14 As Long
   lVa9 = 0
   lVa10 = 0
   lVa11 = 210 - glG12B2 * 10
   For iVa1 = 1 To 500
      lVa12 = Abs(Cx - giGa104C(iVa1))
      If lVa12 < 100 Then
         lVa13 = Abs(Cy - giGa1062(iVa1))
         If lVa13 < 100 Then
            lVa14 = lVa12 ^ 2 + lVa13 ^ 2
            If lVa14 < lVa11 And giGa1078(iVa1) = gi10EA Then
               lVa9 = lVa9 + 1
               lVa15 = iVa1
            End If
         End If
      End If
   Next iVa1
   For iVa1 = 1 To giG1D70
      lVa12 = Cx - giGa1092(iVa1)
      If lVa12 < 100 Then
         lVa13 = Abs(Cy - giGa10A8(iVa1))
         If lVa13 < 100 Then
            lVa14 = Abs(lVa12 ^ 2 + lVa13 ^ 2)
            If lVa14 < lVa11 And giGa10BE(iVa1) = gi10EA Then
               lVa10 = lVa10 + 1
               lVa16 = iVa1
            End If
         End If
      End If
   Next iVa1
   SelP = 0
   SelE = 0
   If (lVa9 + lVa10) > 1 Then
      frmPickOBJ.Show 1
   Else
      SelP = 0
      SelE = 0
      If lVa9 = 1 Then
         SelP = lVa15
      End If
      If lVa10 = 1 Then
         SelE = lVa16
      End If
   End If
   If SelE > 0 Then
      Cx = giGa1092(SelE)
      Cy = giGa10A8(SelE)
   End If
   If SelP > 0 Then
      Cx = giGa104C(SelP)
      Cy = giGa1062(SelP)
   End If
   frmChartPan.cmdStats.Value = True
   MapBx 1
   If SelE > 0 Then
      frmChartPan.cmdShip = True
   End If
   If SelP > 0 Then
      frmChartPan.cmdPlanet = True
   End If
End Sub

' Sub SyncScroll - Sync Scroll
Sub SyncScroll ()


   lVa1 = frmChart.Left
   lVa2 = frmChart.Top
   mVar22 = DistBetweenTwoPoints(lVa1, 0) + 30
   mVar32 = DistBetweenTwoPoints(lVa1, 0) + frmChart.ScaleWidth - 30
   mVar2A = DistBetweenTwoPoints(lVa1, 0) + frmChart.ScaleWidth - 40
   mVar2E = DistBetweenTwoPoints(lVa2, 1) + 20
   mVar26 = DistBetweenTwoPoints(lVa2, 1) + 30
   mVar36 = DistBetweenTwoPoints(lVa2, 1) + frmChart.ScaleHeight - 30
End Sub

