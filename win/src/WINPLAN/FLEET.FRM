VERSION 2.00
Begin Form frmFleet 
   BackColor       =   &H00C0C0C0&
   Caption         =   "Fleet"
   ClientHeight    =   6105
   ClientLeft      =   75
   ClientTop       =   375
   ClientWidth     =   9945
   Height          =   6510
   Icon            =   FLEET.FRX:0000
   KeyPreview      =   -1
   Left            =   15
   LinkTopic       =   "Form1"
   ScaleMode       =   3
   Top             =   30
   Width           =   10065
   Begin CommandButton cmdFill 
      Height          =   255
      Left            =   9480
      TabIndex        =   4
      Top             =   3960
      Visible         =   0
      Width           =   255
   End
   Begin SSPanel panFleet 
      Height          =   1815
      Left            =   120
      TabIndex        =   1
      Top             =   4200
      Width           =   9735
      Begin CommandButton cmdWarp 
         Caption         =   "&W"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "MS Sans Serif"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   495
         Left            =   6720
         TabIndex        =   20
         Top             =   360
         Width           =   495
      End
      Begin SSCheck chkLarge 
         Caption         =   "&Large Text"
         Font3D          =   1
         ForeColor       =   &H00000000&
         Height          =   255
         Left            =   7800
         TabIndex        =   17
         Top             =   480
         Width           =   1695
      End
      Begin CommandButton cmdEnemy 
         Caption         =   "&Enemy"
         Height          =   375
         Left            =   3840
         TabIndex        =   16
         Top             =   1320
         Width           =   1695
      End
      Begin CommandButton cmdMission 
         Caption         =   "&Mission"
         Height          =   375
         Left            =   3840
         TabIndex        =   15
         Top             =   960
         Width           =   1695
      End
      Begin SSCommand cmdShip 
         Height          =   615
         Left            =   6000
         Picture         =   FLEET.FRX:0302
         TabIndex        =   12
         Top             =   240
         Width           =   615
      End
      Begin TextBox txtFcode 
         BackColor       =   &H00000000&
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   13.5
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FF00&
         Height          =   480
         Left            =   3960
         MaxLength       =   3
         TabIndex        =   10
         Top             =   350
         Width           =   1575
      End
      Begin SSCommand cmdClose 
         Height          =   495
         Left            =   8880
         Picture         =   FLEET.FRX:050C
         TabIndex        =   8
         Top             =   1200
         Width           =   735
      End
      Begin SSFrame Frame3D1 
         Height          =   1215
         Left            =   120
         TabIndex        =   5
         Top             =   120
         Width           =   3495
         Begin CommandButton cmdAppAll 
            Caption         =   "&Apply to All"
            Height          =   350
            Left            =   1680
            TabIndex        =   21
            Top             =   810
            Width           =   1575
         End
         Begin SSCommand cmdGet 
            Caption         =   "Copy"
            Height          =   375
            Left            =   1680
            Picture         =   FLEET.FRX:0716
            TabIndex        =   19
            Top             =   120
            Width           =   735
         End
         Begin SSCommand cmdSet 
            Caption         =   "Paste"
            Height          =   375
            Left            =   2520
            Picture         =   FLEET.FRX:071A
            TabIndex        =   18
            Top             =   120
            Width           =   735
         End
         Begin CommandButton cmdXY 
            Caption         =   "Enter &X,Y"
            Height          =   615
            Left            =   120
            TabIndex        =   7
            Top             =   240
            Width           =   1335
         End
         Begin Label lblXY 
            Alignment       =   2
            BackStyle       =   0
            BorderStyle     =   1
            Height          =   255
            Left            =   1680
            TabIndex        =   6
            Top             =   520
            Width           =   1575
         End
      End
      Begin SSCheck chkHName 
         Caption         =   "&Hull Names"
         Font3D          =   1
         ForeColor       =   &H00000000&
         Height          =   255
         Left            =   1800
         TabIndex        =   3
         Top             =   1440
         Value           =   -1
         Width           =   1455
      End
      Begin SSCheck chkSName 
         Caption         =   "Ship &Names"
         Font3D          =   1
         ForeColor       =   &H00000000&
         Height          =   255
         Left            =   120
         TabIndex        =   2
         Top             =   1440
         Value           =   -1
         Width           =   1455
      End
      Begin Label lblEnemy 
         Alignment       =   2
         BackStyle       =   0
         BorderStyle     =   1
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   255
         Left            =   5640
         TabIndex        =   14
         Top             =   1380
         Width           =   3015
      End
      Begin Label lblMIssion 
         Alignment       =   2
         BackStyle       =   0
         BorderStyle     =   1
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   255
         Left            =   5640
         TabIndex        =   13
         Top             =   1005
         Width           =   3015
      End
      Begin Label Label2 
         Alignment       =   2
         BackStyle       =   0
         Caption         =   "&Friendly Code"
         Height          =   255
         Left            =   3960
         TabIndex        =   11
         Top             =   110
         Width           =   1575
      End
      Begin Label Label1 
         BackStyle       =   0
         Caption         =   "Top ship on list fights first"
         ForeColor       =   &H00FF0000&
         Height          =   255
         Left            =   7200
         TabIndex        =   9
         Top             =   120
         Width           =   2415
      End
   End
   Begin ListBox lstShip 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Courier New"
      FontSize        =   8.25
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   3810
      Left            =   120
      TabIndex        =   0
      Top             =   120
      Width           =   9735
   End
End
' --------------------------------------------------------------------------
' FLEET.FRM - Fleet group waypoint and friendly code manager
' --------------------------------------------------------------------------
DefInt A-Z
Dim mVarI000001A As Integer
Dim mVarI000001C As Integer
Dim mVarI000001E(500) As Integer
Dim mVarI0000034(500) As Integer
Dim mVarI0000004A As Integer
Dim mVarI000004C As Integer
Dim mVarQ0000050 As String * 3
Dim mu54 As Integer
Dim mu56 As Integer
Dim mu58 As Integer
Dim mu5A As Integer
Dim mVarI000005C As Integer
Dim mu5E As Integer
Dim mu60 As Integer
Dim mu62 As Integer
Dim mVarI0000064 As Integer
Dim mVarI0000066 As Integer
Sub chkHName_Click (Value As Integer)
   giG1AFA = Value
   FillList
End Sub

Sub chkLarge_Click (Value As Integer)
   If Value = True Then
      lstShip.FontSize = 10
   Else
      lstShip.FontSize = 8.25
   End If
End Sub

Sub chkSName_Click (Value As Integer)
   giG1AF8 = Value
   FillList
End Sub

Sub cmdAppAll_Click ()
   If mVarI0000004A > 0 Then
      iValue0001 = giGa1118
      ErrGhost giGa10EC(giGa1118)
      UpdSbaseDat2 giGa1118
      For iValue0002 = 1 To lstShip.ListCount
         giGa1118 = mVarI0000034(iValue0002)
         If giGa10EC(giGa1118) > 0 Then
            ReadSurf giGa10EC(giGa1118)
            guDA4.XDis = mVarI0000004A - guDA4.XPosn
            guDA4.YDis = mVarI000004C - guDA4.YPosn
            giG134E(giGa1118) = guDA4.XDis
            giG1364(giGa1118) = guDA4.YDis
            ErrGhost giGa10EC(giGa1118)
         End If
      Next iValue0002
      giGa1118 = iValue0001
      ReadSurf giGa10EC(giGa1118)
      PrefReadData giGa1118
      FillList
   End If
   If Stat(5) Then
      WDrawSh
      ShowOrbitLs
   End If
   If Stat(7) = 1 Then
      If frmChartPan.chkWayPoint.Value = True Then
         gi1D92 = 1
      End If
   End If
End Sub

Sub cmdClose_Click ()
   If Stat(7) = 1 Then gi1D92 = 1
   Unload frmFleet
End Sub

Sub cmdEnemy_Click ()
   If mVarI0000064 > 0 Then
      iValue0001 = giGa1118
      ErrGhost giGa10EC(giGa1118)
      UpdSbaseDat2 giGa1118
      giGa1118 = mVarI0000064
      ReadSurf giGa10EC(giGa1118)
      PrefReadData giGa1118
      frmPEnemy.Show 1
      Unload frmPEnemy
      lblEnemy = Tribe(guDA4.Enemy, 3)
      ErrGhost giGa10EC(giGa1118)
      UpdSbaseDat2 giGa1118
      giGa1118 = iValue0001
      ReadSurf giGa10EC(giGa1118)
      PrefReadData giGa1118
      If Stat(5) = 1 Then
         If mVarI0000064 = giGa1118 Then frmShip.lblEnemy = Tribe(guDA4.Enemy, 3)
      End If
   End If
End Sub

Sub cmdFill_Click ()
   If Ans > 0 And Ans <= 500 Then
      If giGa10BE(Ans) = gi10EA Then
         mVarI000001A = giGa1092(Ans)
         mVarI000001C = giGa10A8(Ans)
      End If
   End If
   FillList
End Sub

Sub cmdGet_Click ()
   If mVarI0000064 > 0 Then
      ReadUnitRec giGa10EC(mVarI0000064)
      mVarI0000004A = guGaE12.XPosn + guGaE12.XDis
      mVarI000004C = guGaE12.YPosn + guGaE12.YDis
      lblXY.Caption = "(" + Str$(mVarI0000004A) + " ," + Str$(mVarI000004C) + " )"
   End If
End Sub

Sub cmdMission_Click ()
    Dim lValue0001 As Long
    Dim lValue0002 As Long
    Dim uDA As Long



















   iValue0001 = giGa1118
   If giGa1118 > 0 And mVarI0000064 > 0 Then
      If giGa10EC(giGa1118) > 0 Then
         ErrGhost giGa10EC(giGa1118)
         UpdSbaseDat2 giGa1118
         giGa1118 = mVarI0000064
         ReadSurf giGa10EC(giGa1118)
         PrefReadData giGa1118
         frmMIssion.Show 1
         iValue0002 = Ans
         iValue0003 = NumV
         iValue0004 = W2
         If iValue0002 > 0 Then guDA4.Mission = iValue0002
         If iValue0002 <> 8 Then guDA4.Intercp = 0
         If iValue0002 <> 7 Then guDA4.Tow = 0
         If iValue0002 = 7 Then
            MsgTxt = "Enter Ship ID to Tow"
            frmGetInt.Show 1
            iValue0005 = NumV
            guDA4.Tow = 0
            If iValue0005 > 0 And iValue0005 < 501 Then
               If iValue0005 <> giGa1118 And giGa10BE(iValue0005) > 0 Then
                  If giGa1092(iValue0005) = giGa1092(giGa1118) Then
                     If giGa10A8(iValue0005) = giGa10A8(giGa1118) Then
                        guDA4.Tow = iValue0005
                     Else
                        MsgTxt = "Ship ID#" + Str(iValue0005) + " is not in the area"
                        frmWarning.Show 1
                     End If
                  Else
                     MsgTxt = "Ship ID#" + Str(iValue0005) + " is not in the area"
                     frmWarning.Show 1
                  End If
               End If
            End If
            If guDA4.Tow = 0 Then guDA4.Mission = 0
         End If
         If iValue0002 = 8 Then
            MsgTxt = "Enter Ship ID to Intercept"
            frmGetInt.Show 1
            iValue0005 = NumV
            guDA4.Intercp = 0
            If iValue0005 > 0 And iValue0005 < 501 Then
               If iValue0005 <> giGa1118 And giGa10BE(iValue0005) > 0 Then
                  lValue0001 = giGa1092(iValue0005)
                  lValue0001 = lValue0001 - giGa1092(giGa1118)
                  lValue0002 = giGa10A8(iValue0005)
                  lValue0002 = lValue0002 - giGa10A8(giGa1118)
                     guDA4.Intercp = iValue0005
                  guDA4.XDis = lValue0001
                  guDA4.YDis = lValue0002
                  giG134E(giGa1118) = guDA4.XDis
                  giG1364(giGa1118) = guDA4.YDis
                  If Stat(7) = 1 Then
                     If frmChartPan.chkWayPoint.Value = True Then
                        gi1D92 = 1
                     End If
                  End If
                  WDrawSh
                  ShowOrbitLs
               End If
            End If
            If guDA4.Intercp = 0 Then guDA4.Mission = 0
         End If
         If iValue0002 > 19 Then
            guDA4.Mission = iValue0002
            guDA4.Intercp = iValue0003
            guDA4.Tow = iValue0004
         End If
         lblMIssion = ShpMs(guDA4.Mission)
         ErrGhost giGa10EC(giGa1118)
         UpdSbaseDat2 giGa1118
         giGa1118 = iValue0001
         ReadSurf giGa10EC(giGa1118)
         PrefReadData giGa1118
         If Stat(5) = 1 Then
            If mVarI0000064 = giGa1118 Then
               frmShip.lblMission.Caption = ShpMs(guDA4.Mission)
            End If
         End If
      End If
   End If
End Sub

Sub cmdSet_Click ()
   If mVarI0000064 > 0 And mVarI0000004A > 0 Then
      iValue0001 = giGa1118
      ErrGhost giGa10EC(giGa1118)
      UpdSbaseDat2 giGa1118
      giGa1118 = mVarI0000064
      ReadSurf giGa10EC(giGa1118)
      PrefReadData giGa1118
      guDA4.XDis = mVarI0000004A - guDA4.XPosn
      guDA4.YDis = mVarI000004C - guDA4.YPosn
      giG134E(mVarI0000064) = guDA4.XDis
      giG1364(mVarI0000064) = guDA4.YDis
      ErrGhost giGa10EC(giGa1118)
      UpdSbaseDat2 giGa1118
      giGa1118 = iValue0001
      ReadSurf giGa10EC(giGa1118)
      PrefReadData giGa1118
      FillList
   End If
   If Stat(5) Then
      WDrawSh
      ShowOrbitLs
   End If
   If Stat(7) = 1 Then
      If frmChartPan.chkWayPoint.Value = True Then
         gi1D92 = 1
      End If
   End If
End Sub

Sub cmdShip_Click ()
   If mVarI0000064 > 0 And mVarI0000064 <> giGa1118 Then
      ErrGhost giGa10EC(giGa1118)
      UpdSbaseDat2 giGa1118
      If giGa10EC(giGa1118) > 0 And mVarI0000064 > 0 Then
         giGa1118 = mVarI0000064
         frmShip.Show
         WShowShip
         WDrawSh
         ShowOrbitLs
         giGa11FE = guDA4.XPosn
         giGa1200 = guDA4.YPosn
         If Stat(10) = 1 Then
            frmWayPoint.cmdUpdateScroll.Value = True
            Obj = 0
            MapPickPt 1
         End If
      End If
   End If
   frmShip.Show
End Sub

Sub cmdWarp_Click ()
   If mVarI0000064 > 0 Then
      iValue0001 = giGa1118
      ErrGhost giGa10EC(giGa1118)
      UpdSbaseDat2 giGa1118
      giGa1118 = mVarI0000064
      ReadSurf giGa10EC(giGa1118)
      PrefReadData giGa1118
      frmWarp.Show 1
      guDA4.Warp = Ans
      ErrGhost giGa10EC(giGa1118)
      UpdSbaseDat2 giGa1118
      giGa1118 = iValue0001
      ReadSurf giGa10EC(giGa1118)
      PrefReadData giGa1118
      FillList
      If Stat(5) = 1 Then
         If mVarI0000064 = giGa1118 Then
            ShowOrbitLs
         End If
      End If
   End If
End Sub

Sub cmdXY_Click ()
   frmXY.Tag = "FleetX"
   frmXY.Show 1
   If Ans = -666 Then
      Ans = 0
      Exit Sub
   End If
   mVarI0000004A = Ans
   mVarI000004C = NumV
   lblXY.Caption = "(" + Str$(mVarI0000004A) + " ," + Str$(mVarI000004C) + " )"
End Sub

Sub Form_Activate ()
   If giG1AF8 <> 0 Then giG1AF8 = True
   If giG1AFA <> 0 Then giG1AFA = True
   chkSName.Value = giG1AF8
   chkHName.Value = giG1AFA
   FillList
   FormActive = 1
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
   If mVarI0000066 Then Exit Sub
   sText00001$ = LCase(Chr$(KeyAscii))
   Select Case sText00001$
      Case "f"
         txtFcode.SetFocus
         txtFcode.SelStart = 0
         txtFcode.SelLength = Len(txtFcode.Text)
      Case "w"
         cmdWarp = True
      Case "s"
         cmdShip = True
      Case "m"
         cmdMission = True
      Case "e"
         cmdEnemy = True
      Case "h"
         giG1AFA = Not (giG1AFA)
         If giG1AFA Then giG1AFA = True
         chkHName.Value = giG1AFA
      Case "n"
         giG1AF8 = Not (giG1AF8)
         If giG1AF8 Then giG1AF8 = True
         chkSName.Value = giG1AF8
      Case "["
         cmdSet = True
      Case "]"
         cmdGet = True
      Case "x"
         cmdXY = True
      Case "l"
         giG1AFC = Not (giG1AFC)
         If giG1AFC Then giG1AFC = True
         chkLarge.Value = giG1AFC
      Case "g"
         cmdClose = True
   End Select
End Sub

Sub Form_Load ()
   mVarI000001A = giGa1092(Ans)
   mVarI000001C = giGa10A8(Ans)
   chkSName.Value = giG1AF8
   chkHName.Value = giG1AFA
   chkLarge.Value = giG1AFC
   Stat(24) = 1
   frmFleet.Caption = "Fleet"
End Sub

Sub Form_Resize ()
   If ScaleWidth > 100 And ScaleHeight > 100 Then
      lstShip.Width = frmFleet.ScaleWidth - 20
      lstShip.Height = frmFleet.ScaleHeight - panFleet.Height - 40
      panFleet.Top = frmFleet.ScaleHeight - panFleet.Height - 8
   End If
End Sub

Sub Form_Unload (Cancel As Integer)
   giG1AFE = WindowState
   giG1AF8 = chkSName.Value
   giG1AFA = chkHName.Value
   giG1AFC = chkLarge.Value
   Stat(24) = 0
End Sub

Sub lstShip_Click ()
   iValue0001 = lstShip.ListIndex
   If iValue0001 > 0 Then
      mVarI0000064 = mVarI0000034(iValue0001)
      ReadUnitRec giGa10EC(mVarI0000064)
      txtFcode.Text = guGaE12.FCode
      lblMIssion = ShpStr(guGaE12.Mission)
      lblEnemy = Tribe(guGaE12.Enemy, 3)
   End If
   If iValue0001 = 0 Then lstShip.ListIndex = 1
End Sub

Sub lstShip_GotFocus ()


   If mVarI000005C Then
      UpdFleetSt
      FillList
   End If
   iValue0001 = &H400 + 21
   iValue0002 = 0&
   ScaleMode = 3
   lstShip.SetFocus
   iValue0003% = lstShip.hWnd
   iValue0004% = 1200
   lValue0001& = SendMessage(iValue0003%, iValue0001, iValue0004%, iValue0002)
End Sub

Sub txtFcode_GotFocus ()
   mVarI0000066 = True
End Sub

Sub txtFcode_KeyPress (KeyAscii As Integer)
   If KeyAscii = 13 Then
      KeyAscii = 0
      mVarQ0000050 = txtFcode.Text
      mVarI000005C = 1
      UpdFleetSt
      FillList
      Exit Sub
   End If
   If KeyAscii > 240 Then KeyAscii = 32
   If KeyAscii < 32 Then
      If KeyAscii <> 8 Then KeyAscii = 32
   End If
End Sub

Sub txtFcode_LostFocus ()
   mVarQ0000050 = txtFcode.Text
   mVarI000005C = 1
   mVarI0000066 = False
End Sub

' Sub FillList - Fill List
Sub FillList ()

   For iValue0001 = 1 To 500
      mVarI000001E(iValue0001) = 0
      mVarI0000034(iValue0001) = 0
      If giGa1092(iValue0001) = mVarI000001A Then
         If giGa10A8(iValue0001) = mVarI000001C Then
            If giGa10BE(iValue0001) = gi10EA Then
               ReadUnitRec giGa10EC(iValue0001)
               sText00001$ = guGaE12.FCode
               If Len(sText00001$) < 3 Then
                  mVarI000001E(iValue0001) = 1000
               Else
                  iValue0002 = 0
                  For iValue0003 = 1 To 3
                     If InStr("0123456789", Mid$(sText00001$, iValue0003, 1)) Then iValue0002 = iValue0002 + 1
                  Next iValue0003
                  If iValue0002 = 3 Then
                     mVarI000001E(iValue0001) = Val(sText00001$)
                  Else
                     mVarI000001E(iValue0001) = 1000
                  End If
               End If
            End If
         End If
      End If
   Next iValue0001
   iValue0004 = 1
   iValue0005 = 1
   While iValue0005 > 0
      iValue0006 = 1000
      iValue0005 = 0
      For iValue0001 = 500 To 1 Step -1
         If mVarI000001E(iValue0001) > 0 Then
            If mVarI000001E(iValue0001) <= iValue0006 Then
               iValue0005 = iValue0001
               iValue0006 = mVarI000001E(iValue0001)
            End If
         End If
      Next iValue0001
      If iValue0005 > 0 Then
         mVarI0000034(iValue0004) = iValue0005
         mVarI000001E(iValue0005) = 0
         iValue0004 = iValue0004 + 1
      End If
   Wend
   lstShip.Clear
   sText00001$ = "[ID]--"
   If giG1AF8 = True Then sText00001$ = sText00001$ + "-" + Left$("[Ship Name]" + String$(20, "-"), 20)
   sText00001$ = sText00001$ + " FC "
   If giG1AFA = True Then sText00001$ = sText00001$ + "-" + Left$("-[Hull Type]" + String$(30, "-"), 30)
   sText00001$ = sText00001$ + "-WF--[Waypoint]----"
   sText00001$ = sText00001$ + "--[Beam Wepons]-------"
   sText00001$ = sText00001$ + "----[Aux Weapon]--------" + "[Damage]"
   lstShip.AddItem sText00001$
   For iValue0001 = 1 To 500
      If mVarI0000034(iValue0001) > 0 Then
         ReadUnitRec giGa10EC(mVarI0000034(iValue0001))
         sText00001$ = Left$("ID" + Str$(mVarI0000034(iValue0001)) + "    ", 6)
         If giG1AF8 = True Then sText00001$ = sText00001$ + " " + Left$(guGaE12.Nm + String$(20, 32), 20)
         sText00001$ = sText00001$ + " " + Left$(guGaE12.FCode + "   ", 3)
         If giG1AFA = True Then sText00001$ = sText00001$ + " " + Left$(gu11A6(guGaE12.Hull).Nm + String$(30, 32), 30)
         sText00001$ = sText00001$ + " " + Trim$(Str$(guGaE12.Warp)) + " "
         If guGaE12.XDis = 0 And guGaE12.YDis = 0 Then
            sText00001$ = sText00001$ + " (----,----)"
         Else
            sText00001$ = sText00001$ + " (" + Left$(Trim$(Str$(guGaE12.XPosn + guGaE12.XDis)) + "," + Trim$(Str$(guGaE12.YPosn + guGaE12.YDis)) + ")       ", 10)
         End If
         sText00001$ = sText00001$ + " " + Trim$(Str$(guGaE12.BeamNo)) + " "
         If guGaE12.BeamNo < 10 Then sText00001$ = sText00001$ + " "
         If guGaE12.BeamTy > 0 And guGaE12.BeamTy < 11 Then
            sText00001$ = sText00001$ + gu11BE(guGaE12.BeamTy).Nm
         Else
            sText00001$ = sText00001$ + String$(20, 32)
         End If
         sText00001$ = sText00001$ + " " + Left$(Trim$(Str$(guGaE12.Tube)) + "    ", 4)
         sText00001$ = sText00001$ + "/" + Left$(Str$(guGaE12.Bays + guGaE12.TorpNo) + "   ", 3)
         If guGaE12.Torp > 0 And guGaE12.Torp < 11 Then
            sText00001$ = sText00001$ + gu118E(guGaE12.Torp).Nm
         Else
            If guGaE12.Bays > 0 Then
               sText00001$ = sText00001$ + "   Fighters         "
            Else
               sText00001$ = sText00001$ + "                    "
            End If
         End If
         sText00001$ = sText00001$ + " " + Left$(Trim$(Str$(guGaE12.Damage)) + "%    ", 4)
         lstShip.AddItem sText00001$
         If mVarI0000034(iValue0001) = mVarI0000064 Then lstShip.Selected(iValue0001) = True
      End If
   Next iValue0001
   If lstShip.ListIndex = -1 Then lstShip.Selected(1) = True
End Sub

' Sub UpdFleetSt - Upd Fleet St
Sub UpdFleetSt ()
   If mVarI0000064 > 0 Then
      If giGa10EC(mVarI0000064) > 0 Then
         ErrGhost giGa10EC(giGa1118)
         UpdSbaseDat2 giGa1118
         iValue0001 = giGa1118
         giGa1118 = mVarI0000064
         ReadSurf giGa10EC(giGa1118)
         PrefReadData giGa1118
         If mVarI000005C Then
            guDA4.FCode = mVarQ0000050
         End If
         ErrGhost giGa10EC(giGa1118)
         UpdSbaseDat2 giGa1118
         giGa1118 = iValue0001
         If giGa1118 > 0 Then
            If giGa10EC(giGa1118) > 0 Then
               ReadSurf giGa10EC(giGa1118)
               PrefReadData giGa1118
            End If
         End If
         mVarI000005C = 0
      End If
   End If
   If Stat(5) = 1 Then
      WShowShip
   End If
End Sub

