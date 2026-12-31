VERSION 2.00
Begin Form frmReadMess 
   BackColor       =   &H00C0C0C0&
   BorderStyle     =   3
   Caption         =   "Read Messages"
   ClientHeight    =   5820
   ClientLeft      =   60
   ClientTop       =   390
   ClientWidth     =   9015
   Height          =   6225
   Icon            =   READMESS.FRX:0000
   KeyPreview      =   -1
   Left            =   0
   LinkTopic       =   "Form1"
   MaxButton       =   0
   MinButton       =   0
   ScaleMode       =   3
   Top             =   45
   Visible         =   0
   Width           =   9135
   Begin CommandButton cmdPrevMess 
      Caption         =   "Prev Sub"
      Height          =   495
      Left            =   7800
      TabIndex        =   20
      Top             =   600
      Visible         =   0
      Width           =   1095
   End
   Begin CommandButton cmdNextMess 
      Caption         =   "Next Sub"
      Height          =   495
      Left            =   7800
      TabIndex        =   19
      Top             =   1080
      Visible         =   0
      Width           =   1095
   End
   Begin VScrollBar vsbMess 
      Height          =   3015
      Left            =   8520
      Max             =   100
      Min             =   1
      TabIndex        =   17
      Top             =   1680
      Value           =   1
      Width           =   375
   End
   Begin CommandButton cmdCopy 
      Caption         =   "Copy Selected"
      Height          =   495
      Left            =   240
      TabIndex        =   9
      Top             =   5280
      Width           =   1695
   End
   Begin SSCommand cmdSBase 
      Height          =   615
      Left            =   7800
      Picture         =   READMESS.FRX:0302
      TabIndex        =   7
      Top             =   3480
      Visible         =   0
      Width           =   615
   End
   Begin SSCommand cmdShip 
      Height          =   615
      Left            =   7800
      Picture         =   READMESS.FRX:050C
      TabIndex        =   5
      Top             =   2280
      Visible         =   0
      Width           =   615
   End
   Begin SSCommand cmdPlanet 
      Height          =   615
      Left            =   7800
      Picture         =   READMESS.FRX:0716
      TabIndex        =   6
      Top             =   2880
      Visible         =   0
      Width           =   615
   End
   Begin SSCommand cmdMap 
      Height          =   615
      Left            =   7800
      Picture         =   READMESS.FRX:0920
      TabIndex        =   8
      Top             =   4080
      Visible         =   0
      Width           =   615
   End
   Begin SSPanel panMess 
      BevelInner      =   2
      BevelWidth      =   2
      BorderWidth     =   4
      ForeColor       =   &H00C0C0C0&
      Height          =   4575
      Left            =   120
      TabIndex        =   15
      Top             =   600
      Visible         =   0
      Width           =   2055
      Begin CommandButton cmdForward 
         Caption         =   "Forward"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   375
         Left            =   120
         TabIndex        =   3
         Top             =   3600
         Width           =   1815
      End
      Begin CommandButton cmdPrev 
         Caption         =   "Previous"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   495
         Left            =   120
         TabIndex        =   1
         Top             =   2280
         Width           =   1815
      End
      Begin CommandButton cmdNext 
         Caption         =   "Next"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   495
         Left            =   120
         TabIndex        =   2
         Top             =   2760
         Width           =   1815
      End
      Begin CommandButton cmdList 
         Caption         =   "Message List"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   375
         Left            =   120
         TabIndex        =   4
         Top             =   3960
         Width           =   1815
      End
      Begin Label lblOld 
         Alignment       =   2
         BackColor       =   &H000000FF&
         BorderStyle     =   1
         Caption         =   "Old Message"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00000000&
         Height          =   255
         Left            =   240
         TabIndex        =   16
         Top             =   1920
         Visible         =   0
         Width           =   1575
      End
      Begin Image imgMess 
         Height          =   1455
         Left            =   240
         Stretch         =   -1
         Top             =   240
         Width           =   1575
      End
   End
   Begin TextBox txtMess 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Courier New"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   5055
      Left            =   2280
      MultiLine       =   -1
      ScrollBars      =   2
      TabIndex        =   14
      Text            =   "1234567890123456789012345678901234567890"
      Top             =   600
      Visible         =   0
      Width           =   5415
   End
   Begin CommandButton cmdSubject 
      Caption         =   "Subject List"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Left            =   240
      TabIndex        =   0
      Top             =   120
      Width           =   1815
   End
   Begin CommandButton cmdRefresh 
      Caption         =   "refresh"
      Height          =   195
      Left            =   -360
      TabIndex        =   13
      Top             =   240
      Visible         =   0
      Width           =   495
   End
   Begin CommandButton cmdClose 
      Caption         =   "&Close"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   915
      Left            =   7800
      TabIndex        =   10
      Top             =   4800
      Width           =   1095
   End
   Begin ListBox lstMess 
      BackColor       =   &H00000000&
      ForeColor       =   &H0000FF00&
      Height          =   4320
      Left            =   120
      TabIndex        =   11
      Top             =   720
      Width           =   4500
   End
   Begin Label lblMessNum 
      Alignment       =   2
      BackStyle       =   0
      BorderStyle     =   1
      Caption         =   "0"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Left            =   8040
      TabIndex        =   18
      Top             =   120
      Width           =   735
   End
   Begin Label lblPick 
      Alignment       =   2
      BackColor       =   &H00C0C0C0&
      BackStyle       =   0
      BorderStyle     =   1
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   13.5
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Left            =   2280
      TabIndex        =   12
      Top             =   120
      Width           =   5415
   End
End
' --------------------------------------------------------------------------
' READMESS.FRM - Subspace message reader and decoder
' --------------------------------------------------------------------------
DefInt A-Z
Dim mVa1A(21) As Integer
Dim mVa30(21) As String
Dim mVa46(21) As Integer
Dim mVar5C As Integer
Dim mVar5E As Integer
Dim mVa60 As Integer
Dim mVar62 As Integer
Dim mVar64 As Integer
Dim mVa66 As Integer
Dim mVa68 As Integer
Dim mVa6A As Long
Dim mVa6E As Integer
Sub cmdClose_Click ()
   Stat(16) = 0
   If Stat(7) = 1 Then gi1D92 = 1
   Unload frmReadMess
End Sub

Sub cmdCopy_Click ()
   sTe1$ = txtMess.SelText
   If sTe1$ <> "" Then
      Clipboard.SetText sTe1$
      Sig 13
   End If
End Sub

Sub cmdForward_Click ()
   frmSendMess.Show
   Stat(17) = 1
   MsgTxt = txtMess.Text
   Ans = 0
   frmSendMess.cmdLoad = True
   frmSendMess.SetFocus
End Sub

Sub cmdList_Click ()
   mVar5C = 3
   GetMessIndex
End Sub

Sub cmdMap_Click ()
   If mVar5E > 0 Then
      If Stat(7) <> 1 Then
         Sig 4
         Stat(7) = 1
         frmChart.Show
         frmChartPan.Show
      End If
      Ans = mVar62
      NumV = mVar64
      frmChartPan.cmdFindRefresh.Value = True
   End If
End Sub

Sub cmdNext_Click ()
   If lstMess.ListIndex + 1 < lstMess.ListCount Then
      lstMess.ListIndex = lstMess.ListIndex + 1
      LoadMess
   End If
End Sub

Sub cmdNextMess_Click ()
   iVa1 = mVar5E
   iVa2 = 30
   For iV3 = 1 To mVa66
      GetMessCountS iV3
      If mVar5E > iVa1 Then
         If mVar5E < iVa2 Then
            iVa2 = mVar5E
            iV4 = iV3
         End If
      End If
   Next iV3
   If iV4 > 0 Then
      GetMessCountS iV4
      GetMessSubject
      ShowMess iV4
   Else
      mVar5E = iVa1
   End If
End Sub

Sub cmdPlanet_Click ()
   If mVar64 = 2 Or mVar64 = 3 And mVar62 > 0 Then
      If giGa1078(mVar62) = gi10EA Then
         If giGa1146(mVar62) = 0 Then
            If Stat(6) = 1 Then
               frmSbase.Hide
               Stat(6) = -1
            End If
         End If
         If giGa111A > 0 Then
            XLoadBaseD giGa1102(giGa111A)
            UpdPlanData2 giGa111A
            If giGa1146(giGa111A) > 0 Then
               gsG1B02 = " Blue 37"
               WarnBase giGa1146(giGa111A)
            End If
         End If
         If mVar62 > 0 Then
            If giGa1102(mVar62) > 0 Then
               If giGa1078(mVar62) = gi10EA Then
                  giGa111A = mVar62
                  ReadShipDt giGa1102(giGa111A)
                  PrefDumpData giGa111A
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
                  frmPlanet.SetFocus
               End If
            End If
         End If
      End If
   End If
End Sub

Sub cmdPrev_Click ()
   If lstMess.ListCount > 0 Then
      lstMess.ListIndex = lstMess.ListIndex - 1
      LoadMess
   End If
End Sub

Sub cmdPrevMess_Click ()
   iVa1 = mVar5E
   iVa2 = 0
   For iV3 = mVa66 To 1 Step -1
      GetMessCountS iV3
      If mVar5E < iVa1 Then
         If mVar5E >= iVa2 Then
            iV4 = iV3
            iVa2 = mVar5E
         End If
      End If
   Next iV3
   If iV4 > 0 Then
      GetMessCountS iV4
      GetMessSubject
      ShowMess iV4
   Else
      mVar5E = iVa1
   End If
End Sub

Sub cmdRefresh_Click ()
   LoadTopic
End Sub

Sub cmdSBase_Click ()
   If (mVar64 = 3 Or mVar64 = 2) And mVar62 > 0 Then
      If giGa1078(mVar62) = gi10EA And giGa1146(mVar62) > 0 Then
         If giGa111A > 0 Then
            XLoadBaseD giGa1102(giGa111A)
            UpdPlanData2 giGa111A
            If giGa1146(giGa111A) > 0 Then
               gsG1B02 = " Blue 38"
               WarnBase giGa1146(giGa111A)
            End If
         End If
         If mVar62 > 0 Then
            If giGa1102(mVar62) > 0 Then
               If giGa1078(mVar62) = gi10EA And giGa1146(mVar62) > 0 Then
                  giGa111A = mVar62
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
         End If
      End If
   End If
End Sub

Sub cmdShip_Click ()




   If mVar62 > 0 And mVar64 = 1 Then
      If giGa10BE(mVar62) = gi10EA Then
         If Stat(5) <> 1 Then
            Stat(5) = 1
            frmShip.Show
         End If
         If giGa10EC(giGa1118) > 0 Then
            ErrGhost giGa10EC(giGa1118)
            UpdSbaseDat2 giGa1118
         End If
         If mVar62 > 0 Then
            If giGa10EC(mVar62) > 0 Then
               If giGa10BE(mVar62) = gi10EA Then
                  giGa1118 = mVar62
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
         End If
      End If
   End If
End Sub

Sub cmdSubject_Click ()
   LoadTopic
End Sub

Sub Form_Activate ()
   FormActive = 1
End Sub

Sub Form_Load ()

   frmReadMess.Move Px(16), Py(16)
   mVar5C = 1
End Sub

Sub Form_Unload (Cancel As Integer)
   Px(16) = Left
   Py(16) = Top
   Stat(16) = 0
End Sub

Sub lstMess_DblClick ()
   Select Case mVar5C
      Case 1
         GetMessIndex
      Case 2
         LoadMess
      Case 3
         LoadMess
   End Select
End Sub

Sub lstMess_KeyPress (KeyAscii As Integer)
   If KeyAscii = 13 Then
      Select Case mVar5C
         Case 1
            GetMessIndex
         Case 2
            LoadMess
      End Select
   End If
End Sub

Sub txtMess_KeyPress (KeyAscii As Integer)
   KeyAscii = 0
End Sub

Sub vsbMess_Change ()
   If mVa68 = 1 Then Exit Sub
   If txtMess.Visible = False Then
      panMess.Visible = True
      lstMess.Visible = False
      txtMess.Visible = True
      vsbMess.Visible = True
      lblMessNum.Visible = True
      vsbMess.Value = 1
   End If
   If vsbMess.Value = 0 Then vsbMess.Value = 1
   iVa1 = vsbMess.Value
   If iVa1 > 0 Then
      GetMessCountS iVa1
      GetMessSubject
      ShowMess iVa1
   End If
End Sub

' Sub GetMessCountS - Get Mess Count S
Sub GetMessCountS (pAr2 As Integer)

   sTe1$ = "MDATA" + LTrim$(Str$(gi10EA)) + ".DAT"
   iVa1 = FreeFile
   iV3 = pAr2%
   Open gs11F6 + sTe1$ For Binary As #iVa1
      iV4 = iV3 * 6 - 3
      iV5 = iV3 * 6 + 1
      Get #iVa1, iV4, mVa6A
      Get #iVa1, iV5, iV6
      sT2$ = String$(iV6, 32)
      Get #iVa1, mVa6A, sT2$
      If iV6 > 1 And mVa66 > 0 Then
         sT3$ = Chr$(Asc(Mid$(sT2$, 3, 1)) - 13)
         iV7 = InStr("rhfgcp9tmlxseiwdzyna", sT3$)
         If iV7 > 0 Then
            mVar5E = iV7
         Else
            mVar5E = 21
         End If
         lblPick.Caption = mVa30(mVar5E)
         mVa6E = mVar5E
      End If
   Close #iVa1
End Sub

' Sub GetMessIndex - Get Mess Index
Sub GetMessIndex ()
    Static mVa12C As Integer
    Dim lV1 As Long






   If mVar5C = 3 And mVa12C > 0 Then
      iVa1 = mVa12C
      If iVa1 > 21 Or iVa1 < 0 Then Exit Sub
      iVa2 = mVa46(iVa1)
   Else
      iVa1 = lstMess.ListIndex
      If iVa1 > 21 Or iVa1 < 0 Then Exit Sub
      iVa2 = mVa46(iVa1)
      mVa12C = iVa1
   End If
   If mVa6E > 0 Then
      iVa2 = mVa6E
      mVa12C = mVa6E
      mVa6E = 0
   End If
   lblPick = mVa30(iVa2)
   mVar5E = iVa2
   lstMess.Visible = True
   panMess.Visible = False
   txtMess.Visible = False
   vsbMess.Visible = False
   lblMessNum.Visible = False
   sTe1$ = "MDATA" + LTrim$(Str$(gi10EA)) + ".DAT"
   iV3 = FreeFile
   Open gs11F6 + sTe1$ For Binary As #iV3
      Get #iV3, 1, mVa66
   Close #iV3
   If mVa66 = 0 Then Exit Sub
   lstMess.Clear
   sTe1$ = "MDATA" + LTrim$(Str$(gi10EA)) + ".DAT"
   iV3 = FreeFile
   Open gs11F6 + sTe1$ For Binary As #iV3
      Get #iV3, 1, mVa66
      For iV4 = 1 To mVa66
         iV5 = iV4 * 6 - 3
         iV6 = iV4 * 6 + 1
         Get #iV3, iV5, lV1
         Get #iV3, iV6, iV7
         sT2$ = String$(iV7, 32)
         Get #iV3, lV1, sT2$
         If iV7 > 1 And mVa66 > 0 Then
            sT3$ = Chr$(Asc(Mid$(sT2$, 3, 1)) - 13)
            iV8 = InStr("rhfgcp9tmlxseiwdzyna", sT3$)
            If iV8 = iVa2 Then
               sT4$ = ""
               iV9 = 0
               For iVa1 = 9 To iV7
                  If iV9 = 0 Then
                     iV10 = Asc(Mid(sT2$, iVa1, 1)) - 13
                     If iV10 <> 13 Then
                        If iV10 < 0 Then iV10 = iV10 + 256
                        If iV10 < 0 Then iV10 = 32
                        sT4$ = sT4$ + Chr$(iV10)
                     Else
                        iV9 = 1
                        Exit For
                     End If
                  End If
               Next iVa1
               sT3$ = Right$("0000" + LTrim$(Str$(iV4)), 4) + " : " + sT4$
               lstMess.AddItem sT3$
            Else
               If iVa2 = 21 Then
                  sT4$ = ""
                  iV9 = 0
                  For iVa1 = 1 To iV7
                     If iV9 = 0 Then
                        iV10 = Asc(Mid(sT2$, iVa1, 1)) - 13
                        If iV10 <> 13 Then
                           If iV10 < 0 Then iV10 = iV10 + 256
                           If iV10 < 0 Then iV10 = 32
                           sT4$ = sT4$ + Chr$(iV10)
                        Else
                           iV9 = 1
                           Exit For
                        End If
                     End If
                  Next iVa1
                  sT3$ = Right$("0000" + LTrim$(Str$(iV4)), 4) + " : " + sT4$
                  lstMess.AddItem sT3$
               End If
            End If
         End If
      Next iV4
   Close #iV3
   mVar5C = 2
End Sub

' Sub GetMessSubject - Get Mess Subject
Sub GetMessSubject ()





   lstMess.Clear
   sTe1$ = "MDATA" + LTrim$(Str$(gi10EA)) + ".DAT"
   iVa1 = FreeFile
   Open gs11F6 + sTe1$ For Binary As #iVa1
      Get #iVa1, 1, mVa66
      For iVa2 = 1 To mVa66
         iV3 = iVa2 * 6 - 3
         iV4 = iVa2 * 6 + 1
         Get #iVa1, iV3, mVa6A
         Get #iVa1, iV4, iV5
         sT2$ = String$(iV5, 32)
         Get #iVa1, mVa6A, sT2$
         If iV5 > 1 And mVa66 > 0 Then
            sT3$ = Chr$(Asc(Mid$(sT2$, 3, 1)) - 13)
            iV6 = InStr("rhfgcp9tmlxseiwdzyna", sT3$)
            If iV6 = mVar5E Then
               sT4$ = ""
               iV7 = 0
               For iV8 = 9 To iV5
                  If iV7 = 0 Then
                     iV9 = Asc(Mid(sT2$, iV8, 1)) - 13
                     If iV9 <> 13 Then
                        If iV9 < 0 Then iV9 = iV9 + 256
                        If iV9 < 0 Then iV9 = 32
                        sT4$ = sT4$ + Chr$(iV9)
                     Else
                        iV7 = 1
                        Exit For
                     End If
                  End If
               Next iV8
               sT3$ = Right$("0000" + LTrim$(Str$(iVa2)), 4) + " : " + sT4$
               lstMess.AddItem sT3$
            Else
               If mVar5E = 21 Then
                  sT4$ = ""
                  iV7 = 0
                  For iV8 = 1 To iV5
                     If iV7 = 0 Then
                        iV9 = Asc(Mid(sT2$, iV8, 1)) - 13
                        If iV9 <> 13 Then
                           If iV9 < 0 Then iV9 = iV9 + 256
                           If iV9 < 0 Then iV9 = 32
                           sT4$ = sT4$ + Chr$(iV9)
                        Else
                           iV7 = 1
                           Exit For
                        End If
                     End If
                  Next iV8
                  sT3$ = Right$("0000" + LTrim$(Str$(iVa2)), 4) + " : " + sT4$
                  lstMess.AddItem sT3$
               End If
            End If
         End If
      Next iVa2
   Close #iVa1
   lstMess.ListIndex = 0
   mVar5C = 2
End Sub

' Sub LoadMess - Load Mess
Sub LoadMess ()
    Dim u178 As Long
   iVa1 = lstMess.ListIndex
   sTe1$ = lstMess.List(iVa1)
   iVa2 = Val(Left$(sTe1$, 4))
   If iVa2 = 0 Then Exit Sub
   panMess.Visible = True
   lstMess.Visible = False
   txtMess.Visible = True
   vsbMess.Visible = True
   lblMessNum.Visible = True
   ShowMess iVa2
End Sub

' Sub LoadTopic - Load Topic
Sub LoadTopic ()




   lstMess.Visible = True
   panMess.Visible = False
   txtMess.Visible = False
   mVa30(1) = "Alien Races"
   mVa30(2) = "Host"
   mVa30(3) = "Combat"
   mVa30(4) = "Configure"
   mVa30(5) = "Tim Continuum"
   mVa30(6) = "Planets"
   mVa30(7) = "Special Missions"
   mVa30(8) = "Teraforming"
   mVa30(9) = "Mine Sweeping"
   mVa30(10) = "Mine Laying"
   mVa30(11) = "Explosions"
   mVa30(12) = "Ships"
   mVa30(13) = "Ship Emergency"
   mVa30(14) = "Ion Storms"
   mVa30(15) = "Web Mines"
   mVa30(16) = "Space dock"
   mVa30(17) = "Sensor scan"
   mVa30(18) = "Meteors"
   mVa30(19) = "Intercepted"
   mVa30(20) = "Alt Messages"
   mVa30(21) = "Unsorted"
   mVar5C = 1
    Dim lV1 As Long
   For iVa1 = 1 To 21
      mVa1A(iVa1) = 0
   Next iVa1
   sTe1$ = "MDATA" + LTrim$(Str$(gi10EA)) + ".DAT"
   iVa2 = FreeFile
   Open gs11F6 + sTe1$ For Binary As #iVa2
      Get #iVa2, 1, mVa66
   Close #iVa2
   If mVa66 = 0 Then Exit Sub
   sTe1$ = "MDATA" + LTrim$(Str$(gi10EA)) + ".DAT"
   iVa2 = FreeFile
   Open gs11F6 + sTe1$ For Binary As #iVa2
      Get #iVa2, 1, mVa66
      For iV3 = 1 To mVa66
         iV4 = iV3 * 6 - 3
         iV5 = iV3 * 6 + 1
         Get #iVa2, iV4, lV1
         Get #iVa2, iV5, iV6
         sT2$ = String$(iV6, 32)
         Get #iVa2, lV1, sT2$
         If iV6 > 1 And mVa66 > 0 Then
            sT3$ = Chr$(Asc(Mid$(sT2$, 3, 1)) - 13)
            iVa1 = InStr("rhfgcp9tmlxseiwdzyna", sT3$)
            If iVa1 > 0 Then
               mVa1A(iVa1) = mVa1A(iVa1) + 1
            Else
               mVa1A(21) = mVa1A(21) + 1
            End If
         End If
      Next iV3
   Close #iVa2
   iV7 = 0
   iV8 = 0
   lstMess.Clear
   For iVa1 = 1 To 21
      If mVa1A(iVa1) > 0 Then
         sT3$ = Str$(mVa1A(iVa1)) + " " + mVa30(iVa1)
         lstMess.AddItem sT3$
         mVa46(iV7) = iVa1
         iV7 = iV7 + 1
         If iVa1 < 21 Then iV8 = 1
      End If
   Next iVa1
   If iV8 = 1 Then
      cmdList.Visible = True
   Else
      cmdList.Visible = False
   End If
   vsbMess.Max = mVa66
End Sub

' Sub ShowMess - Show Mess
Sub ShowMess (pAr2 As Integer)

















   sTe1$ = "MDATA" + LTrim$(Str$(gi10EA)) + ".DAT"
   iVa1 = FreeFile
   Open gs11F6 + sTe1$ For Binary As #iVa1
      Get #iVa1, 1, mVa66
   Close #iVa1
   If mVa66 = 0 Then Exit Sub
   If pAr2 > mVa66 Then Exit Sub
   lblMessNum.Caption = Str$(pAr2)
   txtMess.Text = ""
   imgMess.Picture = LoadPicture("")
   sTe1$ = "MDATA" + LTrim$(Str$(gi10EA)) + ".DAT"
   iVa1 = FreeFile
   iV3 = pAr2
   mVa68 = 1
   vsbMess.Value = pAr2
   mVa68 = 0
   Open gs11F6 + sTe1$ For Binary As #iVa1
      Get #iVa1, 1, mVa66
      iV4 = iV3 * 6 - 3
      iV5 = iV3 * 6 + 1
      Get #iVa1, iV4, mVa6A
      Get #iVa1, iV5, iV6
      sT2$ = String$(iV6, 32)
      Get #iVa1, mVa6A, sT2$
      sT3$ = ""
      For iV7 = 1 To iV6
         iV8 = Asc(Mid$(sT2$, iV7, 1)) - 13
         If iV8 < 0 Then iV8 = iV8 + 256
         sT4$ = Chr$(iV8)
         sT3$ = sT3$ + sT4$
         If sT4$ = Chr$(13) Then sT3$ = sT3$ + Chr$(10)
      Next iV7
      sT2$ = sT3$
      sT3$ = UCase$(Mid$(sT2$, 4, 1))
      mVa60 = InStr("123456789ABC", sT3$)
      mVar62 = Val(Mid$(sT2$, 5, 3))
      sT3$ = UCase$(Mid$(sT2$, 2, 1))
      If sT3$ = "O" Then
         lblOld.Visible = True
      Else
         lblOld.Visible = False
      End If
   Close #iVa1
   mVar5C = 3
   sT5$ = ""
   iV6 = Len(sT2$)
   For iV7 = 1 To iV6
      sT4$ = Mid$(sT2$, iV7, 1)
      If sT4$ = Chr$(10) Then
         If sT6$ = Chr$(13) Then
            sT5$ = sT5$ + sT4$
         End If
      Else
         sT5$ = sT5$ + sT4$
      End If
      sT6$ = sT4$
   Next iV7
   If giG1B12 Then BufXorKey sT5$
   txtMess.Text = sT5$
   iV9 = 0
   If Mid$(sT2$, 1, 1) = "(" Then
      If Mid$(sT2$, 2, 1) = "-" Or UCase(Mid$(sT2$, 2, 1)) = "O" Then
         If Mid$(sT2$, 8, 1) = ")" Then iV9 = 1
      End If
   End If
   If iV9 = 1 Then
      iV10 = 0
      mVar64 = 0
      Select Case mVar5E
         Case 1
            Select Case gi1B5A(mVa60)
               Case 1
                  iV10 = 22
               Case 2
                  iV10 = 44
               Case 3
                  iV10 = 53
               Case 4
                  iV10 = 70
               Case 5
                  iV10 = 75
               Case 6
                  iV10 = 91
               Case 7
                  iV10 = 95
               Case 8
                  iV10 = 116
               Case 9
                  iV10 = 127
               Case 10
                  iV10 = 139
               Case 11
                  iV10 = 150
            End Select
         Case 2
         Case 3
            mVar64 = 1
         Case 5
            iV10 = 205
         Case 6
            mVar64 = 2
            sT3$ = ""
            Select Case mVa60
               Case 1
                  sT3$ = "nrhuman"
               Case 2
                  sT3$ = "nrbov"
               Case 3
                  sT3$ = "nrliz"
               Case 4
                  sT3$ = "nrav"
               Case 5
                  sT3$ = "nramor"
               Case 6
                  sT3$ = "nrin"
               Case 7
                  sT3$ = "nramph"
               Case 8
                  sT3$ = "nrgymp"
               Case 9
                  sT3$ = "nrsil"
               Case 12
                  Select Case gi1B5A(gi10EA)
                     Case 1
                        iV10 = 22
                     Case 2
                        iV10 = 44
                     Case 3
                        iV10 = 53
                     Case 4
                        iV10 = 70
                     Case 5
                        iV10 = 75
                     Case 6
                        iV10 = 91
                     Case 7
                        iV10 = 95
                     Case 8
                        iV10 = 116
                     Case 9
                        iV10 = 127
                     Case 10
                        iV10 = 139
                     Case 11
                        iV10 = 150
                  End Select
            End Select
            If sT3$ <> "" Then
               sTe1$ = "bmp\" + sT3$ + ".bmp"
               imgMess.Picture = LoadPicture(gsGa11F2 + sTe1$)
            End If
         Case 7
            mVar64 = 2
            If gi10EA = 5 Then mVar64 = 1
            iV10 = 210
         Case 8
            mVar64 = 2
            iV10 = 211
         Case 9, 10
            mVar64 = 4
            iV10 = 212
         Case 11
            mVar64 = 6
            iV10 = 207
         Case 12, 13
            mVar64 = 1
            iV10 = 8
         Case 14
            mVar64 = 5
            iV10 = 208
         Case 15
            mVar64 = 1
            iV10 = 206
         Case 16
            iV10 = 23
            mVar64 = 3
         Case 17
            iV10 = 8
            mVar64 = 2
         Case 18
            iV10 = 209
            mVar64 = 2
         Case 19
            iV10 = 210
         Case 20
            iV10 = -1
      End Select
      If iV10 > 0 Then
         sTe1$ = gsGa11F2 + "bmp\vpl" + Trim$(Str(iV10)) + ".bmp"
         If giG1B06 = False Then imgMess.Picture = LoadPicture(sTe1$)
         sT7$ = gsGa11F2 + "wav\vpl" + Trim(Str$(iV10)) + ".wav"
         If Len(Dir$(sT7$)) > 0 Then
            If giG14E4 = True Then
               iV11% = SND_NODEFAULT
               iV12% = sndPlaySound(sT7$, iV11%)
            End If
         End If
      End If
      If iV10 = -1 Then
         iV10 = 0
         sTe1$ = gsGa11F2 + "bmp\vpaux" + Right$("000" + Trim(Str$(mVar62)), 3) + ".bmp"
         If Len(Dir$(sTe1$)) > 0 Then imgMess.Picture = LoadPicture(sTe1$)
         sT7$ = gsGa11F2 + "wav\vpaux" + Right$("000" + Trim(Str$(mVar62)), 3) + ".wav"
         If Len(Dir$(sT7$)) > 0 Then
            If giG14E4 = True Then
               iV11% = SND_NODEFAULT + SND_ASYNC
               iV12% = sndPlaySound(sT7$, iV11%)
            End If
         End If
      End If
   End If
   If lstMess.ListIndex + 1 < lstMess.ListCount And lstMess.ListCount > 1 Then
      cmdNext.Visible = True
   Else
      cmdNext.Visible = False
   End If
   If lstMess.ListIndex > 0 Then
      cmdPrev.Visible = True
   Else
      cmdPrev.Visible = False
   End If
   cmdPlanet.Visible = False
   cmdShip.Visible = False
   cmdSBase.Visible = False
   cmdMap.Visible = False
   iV9 = 0
   If mVar64 > 0 And mVar62 > 0 Then
      iV12 = mVar62
      Select Case mVar64
         Case 1
            If giGa10BE(iV12) = gi10EA Then cmdShip.Visible = True
            If giGa10BE(iV12) > 0 Then iV9 = 1
         Case 2
            If giGa1078(iV12) = gi10EA Then cmdPlanet.Visible = True
            iV9 = 1
         Case 3
            If giGa1146(iV12) > 0 And giGa1078(iV12) = gi10EA Then cmdSBase.Visible = True
            iV9 = 1
         Case 4
            If giG1320(iV12) > 0 Then iV9 = 1
         Case 5
            If giG13BC(iV12) > 0 Then iV9 = 1
         Case 6
            If giG142A(iV12) > 0 Then iV9 = 1
      End Select
      If iV9 = 1 Then cmdMap.Visible = True
   End If
   iV9 = 0
   If mVar5E < 21 Then
      For iV7 = mVar5E + 1 To 21
         If mVa1A(iV7) > 0 Then iV9 = 1
      Next iV7
   End If
   If iV9 = 1 Then
      cmdNextMess.Visible = True
   Else
      cmdNextMess.Visible = False
   End If
   iV9 = 0
   If mVar5E > 1 Then
      For iV7 = mVar5E - 1 To 1 Step -1
         If mVa1A(iV7) > 0 Then iV9 = 1
      Next iV7
   End If
   If iV9 = 1 Then
      cmdPrevMess.Visible = True
   Else
      cmdPrevMess.Visible = False
   End If
End Sub

