VERSION 2.00
Begin Form frmFind 
   BackColor       =   &H00C0C0C0&
   BorderStyle     =   3
   Caption         =   "Find Object"
   ClientHeight    =   3435
   ClientLeft      =   75
   ClientTop       =   405
   ClientWidth     =   7515
   Height          =   3840
   Icon            =   FIND.FRX:0000
   KeyPreview      =   -1
   Left            =   15
   LinkTopic       =   "Form1"
   MaxButton       =   0
   MinButton       =   0
   ScaleMode       =   3
   Top             =   60
   Width           =   7635
   Begin CommandButton cmdShipLoad 
      Height          =   495
      Left            =   6840
      TabIndex        =   25
      Top             =   0
      Visible         =   0
      Width           =   255
   End
   Begin SSCommand cmdClose 
      Height          =   495
      Left            =   5280
      Picture         =   FIND.FRX:0302
      TabIndex        =   24
      Top             =   2880
      Width           =   1215
   End
   Begin ListBox lstObjSort 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   3180
      Left            =   120
      Sorted          =   -1
      TabIndex        =   23
      Top             =   120
      Width           =   2415
   End
   Begin ComboBox cmbFind 
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   345
      Left            =   3480
      TabIndex        =   13
      Top             =   2280
      Width           =   3735
   End
   Begin SSCommand cmdMap 
      Height          =   495
      Left            =   4560
      Picture         =   FIND.FRX:050C
      TabIndex        =   17
      Top             =   2880
      Width           =   495
   End
   Begin SSCommand cmdSBase 
      Height          =   495
      Left            =   3960
      Picture         =   FIND.FRX:0A72
      TabIndex        =   16
      Top             =   2880
      Visible         =   0
      Width           =   495
   End
   Begin SSCommand cmdPlanet 
      Height          =   495
      Left            =   3360
      Picture         =   FIND.FRX:0C7C
      TabIndex        =   15
      Top             =   2880
      Visible         =   0
      Width           =   495
   End
   Begin SSCommand cmdShip 
      Height          =   495
      Left            =   2760
      Picture         =   FIND.FRX:0E86
      TabIndex        =   14
      Top             =   2880
      Visible         =   0
      Width           =   495
   End
   Begin SSFrame Frame3D4 
      Height          =   1695
      Left            =   2760
      TabIndex        =   21
      Top             =   0
      Width           =   1935
      Begin SSOption optOBJ 
         Caption         =   "Explosions"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00000000&
         Height          =   255
         Index           =   6
         Left            =   120
         TabIndex        =   6
         TabStop         =   0
         Top             =   1320
         Width           =   1700
      End
      Begin SSOption optOBJ 
         Caption         =   "Ion Storms"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00000000&
         Height          =   255
         Index           =   5
         Left            =   120
         TabIndex        =   5
         TabStop         =   0
         Top             =   1080
         Width           =   1700
      End
      Begin SSOption optOBJ 
         Caption         =   "Mine Fields"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00000000&
         Height          =   255
         Index           =   4
         Left            =   120
         TabIndex        =   4
         TabStop         =   0
         Top             =   840
         Width           =   1700
      End
      Begin SSOption optOBJ 
         Caption         =   "Starbases"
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
         TabIndex        =   3
         TabStop         =   0
         Top             =   600
         Width           =   1700
      End
      Begin SSOption optOBJ 
         Caption         =   "Planets"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00000000&
         Height          =   255
         Index           =   2
         Left            =   120
         TabIndex        =   2
         TabStop         =   0
         Top             =   360
         Width           =   1700
      End
      Begin SSOption optOBJ 
         Caption         =   "Ships"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00000000&
         Height          =   255
         Index           =   1
         Left            =   120
         TabIndex        =   1
         Top             =   120
         Value           =   -1
         Width           =   1700
      End
   End
   Begin SSFrame Frame3D3 
      Caption         =   "Find Special"
      Height          =   735
      Left            =   2640
      TabIndex        =   20
      Top             =   2040
      Width           =   4695
      Begin CommandButton cmdOK 
         Caption         =   "&OK"
         Height          =   375
         Left            =   120
         TabIndex        =   12
         Top             =   240
         Width           =   615
      End
   End
   Begin SSFrame fraRace 
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   975
      Left            =   4920
      TabIndex        =   19
      Top             =   0
      Width           =   1935
      Begin SSOption optEnemy 
         Caption         =   "Enemy Only"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00000000&
         Height          =   255
         Left            =   120
         TabIndex        =   8
         TabStop         =   0
         Top             =   360
         Width           =   1695
      End
      Begin SSOption optMyRace 
         Caption         =   "My race only"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00000000&
         Height          =   255
         Left            =   120
         TabIndex        =   7
         TabStop         =   0
         Top             =   120
         Width           =   1695
      End
      Begin SSOption optAllRace 
         Caption         =   "All races"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00000000&
         Height          =   255
         Left            =   120
         TabIndex        =   9
         Top             =   600
         Value           =   -1
         Width           =   1695
      End
   End
   Begin SSFrame fraNumber 
      Height          =   735
      Left            =   4920
      TabIndex        =   18
      Top             =   960
      Width           =   2535
      Begin SSOption optName 
         Caption         =   "List by Name Order"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00000000&
         Height          =   255
         Left            =   120
         TabIndex        =   11
         TabStop         =   0
         Top             =   360
         Width           =   2295
      End
      Begin SSOption optNumber 
         Caption         =   "List by ID Number"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00000000&
         Height          =   255
         Left            =   120
         TabIndex        =   10
         Top             =   120
         Value           =   -1
         Width           =   2295
      End
   End
   Begin ListBox lstObject 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   3180
      Left            =   120
      TabIndex        =   0
      Top             =   120
      Width           =   2415
   End
   Begin Shape ledNOTE 
      BorderColor     =   &H0000FF00&
      BorderWidth     =   3
      Height          =   495
      Left            =   6960
      Top             =   240
      Visible         =   0
      Width           =   495
   End
   Begin Image cmdNotes 
      Height          =   480
      Left            =   6960
      Picture         =   FIND.FRX:1090
      Top             =   240
      Visible         =   0
      Width           =   480
   End
   Begin Label lblObj 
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
      Left            =   2760
      TabIndex        =   22
      Top             =   1800
      Width           =   3735
   End
End
' --------------------------------------------------------------------------
' FIND.FRM - Search and filter dialog for ships, planets, bases, and storms
' --------------------------------------------------------------------------
DefInt A-Z
Dim mVarI001E As Integer
Dim mVarI0020 As Integer
Dim mVarI022 As Integer
Dim mVarI024 As Integer
Sub cmbFind_KeyPress (KeyAscii As Integer)
    KeyAscii = 0
End Sub

Sub cmdClose_Click ()

   Stat(15) = -1
   If Stat(7) = 1 Then gi1D92 = 1
   frmFind.Hide
End Sub

Sub cmdMap_Click ()
   If mVarI0020 > 0 Then
      If Stat(7) <> 1 Then
         Sig 4
         Stat(7) = 1
         frmChart.Show
         frmChartPan.Show
      End If
      Ans = mVarI0020
      NumV = mVarI001E
      frmChartPan.cmdFindRefresh.Value = True
   End If
End Sub

Sub cmdNotes_Click ()
   SyncItems
End Sub

Sub cmdOK_Click ()






   iValue1 = cmbFind.ListIndex
   iValue1 = iValue1 + 1
   mVarI024 = iValue1
   If iValue1 = 0 Then iValue1 = 1
   Select Case mVarI001E
      Case 1
         If iValue1 = 1 Then
            GetStormRow
         Else
            ListAllItems
         End If
      Case 2
         If iValue1 = 1 Then
            GetPlanetInfo
         Else
            GetPlanetStats
         End If
      Case 3
         If iValue1 = 1 Then
            GetShipLists
         Else
            GetShipStatus
         End If
      Case 4
         If iValue1 = 1 Then
            GetOwnShips
         Else
            GetPlanDataL
         End If
      Case 5
         If iValue1 = 1 Then
            GetMineLst
         Else
            GetObjMatch
         End If
      Case 6
         If iValue1 = 1 Then
            GetBaseList
         Else
            GetEnemyList
         End If
   End Select
   Exit Sub
End Sub

Sub cmdPlanet_Click ()
   If mVarI001E = 2 Or mVarI001E = 3 Then
      If giGa1078(mVarI0020) = gi10EA Then
         If giGa111A > 0 Then
            XLoadBaseD giGa1102(giGa111A)
            UpdPlanData2 giGa111A
            If giGa1146(giGa111A) > 0 Then
               gsG1B02 = " Blue 35"
               WarnBase giGa1146(giGa111A)
            End If
         End If
         giGa111A = mVarI0020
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
         If giGa1146(giGa111A) > 0 Then
            PrepRace giGa1146(giGa111A)
            If Stat(14) <> 0 Then
               Unload frmMakeShip
               Stat(14) = 0
            End If
            If Stat(6) = 1 Then
               XBaseShowF
               XShowBas
               XStarOrbt
            End If
         End If
         frmPlanet.vsbPlanet.Tag = "noloopX"
         frmPlanet.vsbPlanet.Value = giGa111A
         frmPlanet.vsbPlanet.Tag = ""
         frmPlanet.SetFocus
      End If
   End If
End Sub

Sub cmdSBase_Click ()
   If (mVarI001E = 3 Or mVarI001E = 2) And mVarI0020 > 0 Then
      If giGa1078(mVarI0020) = gi10EA And giGa1146(mVarI0020) > 0 Then
         If giGa111A > 0 Then
            XLoadBaseD giGa1102(giGa111A)
            UpdPlanData2 giGa111A
            If giGa1146(giGa111A) > 0 Then
               gsG1B02 = " Blue 36"
               WarnBase giGa1146(giGa111A)
            End If
         End If
         giGa111A = mVarI0020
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

Sub cmdShip_Click ()





   If mVarI0020 > 0 Then
      If giGa10BE(mVarI0020) = gi10EA Then
         If Stat(5) <> 1 Then
            Stat(5) = 1
            frmShip.Show
         End If
         If giGa10EC(giGa1118) > 0 Then
            ErrGhost giGa10EC(giGa1118)
            UpdSbaseDat2 giGa1118
         End If
         giGa1118 = mVarI0020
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

Sub cmdShipLoad_Click ()
   If optOBJ(1) = True Then
      If mVarI001E = 1 Then
         If mVarI024 = 1 Then
            GetStormRow
         Else
            ListAllItems
         End If
      End If
   End If
End Sub

Sub Form_Activate ()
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
   sText1$ = LCase(Chr$(KeyAscii))
   Select Case sText1$
      Case "s"
         If cmdShip.Visible = True Then cmdShip = True
      Case "p"
         If cmdPlanet.Visible = True Then cmdPlanet = True
      Case "b"
         If cmdSBase.Visible = True Then cmdSBase = True
      Case "z"
         If cmdMap.Visible = True Then cmdMap = True
      Case "g"
         cmdClose = True
      Case "o"
         cmdOK = True
      Case "'"
         SyncItems
   End Select
End Sub

Sub Form_Load ()
   frmFind.Move Px(15), Py(15)
   GetIonStorms
   frmFind.Caption = "Find Object"
End Sub

Sub Form_Unload (Cancel As Integer)
   Px(15) = Left
   Py(15) = Top
   Stat(15) = 0
End Sub

Sub lstObject_Click ()
   iValue1 = NextObjMatch()
   sText1$ = " (" + Str(iValue1) + " )"
   iValu2 = 0
   If mVarI001E = 1 Then
      lblObj = ObjNm(iValue1) + sText1$
      lValu1& = iValue1
      TraceObj 2, lValu1&, iValu2
   End If
   If mVarI001E = 3 Or mVarI001E = 2 Then
      lblObj = SClip(iValue1) + sText1$
      lValu1& = iValue1
      TraceObj 1, lValu1&, iValu2
   End If
   If mVarI001E = 4 Then lblObj = "Mine Field" + sText1$
   If mVarI001E = 5 Then lblObj = "Ion Storm" + sText1$
   If mVarI001E = 6 Then lblObj = "Explosion" + sText1$
   mVarI0020 = iValue1
   ScanOutput
   If iValu2 = 1 Then
      ledNOTE.Visible = True
   Else
      ledNOTE.Visible = False
   End If
End Sub

Sub lstObjSort_Click ()
   iValue1 = TestFilter()
   iValu2 = 0
   sText1$ = " (" + Str(iValue1) + " )"
   If mVarI001E = 1 Then
      lblObj = ObjNm(iValue1) + sText1$
      lValu1& = iValue1
      TraceObj 1, lValu1&, iValu2
   End If
   If mVarI001E = 3 Or mVarI001E = 2 Then
      lblObj = SClip(iValue1) + sText1$
      lValu1& = iValue1
      TraceObj 1, lValu1&, iValu2
   End If
   mVarI0020 = iValue1
   ScanOutput
   If iValu2 = 1 Then
      ledNOTE.Visible = True
   Else
      ledNOTE.Visible = False
   End If
End Sub

' Sub MatchEntry - Match Entry
Sub MatchEntry ()
   If mVarI001E = 1 Then
      If mVarI024 = 1 Then
         GetStormRow
      Else
         ListAllItems
      End If
   End If
   If mVarI001E = 2 Then
      If mVarI024 = 1 Then
         GetPlanetInfo
      Else
         GetPlanetStats
      End If
   End If
   If mVarI001E = 3 Then
      If mVarI024 = 1 Then
         GetShipLists
      Else
         GetShipStatus
      End If
   End If
   If mVarI001E = 4 Then
      If mVarI024 = 1 Then
         GetOwnShips
      Else
         GetPlanDataL
      End If
   End If
   If mVarI001E = 5 Then
      If mVarI024 = 1 Then
         GetMineLst
      Else
         GetObjMatch
      End If
   End If
   If mVarI001E = 6 Then
      If mVarI024 = 1 Then
         GetBaseList
      Else
         GetEnemyList
      End If
   End If
End Sub

' Function NextObjMatch - Next Obj Match
Function NextObjMatch% ()
   sText1$ = lstObject.List(lstObject.ListIndex)
   For iValue1 = 1 To Len(sText1$)
      sText2$ = Mid(sText1$, iValue1, 1)
      If sText2$ = ")" Then iValu2 = 1
      If iValu2 = 0 Then
         If sText2$ <> "(" Then sText3$ = sText3$ + sText2$
      End If
      If iValu2 = 1 Then Exit For
   Next iValue1
   sText3$ = Trim(sText3$)
   NextObjMatch = Val(sText3$)
End Function

Sub optAllRace_Click (Value As Integer)
   If Ans = -1 Then Exit Sub
   mVarI022 = 3
   MatchEntry
End Sub

Sub optEnemy_Click (Value As Integer)
   If Ans = -1 Then Exit Sub
   mVarI022 = 2
   MatchEntry
End Sub

Sub optMyRace_Click (Value As Integer)
   If Ans = -1 Then Exit Sub
   mVarI022 = 1
   MatchEntry
End Sub

Sub optName_Click (Value As Integer)
   MatchEntry
End Sub

Sub optNumber_Click (Value As Integer)
   MatchEntry
End Sub

Sub optOBJ_Click (Index As Integer, Value As Integer)
   mVarI001E = Index
   mVarI0020 = 0
   If mVarI001E = 1 Then GetStormRow
   If mVarI001E = 2 Then GetPlanetInfo
   If mVarI001E = 3 Then GetShipLists
   If mVarI001E = 4 Then GetOwnShips
   If mVarI001E = 5 Then GetMineLst
   If mVarI001E = 6 Then GetBaseList
   lblObj = ""
   ScanOutput
End Sub

' Function TestFilter - Test Filter
Function TestFilter% ()
   sText1$ = lstObjSort.List(lstObjSort.ListIndex)
   For iValue1 = Len(sText1$) To 1 Step -1
      sText2$ = Mid(sText1$, iValue1, 1)
      If sText2$ = "(" Then iValu2 = 1
      If iValu2 = 0 Then
         If sText2$ <> ")" Then sText3$ = sText2$ + sText3$
      End If
      If iValu2 = 1 Then Exit For
   Next iValue1
   sText3$ = Trim(sText3$)
   TestFilter = Val(sText3$)
End Function

' Sub GetBaseList - Get Base List
Sub GetBaseList ()

   lstObject.Clear
   lstObjSort.Clear
   fraRace.Visible = False
   fraNumber.Visible = False
   lstObjSort.Visible = False
   lstObject.Visible = True
   mVarI024 = 1
   For iValue1 = 1 To 50
      If giG142A(iValue1) > 0 Then
         GoSub L_e26
      End If
   Next iValue1
   Ans = -1
   optAllRace.Value = True
   mVarI022 = 3
   Ans = 0
   cmbFind.Clear
   cmbFind.AddItem "All"
   cmbFind.AddItem "Less than 100 ly from ship"
   cmbFind.AddItem "Less then 300 ly from ship"
   cmbFind.AddItem "Less than 100 ly from planet"
   cmbFind.AddItem "Less than 300 ly from planet"
   Exit Sub

L_e26:
   sText1$ = "(" + Str(iValue1) + " ) Explosion"
   lstObject.AddItem sText1$
Return
End Sub

' Sub GetEnemyList - Get Enemy List
Sub GetEnemyList ()





   lstObject.Clear
   lstObjSort.Clear
   lstObjSort.Visible = False
   lstObject.Visible = True
    Dim lValu1 As Long
    Dim lValu2 As Long
   For iValue1 = 1 To 50
      If giG142A(iValue1) > 0 Then
         Select Case mVarI024
            Case 2
               iValu2 = 0
               For iValu3 = 1 To 500
                  If giGa10BE(iValu3) = gi10EA Then
                     lValu1 = Abs(giGa1092(iValu3) - giG142A(iValue1))
                     lValu2 = Abs(giGa10A8(iValu3) - giG1440(iValue1))
                     If 10000 > (lValu1 * lValu1 + lValu2 * lValu2) Then
                        iValu2 = 1
                        Exit For
                     End If
                  End If
               Next iValu3
               If iValu2 = 1 Then GoSub L_1316
            Case 3
               iValu2 = 0
               For iValu3 = 1 To 500
                  If giGa10BE(iValu3) = gi10EA Then
                     lValu1 = Abs(giGa1092(iValu3) - giG142A(iValue1))
                     lValu2 = Abs(giGa10A8(iValu3) - giG1440(iValue1))
                     If 90000 > (lValu1 * lValu1 + lValu2 * lValu2) Then
                        iValu2 = 1
                        Exit For
                     End If
                  End If
               Next iValu3
               If iValu2 = 1 Then GoSub L_1316
            Case 4
               iValu2 = 0
               For iValu4 = 1 To 500
                  If giGa1078(iValu4) = gi10EA Then
                     lValu1 = Abs(giGa104C(iValu4) - giG142A(iValue1))
                     lValu2 = Abs(giGa1062(iValu4) - giG1440(iValue1))
                     If 10000 > (lValu1 * lValu1 + lValu2 * lValu2) Then
                        iValu2 = 1
                        Exit For
                     End If
                  End If
               Next iValu4
               If iValu2 = 1 Then GoSub L_1316
            Case 5
               iValu2 = 0
               For iValu4 = 1 To 500
                  If giGa1078(iValu4) = gi10EA Then
                     lValu1 = Abs(giGa104C(iValu4) - giG142A(iValue1))
                     lValu2 = Abs(giGa1062(iValu4) - giG1440(iValue1))
                     If 90000 > (lValu1 * lValu1 + lValu2 * lValu2) Then
                        iValu2 = 1
                        Exit For
                     End If
                  End If
               Next iValu4
               If iValu2 = 1 Then GoSub L_1316
         End Select
      End If
   Next iValue1
   If iValu5 = 0 Then
      lblObj = "Search Results: No Matching Explosions"
      cmdMap.Visible = False
   Else
      lblObj = ""
   End If
   Exit Sub

L_1316:
   sText1$ = "(" + Str(iValue1) + " ) Explosion"
   lstObject.AddItem sText1$
   iValu5 = 1
Return
End Sub

' Sub GetIonStorms - Get Ion Storms
Sub GetIonStorms ()
   For iValue1 = 1 To 6
      If optOBJ(iValue1).Value = True Then mVarI001E = iValue1
   Next iValue1
   lstObject.Clear
   lstObjSort.Clear
   If optAllRace.Value = True Then mVarI022 = 3
   If optEnemy.Value = True Then mVarI022 = 2
   If optMyRace.Value = True Then mVarI022 = 1
   Select Case mVarI001E
      Case 1
         GetStormRow
      Case 2
         GetPlanetInfo
      Case 3
         GetShipLists
      Case 4
         GetOwnShips
      Case 5
         GetMineLst
      Case 6
         GetMineLst
   End Select
End Sub

' Sub GetMineLst - Get Mine Lst
Sub GetMineLst ()

   lstObject.Clear
   lstObjSort.Clear
   fraRace.Visible = False
   fraNumber.Visible = False
   lstObjSort.Visible = False
   lstObject.Visible = True
   mVarI024 = 1
   For iValue1 = 1 To 50
      If giG13BC(iValue1) > 0 Then
         GoSub L_1858
      End If
   Next iValue1
   Ans = -1
   optAllRace = True
   Ans = 0
   cmbFind.Clear
   cmbFind.AddItem "All"
   cmbFind.AddItem "Storms over planets"
   cmbFind.AddItem "Storms over ships"
   cmbFind.AddItem "Less then 100 ly from ship"
   cmbFind.AddItem "Less then 100 ly from planet"
   cmbFind.AddItem "V less than 50"
   cmbFind.AddItem "V less then 100"
   cmbFind.AddItem "V less then 150"
   cmbFind.AddItem "V 150 and greater"
   cmbFind.AddItem "V 250 and greater"
   Exit Sub

L_1858:
   sText1$ = "(" + Str(iValue1) + " ) Storm v =" + Str(giG13BC(iValue1))
   lstObject.AddItem sText1$
Return
End Sub

' Sub GetObjMatch - Get Obj Match
Sub GetObjMatch ()










   lstObject.Clear
   lstObjSort.Clear
   lstObjSort.Visible = False
   lstObject.Visible = True
    Dim lValu1 As Long
    Dim lValu2 As Long
    Dim lValu3 As Long
   For iValue1 = 1 To 50
      If giG13BC(iValue1) > 0 Then
         lValu1 = giG13A6(iValue1)
         lValu1 = lValu1 * lValu1
         iValu2 = 0
         Select Case mVarI024
            Case 2
               lValu1 = giG13A6(iValue1)
               lValu1 = lValu1 * lValu1
               iValu2 = 0
               For iValu3 = 1 To 500
                  If giGa1078(iValu3) = gi10EA Then
                     lValu2 = Abs(giGa104C(iValu3) - giG137A(iValue1))
                     lValu3 = Abs(giGa1062(iValu3) - giG1390(iValue1))
                     If lValu1 > (lValu2 * lValu2 + lValu3 * lValu3) Then
                        iValu2 = 1
                        Exit For
                     End If
                  End If
               Next iValu3
               If iValu2 = 1 Then GoSub L_1ee4
            Case 3
               lValu1 = giG13A6(iValue1)
               lValu1 = lValu1 * lValu1
               iValu2 = 0
               For iValu4 = 1 To 500
                  If giGa10BE(iValu4) = gi10EA Then
                     lValu2 = Abs(giGa1092(iValu4) - giG137A(iValue1))
                     lValu3 = Abs(giGa10A8(iValu4) - giG1390(iValue1))
                     If lValu1 > (lValu2 * lValu2 + lValu3 * lValu3) Then
                        iValu2 = 1
                        Exit For
                     End If
                  End If
               Next iValu4
               If iValu2 = 1 Then GoSub L_1ee4
            Case 4
               lValu1 = giG13A6(iValue1)
               lValu1 = lValu1 * lValu1
               iValu2 = 0
               For iValu4 = 1 To 500
                  If giGa10BE(iValu4) = gi10EA Then
                     lValu2 = Abs(giGa1092(iValu4) - giG137A(iValue1))
                     lValu3 = Abs(giGa10A8(iValu4) - giG1390(iValue1))
                     If (lValu1 + 10000) > (lValu2 * lValu2 + lValu3 * lValu3) Then
                        iValu2 = 1
                        Exit For
                     End If
                  End If
               Next iValu4
               If iValu2 = 1 Then GoSub L_1ee4
            Case 5
               lValu1 = giG13A6(iValue1)
               lValu1 = lValu1 * lValu1
               iValu2 = 0
               For iValu3 = 1 To 500
                  If giGa1078(iValu3) = gi10EA Then
                     lValu2 = Abs(giGa104C(iValu3) - giG137A(iValue1))
                     lValu3 = Abs(giGa1062(iValu3) - giG1390(iValue1))
                     If (lValu1 + 10000) > (lValu2 * lValu2 + lValu3 * lValu3) Then
                        iValu2 = 1
                        Exit For
                     End If
                  End If
               Next iValu3
               If iValu2 = 1 Then GoSub L_1ee4
            Case 6
               If giG13BC(iValue1) <= 50 Then GoSub L_1ee4
            Case 7
               If giG13BC(iValue1) <= 100 Then GoSub L_1ee4
            Case 8
               If giG13BC(iValue1) <= 150 Then GoSub L_1ee4
            Case 9
               If giG13BC(iValue1) >= 150 Then GoSub L_1ee4
            Case 10
               If giG13BC(iValue1) >= 250 Then GoSub L_1ee4
         End Select
      End If
   Next iValue1
   If iValu5 = 0 Then
      lblObj = "Search Results: No Matching Storms"
      cmdMap.Visible = False
   Else
      lblObj = ""
   End If
   Exit Sub

L_1ee4:
   sText1$ = "(" + Str(iValue1) + " ) Storm v =" + Str(giG13BC(iValue1))
   lstObject.AddItem sText1$
   iValu5 = 1
Return
End Sub

' Sub GetOwnShips - Get Own Ships
Sub GetOwnShips ()

   lstObject.Clear
   lstObjSort.Clear
   fraRace.Visible = True
   fraNumber.Visible = False
   optEnemy.Visible = True
   mVarI024 = 1
   lstObjSort.Visible = False
   lstObject.Visible = True
   For iValue1 = 1 To giG1D6E
      If giG1320(iValue1) > 0 Then
         If Cnt13A(iValue1) > 0 Then
            If mVarI022 = 3 Then
               GoSub L_226a
            End If
            If mVarI022 = 1 Then
               If giG1320(iValue1) = gi10EA Or (gi10EA = 7 And giG1320(iValue1) = 12) Then
                  GoSub L_226a
               End If
            End If
            If mVarI022 = 2 Then
               If giG1320(iValue1) <> gi10EA And Not (gi10EA = 7 And giG1320(iValue1) = 12) Then
                  GoSub L_226a
               End If
            End If
         End If
      End If
   Next iValue1
   cmbFind.Clear
   cmbFind.AddItem "All"
   cmbFind.AddItem "Web Mines"
   cmbFind.AddItem "Threats"
   For iValue1 = 1 To 11
      If gi10EA <> iValue1 Then
         cmbFind.AddItem Tribe(iValue1, 3) + " mines"
      Else
         cmbFind.AddItem "My Mines"
      End If
   Next iValue1
   Exit Sub

L_226a:
   If giG1320(iValue1) = 12 Then
      sText1$ = "(" + Str(iValue1) + " ) Web Mine Fields"
      lstObject.AddItem sText1$
   Else
      sText1$ = "(" + Str(iValue1) + " ) " + Tribe(giG1320(iValue1), 1)
      lstObject.AddItem sText1$
   End If
Return
End Sub

' Sub GetPlanDataL - Get Plan Data L
Sub GetPlanDataL ()




   lstObject.Clear
   lstObjSort.Clear
   fraRace.Visible = False
    Dim lValu2 As Long
    Dim lValu3 As Long
    Dim lValu1 As Long
   For iValue1 = 1 To giG1D6E
      If giG1320(iValue1) > 0 Then
         If Cnt13A(iValue1) > 0 Then
            Select Case mVarI024
               Case 2
                  If giG1320(iValue1) = 12 Then GoSub L_2656
               Case 3
                  iValu2 = 0
                  If giG1320(iValue1) <> gi10EA And Not (gi10EA = 7 And giG1320(iValue1) = 12) Then
                     lValu1 = Cnt13A(iValue1)
                     lValu1 = lValu1 * lValu1
                     For iValu3 = 1 To giG1D70
                        If giGa10BE(iValu3) = gi10EA Then
                           lValu2 = Abs(giGa1092(iValu3) - giG12DE(iValue1))
                           lValu3 = Abs(giGa10A8(iValu3) - giG12F4(iValue1))
                           If lValu1 >= (lValu2 * lValu2 + lValu3 * lValu3) Then
                              iValu2 = 1
                              Exit For
                           End If
                        End If
                     Next iValu3
                  End If
                  If iValu2 = 1 Then GoSub L_2656
               Case 4 To 14
                  iValu4 = mVarI024 - 3
                  If giG1320(iValue1) = iValu4 Or (gi10EA = 7 And giG1320(iValue1) = 12) Then
                     GoSub L_2656
                  End If
            End Select
         End If
      End If
   Next iValue1
   If iValu5 = 0 Then
      lblObj = "Search Results: No matching Mines"
      cmdMap.Visible = False
   Else
      lblObj = ""
   End If
   Exit Sub

L_2656:
   If giG1320(iValue1) = 12 Then
      sText1$ = "(" + Str(iValue1) + " ) Web Mine Fields"
      lstObject.AddItem sText1$
   Else
      sText1$ = "(" + Str(iValue1) + " ) " + Tribe(giG1320(iValue1), 3) + " mine"
      lstObject.AddItem sText1$
   End If
   iValu5 = 1
Return
End Sub

' Sub GetPlanetInfo - Get Planet Info
Sub GetPlanetInfo ()

   lstObject.Clear
   lstObjSort.Clear
   If mVarI022 = 2 Then
      Ans = -1
      optAllRace.Value = True
      mVarI022 = 3
      Ans = 0
   End If
   mVarI024 = 1
   fraRace.Visible = True
   fraNumber.Visible = True
   optEnemy.Visible = False
   iValue1 = optNumber.Value
   For iValu2 = 1 To 500
      If mVarI022 = 3 Then
         GoSub L_2bbc
      End If
      If mVarI022 = 1 Then
         If giGa1078(iValu2) = gi10EA Then
            GoSub L_2bbc
         End If
      End If
   Next iValu2
   If iValue1 = False Then
      lstObjSort.Visible = True
      lstObject.Visible = False
   Else
      lstObjSort.Visible = False
      lstObject.Visible = True
   End If
   cmbFind.Clear
   cmbFind.AddItem "All"
   cmbFind.AddItem "Detectible"
   cmbFind.AddItem "Starbase can be built"
   cmbFind.AddItem "Unhappy natives"
   cmbFind.AddItem "Unhappy colonists"
   cmbFind.AddItem "Enemy ship In orbit"
   cmbFind.AddItem "No ship in orbit"
   cmbFind.AddItem "Needs mines"
   cmbFind.AddItem "Needs factories"
   cmbFind.AddItem "Needs defense"
   cmbFind.AddItem "Taxes under 5%"
   cmbFind.AddItem "Taxes over 10%"
   Exit Sub

L_2bbc:
   If iValue1 = False Then
      sText1$ = SClip(iValu2) + "(" + Str(iValu2) + " )"
      lstObjSort.AddItem sText1$
   Else
      sText1$ = "(" + Str(iValu2) + " ) " + SClip(iValu2)
      lstObject.AddItem sText1$
   End If
Return
End Sub

' Sub GetPlanetStats - Get Planet Stats
Sub GetPlanetStats ()












   lstObject.Clear
   lstObjSort.Clear
   mVarI022 = 1
   fraRace.Visible = False
   iValue1 = optNumber.Value
   For iValu2 = 1 To 500
      If giGa1078(iValu2) = gi10EA Then
         ReadShipMod giGa1102(iValu2)
         Select Case mVarI024
            Case 2
               If guGaC10.Def < 15 Then
                  If guGaC10.Factories > 15 Or guGaC10.Mines > 20 Then
                     GoSub L_3396
                  End If
               End If
            Case 3
               If (guGaC10.Money + guGaC10.Supp) >= 900 Then
                  If guGaC10.Dura >= 120 Then
                     If guGaC10.Trit >= 402 Then
                        If guGaC10.Moly >= 340 Then
                           If giGa1146(iValu2) = 0 Then
                              GoSub L_3396
                           End If
                        End If
                     End If
                  End If
               End If
            Case 4
               If guGaC10.HappinessN < 70 Then GoSub L_3396
            Case 5
               If guGaC10.HappinessC < 70 Then GoSub L_3396
            Case 6
               For iValu3 = 1 To giG1D70
                  If giGa10BE(iValu3) > 0 Then
                     If giGa1092(iValu3) = giGa104C(iValu3) Then
                        If giGa10A8(iValu3) = giGa1062(iValu3) Then
                           If giGa10BE(iValu3) <> gi10EA Then
                              GoSub L_3396
                              Exit For
                           End If
                        End If
                     End If
                  End If
               Next iValu3
            Case 7
               iValu4 = 0
               For iValu3 = 1 To giG1D70
                  If giGa10BE(iValu3) = gi10EA Then
                     If giGa1092(iValu3) = giGa104C(iValu3) Then
                        If giGa10A8(iValu3) = giGa1062(iValu3) Then
                           iValu4 = 1
                           Exit For
                        End If
                     End If
                  End If
               Next iValu3
               If iValu4 = 0 Then GoSub L_3396
            Case 8
               If guGaC10.Clan <= 200 Then
                  iValu5 = guGaC10.Clan
               Else
                  iValu5 = 200 + Sqr(guGaC10.Clan - 200)
               End If
               If guGaC10.Mines < iValu5 Then
                  If guGaC10.Money >= 4 Then
                     If guGaC10.Supp >= 1 Then
                        GoSub L_3396
                     End If
                  End If
               End If
            Case 9
               If guGaC10.Clan <= 100 Then
                  iValu5 = guGaC10.Clan
               Else
                  iValu5 = 100 + Sqr(guGaC10.Clan - 100)
               End If
               If guGaC10.Factories < iValu5 Then
                  If guGaC10.Money >= 3 Then
                     If guGaC10.Supp >= 1 Then
                        GoSub L_3396
                     End If
                  End If
               End If
            Case 10
               If guGaC10.Clan <= 50 Then
                  iValu5 = guGaC10.Clan
               Else
                  iValu5 = 50 + Sqr(guGaC10.Clan - 50)
               End If
               If guGaC10.Def < iValu5 Then
                  If guGaC10.Money >= 10 Then
                     If guGaC10.Supp >= 1 Then
                        GoSub L_3396
                     End If
                  End If
               End If
            Case 11
               If guGaC10.CTax < 5 Or (guGaC10.Native > 0 And guGaC10.NTax < 5) Then
                  GoSub L_3396
               End If
            Case 12
               If guGaC10.NTax > 10 Or (guGaC10.Native > 0 And guGaC10.NTax > 10) Then
                  GoSub L_3396
               End If
         End Select
      End If
   Next iValu2
   If iValue1 = False Then
      lstObjSort.Visible = True
      lstObject.Visible = False
   Else
      lstObjSort.Visible = False
      lstObject.Visible = True
   End If
   If iValu6 = 0 Then
      lblObj = "Search Results: No Matching Planets"
      cmdMap.Visible = False
   Else
      lblObj = ""
   End If
   Exit Sub

L_3396:
   If iValue1 = False Then
      sText1$ = SClip(iValu2) + "(" + Str(iValu2) + " )"
      lstObjSort.AddItem sText1$
   Else
      sText1$ = "(" + Str(iValu2) + " ) " + SClip(iValu2)
      lstObject.AddItem sText1$
   End If
   iValu6 = 1
Return
End Sub

' Sub GetShipLists - Get Ship Lists
Sub GetShipLists ()

   lstObject.Clear
   lstObjSort.Clear
   If mVarI022 = 2 Then
      Ans = -1
      optAllRace.Value = True
      mVarI022 = 3
      Ans = 0
   End If
   mVarI024 = 1
   fraRace.Visible = False
   fraNumber.Visible = True
   optEnemy.Visible = False
   iValue1 = optNumber.Value
   For iValu2 = 1 To 500
      If giGa1078(iValu2) = gi10EA Then
         If giGa1146(iValu2) > 0 Then
            GoSub L_376e
         End If
      End If
   Next iValu2
   If iValue1 = False Then
      lstObjSort.Visible = True
      lstObject.Visible = False
   Else
      lstObjSort.Visible = False
      lstObject.Visible = True
   End If
   cmbFind.Clear
   cmbFind.AddItem "All"
   cmbFind.AddItem "Building a ship"
   cmbFind.AddItem "Not building a ship"
   cmbFind.AddItem "Enemy ship In orbit"
   cmbFind.AddItem "No ship in orbit"
   cmbFind.AddItem "My ship in orbit"
   Exit Sub

L_376e:
   If iValue1 = False Then
      sText1$ = SClip(iValu2) + "(" + Str(iValu2) + " )"
      lstObjSort.AddItem sText1$
   Else
      sText1$ = "(" + Str(iValu2) + " ) " + SClip(iValu2)
      lstObject.AddItem sText1$
   End If
Return
End Sub

' Sub GetShipStatus - Get Ship Status
Sub GetShipStatus ()





   lstObject.Clear
   lstObjSort.Clear
   mVarI022 = 1
   fraRace.Visible = False
   iValue1 = optNumber.Value
   For iValu2 = 1 To 500
      If giGa1078(iValu2) = gi10EA Then
         If giGa1146(iValu2) > 0 Then
            QPlayWave giGa1146(iValu2)
            Select Case mVarI024
               Case 2
                  If guGaD06.BuildHull > 0 Then
                     GoSub L_3cb0
                  End If
               Case 3
                  If guGaD06.BuildHull = 0 Then
                     GoSub L_3cb0
                  End If
               Case 4
                  iValu3 = 0
                  For iValu4 = 1 To giG1D70
                     If giGa10BE(iValu4) > 0 Then
                        If giGa10BE(iValu4) <> gi10EA Then
                           If giGa1092(iValu4) = giGa104C(iValu2) Then
                              If giGa10A8(iValu4) = giGa1062(iValu2) Then
                                 iValu3 = 1
                                 Exit For
                              End If
                           End If
                        End If
                     End If
                  Next iValu4
                  If iValu3 = 1 Then GoSub L_3cb0
               Case 5
                  iValu3 = 0
                  For iValu4 = 1 To giG1D70
                     If giGa10BE(iValu4) > 0 Then
                        If giGa1092(iValu4) = giGa104C(iValu2) Then
                           If giGa10A8(iValu4) = giGa1062(iValu2) Then
                              iValu3 = 1
                              Exit For
                           End If
                        End If
                     End If
                  Next iValu4
                  If iValu3 = 0 Then GoSub L_3cb0
               Case 6
                  iValu3 = 0
                  For iValu4 = 1 To giG1D70
                     If giGa10BE(iValu4) > 0 Then
                        If giGa10BE(iValu4) = gi10EA Then
                           If giGa1092(iValu4) = giGa104C(iValu2) Then
                              If giGa10A8(iValu4) = giGa1062(iValu2) Then
                                 iValu3 = 1
                                 Exit For
                              End If
                           End If
                        End If
                     End If
                  Next iValu4
                  If iValu3 = 1 Then GoSub L_3cb0
            End Select
         End If
      End If
   Next iValu2
   If iValue1 = False Then
      lstObjSort.Visible = True
      lstObject.Visible = False
   Else
      lstObjSort.Visible = False
      lstObject.Visible = True
   End If
   If iValu5 = 0 Then
      lblObj = "Search Results: No Matching Starbases"
      cmdMap.Visible = False
   Else
      lblObj = ""
   End If
   Exit Sub

L_3cb0:
   If iValue1 = False Then
      sText1$ = SClip(iValu2) + "(" + Str(iValu2) + " )"
      lstObjSort.AddItem sText1$
   Else
      sText1$ = "(" + Str(iValu2) + " ) " + SClip(iValu2)
      lstObject.AddItem sText1$
   End If
   iValu5 = 1
Return
End Sub

' Sub GetStormRow - Get Storm Row
Sub GetStormRow ()

   lstObject.Clear
   lstObjSort.Clear
   fraRace.Visible = True
   fraNumber.Visible = True
   optEnemy.Visible = True
   mVarI024 = 1
   iValue1 = optNumber.Value
   If iValue1 = False Then
      lstObjSort.Visible = True
      lstObject.Visible = False
   Else
      lstObjSort.Visible = False
      lstObject.Visible = True
   End If
   For iValu2 = 1 To giG1D70
      If giGa10BE(iValu2) > 0 Then
         If mVarI022 = 3 Then
            GoSub L_4282
         End If
         If mVarI022 = 1 Then
            If giGa10BE(iValu2) = gi10EA Then
               GoSub L_4282
            End If
         End If
         If mVarI022 = 2 Then
            If giGa10BE(iValu2) <> gi10EA Then
               GoSub L_4282
            End If
         End If
      End If
   Next iValu2
   cmbFind.Clear
   cmbFind.AddItem "All"
   cmbFind.AddItem "Empty freighters"
   cmbFind.AddItem "Default friendly code"
   cmbFind.AddItem "Warp zero"
   cmbFind.AddItem "No waypoint Set"
   cmbFind.AddItem "Non-planet Waypoint"
   cmbFind.AddItem "Over unowned planet"
   cmbFind.AddItem "No fuel"
   cmbFind.AddItem "Next to enemy ships"
   For iValu2 = 1 To 12
      If gi10EA <> iValu2 Then
         cmbFind.AddItem Tribe(iValu2, 3) + " Ships"
      Else
         cmbFind.AddItem "My Ships"
      End If
   Next iValu2
   cmbFind.AddItem "Enemy over my planet"
   cmbFind.AddItem "Enemy next to my ship"
   Exit Sub
L_4282:
   If iValue1 = False Then
      sText1$ = ObjNm(iValu2) + "(" + Str(iValu2) + " )"
      lstObjSort.AddItem sText1$
   Else
      sText1$ = "(" + Str(iValu2) + " ) " + ObjNm(iValu2)
      lstObject.AddItem sText1$
   End If
Return
End Sub

' Sub ListAllItems - List All Items
Sub ListAllItems ()











   lstObject.Clear
   lstObjSort.Clear
   fraRace.Visible = False
   iValue1 = optNumber.Value
   If iValue1 = False Then
      lstObjSort.Visible = True
      lstObject.Visible = False
   Else
      lstObjSort.Visible = False
      lstObject.Visible = True
   End If
   For iValu2 = 1 To giG1D70
      If giGa10BE(iValu2) > 0 Then
         If mVarI024 < 10 Then
            If giGa10BE(iValu2) = gi10EA Then
               ReadUnitRec giGa10EC(iValu2)
               iValu3 = guGaE12.Hull
               Select Case mVarI024
                  Case 2
                     iValu4 = gu11A6(iValu3).Cargo
                     If (guGaE12.TorpNo < 4 And guGaE12.BeamNo < 5) Or iValu4 > 400 Then
                        If iValu4 >= 50 And guGaE12.TorpNo < 5 And guGaE12.Bays < 5 Then
                           iValu5 = guGaE12.Dura + guGaE12.Trit + guGaE12.Moly + guGaE12.Supp + guGaE12.Col + guGaE12.Tube
                           If iValu5 < 10 Then
                              GoSub L_4ade
                           End If
                        End If
                     End If
                  Case 3
                     If guGaE12.FCode = "AAA" Then
                        GoSub L_4ade
                     End If
                  Case 4
                     If guGaE12.Warp = 0 Then
                        GoSub L_4ade
                     End If
                  Case 5
                     If guGaE12.XDis = 0 And guGaE12.YDis = 0 Then
                        GoSub L_4ade
                     End If
                  Case 6
                     iValu6 = guGaE12.XPosn + guGaE12.XDis
                     iValu7 = guGaE12.YPosn + guGaE12.YDis
                     iValu8 = 0
                     For iValu9 = 1 To 500
                        If iValu6 = giGa104C(iValu9) Then
                           If iValu7 = giGa1062(iValu9) Then iValu8 = 1
                        End If
                     Next iValu9
                     If iValu8 = 0 Then
                        GoSub L_4ade
                     End If
                  Case 7
                     For iValu9 = 1 To giG1D70
                        If giGa1092(iValu2) = giGa104C(iValu9) Then
                           If giGa10A8(iValu2) = giGa1062(iValu9) Then
                              If giGa1078(iValu9) <> gi10EA Then
                                 GoSub L_4ade
                              End If
                           End If
                        End If
                     Next iValu9
                  Case 8
                     If guGaE12.Neut = 0 Then
                        GoSub L_4ade
                     End If
                  Case 9
                     iValu8 = 0
                     If giGa10BE(iValu2) = gi10EA Then
                        For iValu10 = 1 To giG1D70
                           If giGa10BE(iValu10) <> gi10EA Then
                              If giGa1092(iValu10) = giGa1092(iValu2) Then
                                 If giGa10A8(iValu10) = giGa10A8(iValu2) Then
                                    iValu8 = 1
                                    Exit For
                                 End If
                              End If
                           End If
                        Next iValu10
                        If iValu8 = 1 Then GoSub L_4ade
                     End If
               End Select
            End If
         Else
            Select Case mVarI024
               Case 10 To 21
                  iValu11 = mVarI024 - 9
                  If giGa10BE(iValu2) = iValu11 Then
                     GoSub L_4ade
                  End If
               Case 22
                  If giGa10BE(iValu2) <> gi10EA Then
                     For iValu9 = 1 To 500
                        If giGa1078(iValu9) = gi10EA Then
                           If giGa1092(iValu2) = giGa104C(iValu9) Then
                              If giGa10A8(iValu2) = giGa1062(iValu9) Then
                                 GoSub L_4ade
                              End If
                           End If
                        End If
                     Next iValu9
                  End If
               Case 23
                  iValu8 = 0
                  If giGa10BE(iValu2) <> gi10EA Then
                     For iValu10 = 1 To giG1D70
                        If giGa10BE(iValu10) = gi10EA Then
                           If giGa1092(iValu10) = giGa1092(iValu2) Then
                              If giGa10A8(iValu10) = giGa10A8(iValu2) Then
                                 iValu8 = 1
                                 Exit For
                              End If
                           End If
                        End If
                     Next iValu10
                     If iValu8 = 1 Then GoSub L_4ade
                  End If
            End Select
         End If
      End If
   Next iValu2
   If iValu12 = 0 Then
      lblObj = "Search Results: No matching ships"
      cmdMap.Visible = False
   Else
      lblObj = ""
   End If
   Exit Sub

L_4ade:
   If iValue1 = False Then
      sText1$ = ObjNm(iValu2) + "(" + Str(iValu2) + " )"
      lstObjSort.AddItem sText1$
   Else
      sText1$ = "(" + Str(iValu2) + " ) " + ObjNm(iValu2)
      lstObject.AddItem sText1$
   End If
   iValu12 = 1
Return
End Sub

' Sub ScanOutput - Scan Output
Sub ScanOutput ()

   iValue1 = 0
   iValu2 = 0
   iValu3 = 0
   If mVarI0020 > 0 Then
      Select Case mVarI001E
         Case 1
            If giGa10BE(mVarI0020) = gi10EA Then iValue1 = 1
         Case 2, 3
            If giGa1078(mVarI0020) = gi10EA Then
               iValu2 = 1
               If giGa1146(mVarI0020) > 0 Then
                  iValu3 = 1
               End If
            End If
      End Select
   End If
   If (mVarI001E = 1 Or mVarI001E = 2 Or mVarI001E = 3) And mVarI0020 > 0 Then
      cmdNotes.Visible = True
   Else
      cmdNotes.Visible = False
   End If
   If iValue1 = 1 Then
      cmdShip.Visible = True
   Else
      cmdShip.Visible = False
   End If
   If iValu2 = 1 Then
      cmdPlanet.Visible = True
   Else
      cmdPlanet.Visible = False
   End If
   If iValu3 = 1 Then
      cmdSBase.Visible = True
   Else
      cmdSBase.Visible = False
   End If
   If mVarI0020 > 0 Then
      cmdMap.Visible = True
   Else
      cmdMap.Visible = False
   End If
End Sub

' Sub SyncItems - Sync Items
Sub SyncItems ()
   If mVarI001E = 2 Or mVarI001E = 3 Then
      If mVarI0020 > 0 Then
         If Stat(3) <> 1 Then
            frmNote.Tag = Str(mVarI0020)
            frmNote.cmdLoadP = True
            frmNote.Tag = ""
            Stat(3) = 1
         Else
            frmNote.cmdSave = True
            frmNote.Tag = Str(mVarI0020)
            frmNote.cmdLoadP = True
            frmNote.Tag = ""
            frmNote.SetFocus
         End If
      End If
   End If
   If mVarI001E = 1 Then
      If mVarI0020 > 0 Then
         If Stat(13) <> 1 Then
            frmNoteS.Show
            Stat(13) = 1
         Else
            frmNoteS.cmdSave = True
            frmNoteS.SetFocus
         End If
         frmNoteS.Tag = Str(mVarI0020)
         frmNoteS.cmdLoad = True
      End If
   End If
End Sub

