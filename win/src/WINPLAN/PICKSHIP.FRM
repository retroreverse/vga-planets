VERSION 2.00
Begin Form frmPickShip 
   BackColor       =   &H0000C000&
   BorderStyle     =   3
   Caption         =   "Pick a Ship"
   ClientHeight    =   2985
   ClientLeft      =   480
   ClientTop       =   765
   ClientWidth     =   7710
   ClipControls    =   0
   Height          =   3390
   Icon            =   PICKSHIP.FRX:0000
   KeyPreview      =   -1
   Left            =   420
   LinkTopic       =   "Form2"
   MaxButton       =   0
   MinButton       =   0
   ScaleMode       =   3
   Top             =   420
   Width           =   7830
   Begin CommandButton cmdFleet 
      Caption         =   "&Fleet Order"
      Height          =   495
      Left            =   2760
      TabIndex        =   3
      Top             =   2400
      Visible         =   0
      Width           =   2535
   End
   Begin CommandButton cmdCancel 
      Caption         =   "&Cancel"
      Height          =   495
      Left            =   5640
      TabIndex        =   2
      Top             =   2400
      Width           =   1935
   End
   Begin CommandButton cmdOK 
      Caption         =   "&OK"
      Height          =   495
      Left            =   360
      TabIndex        =   1
      Top             =   2400
      Width           =   2295
   End
   Begin ListBox lstShip 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Courier New"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FFFF&
      Height          =   1380
      Left            =   240
      TabIndex        =   0
      Top             =   120
      Width           =   7335
   End
End
' --------------------------------------------------------------------------
' PICKSHIP.FRM - Starship list picker dialog
' --------------------------------------------------------------------------
DefInt A-Z
Dim x As Integer
Dim y(500) As Integer
Dim mu32 As Integer
Sub cmdCancel_Click ()
   Ans = 0
   Unload frmPickShip
End Sub

Sub cmdFleet_Click ()
   NumV = 7000
   frmPickShip.Hide
End Sub

Sub cmdOK_Click ()
   If x = 1 Then
      If lstShip.ListIndex > -1 Then
         giGa1118 = y(lstShip.ListIndex)
         ReadSurf giGa10EC(giGa1118)
         PrefReadData giGa1118
         If Stat(1) = 1 Then
            WShowShip
            WDrawSh
            ShowOrbitLs
         End If
         Ans = 1
         frmPickShip.Hide
      End If
   End If
   If x = 2 Or x = 3 Or x = 4 Or x = 5 Or x = 7 Or x = 8 Or x = 9 Or x = 10 Or x = 11 Then
      If lstShip.ListIndex > -1 Then
         Ans = y(lstShip.ListIndex)
         frmPickShip.Hide
      End If
   End If
   If x = 6 Then
      If lstShip.ListIndex > -1 Then
         Ans = y(lstShip.ListIndex)
         MsgTxt = lstShip.List(lstShip.ListIndex)
         frmPickShip.Hide
      End If
   End If
End Sub

Sub Form_Activate ()
   If Tag = "PtransX" Then x = 1
   If Tag = "vscanpX" Then x = 2
   If Tag = "vscansX" Then x = 3
   If Tag = "x" Then x = 4
   If Tag = "xjumpX" Then x = 5
   If Tag = "StransX" Then x = 6
   If Tag = "vscanslX" Then x = 7
   If Tag = "xjump2X" Then x = 8
   If Tag = "towX" Then x = 9
   If Tag = "loadftX" Then x = 10
   If Tag = "sbaseX" Then x = 11
   lstShip.Clear
   If x = 1 Then PickEn
   If x = 2 Then PickP
   If x = 3 Then PickP
   If x = 4 Then PickT
   If x = 5 Then PickS
   If x = 8 Then
      PickS
      cmdFleet.Visible = True
   Else
      cmdFleet.Visible = False
   End If
   If x = 6 Then PickMy
   If x = 7 Then PickP
   If x = 9 Then PickClo
   If x = 10 Then LoadSh
   If x = 11 Then PickF
   If lstShip.ListCount > 0 Then
      lstShip.SetFocus
      lstShip.Selected(0) = True
   End If
End Sub

Sub Form_KeyPress (KeyAscii As Integer)
   b$ = LCase(Chr$(KeyAscii))
   Select Case b$
      Case "o"
         cmdOK = True
      Case "g", "c"
         cmdCancel = True
      Case "f"
         cmdFleet = True
   End Select
   If KeyAscii = 13 Then cmdOK = True
End Sub

Sub Form_Unload (Cancel As Integer)
  Ans = 0
End Sub

Sub lstShip_DblClick ()
   cmdOK = True
End Sub

Sub lstShip_KeyPress (KeyAscii As Integer)
   If KeyAscii = 13 Then cmdOK = True
End Sub

' Sub PickAllS - Pick All S
Sub PickAllS ()
    ' no action




































































































End Sub

' Sub LoadSh - Load Sh
Sub LoadSh ()

   c = giGa1092(Ans)
   d = giGa10A8(Ans)
   i3 = 0
   For i4 = 1 To giG1D70
      If giGa1092(i4) = c And giGa10A8(i4) = d And giGa10BE(i4) = gi10EA Then
         ReadUnitRec giGa10EC(i4)
         If guGaE12.Bays > 0 Or guGaE12.TorpNo > 0 Then
            i3 = i3 + 1
            i5 = i4
         End If
      End If
   Next i4
   Ans = 0
   If i3 = 0 Then
      frmPickShip.Hide
      Sig 1
   End If
   If i3 = 1 Then
      Ans = i5
      frmPickShip.Hide
   End If
   If i3 > 1 Then
      i3 = 0
      For i4 = 1 To giG1D70
         If giGa1092(i4) = c Then
            If giGa10A8(i4) = d Then
               If giGa10BE(i4) = gi10EA Then
                  ReadUnitRec giGa10EC(i4)
                  If guGaE12.Bays > 0 Or guGaE12.TorpNo > 0 Then
                     i3 = i3 + 1
                     y(i3 - 1) = i4
                     b$ = guGaE12.Nm + " (" + Str(i4) + " ) " + ZFmt(Str(giGa10D4(i4)))
                     lstShip.AddItem b$
                  End If
               End If
            End If
         End If
      Next i4
   End If
End Sub

' Sub PickClo - Pick Clo
Sub PickClo ()

   c = guDA4.XPosn
   d = guDA4.YPosn
   i3 = 0
   For i4 = 1 To giG1D70
      If giGa1092(i4) = c Then
         If giGa10A8(i4) = d And giGa10BE(i4) > 0 Then
            If i4 <> giGa1118 Then
               i3 = i3 + 1
               i5 = i4
            End If
         End If
      End If
   Next i4
   Ans = 0
   If i3 = 0 Then
      frmPickShip.Hide
      Sig 1
   End If
   If i3 = 1 Then
      Ans = i5
      frmPickShip.Hide
   End If
   If i3 > 1 Then
      i3 = 0
      For i4 = 1 To giG1D70
         If giGa1092(i4) = c Then
            If giGa10A8(i4) = d Then
               If giGa10BE(i4) > 0 Then
                  If giGa10BE(i4) = gi10EA Then
                     If i4 <> giGa1118 Then
                        i3 = i3 + 1
                        y(i3 - 1) = i4
                        ReadUnitRec giGa10EC(i4)
                        b$ = Str(giGa10BE(i4)) + " : " + guGaE12.Nm + " (" + Str(i4) + " ) " + ZFmt(Str(giGa10D4(i4)))
                        lstShip.AddItem b$
                     End If
                  Else
                     i6 = 0
                     i3 = i3 + 1
                     y(i3 - 1) = i4
                     For i7 = 1 To giGa11DE
                        If guGaF50(i7).ID = i4 Then
                           b$ = Str(giGa10BE(i4)) + " : " + guGaF50(i7).Nm + "[" + Str(i4) + " ] " + ZFmt(Str(giGa10D4(i4)))
                           i6 = i7
                        End If
                     Next i7
                     If i6 = 0 Then
                        b$ = Str(giGa10BE(i4)) + " : " + Tribe(giGa10BE(i4), 1) + "[" + Str(i4) + " ]" + ZFmt(Str(giGa10D4(i4)))
                     End If
                     lstShip.AddItem b$
                  End If
               End If
            End If
         End If
      Next i4
   End If
End Sub

' Sub PickEn - Pick En
Sub PickEn ()


  c = 0
  For d = 1 To giG1D70
      If giGa1092(d) = giGa104C(giGa111A) Then
         If giGa10A8(d) = giGa1062(giGa111A) Then
            If giGa10BE(d) = gi10EA Then
               c = c + 1
               i3 = d
            End If
         End If
      End If
   Next d
   If c = 0 Then
      Sig 1
      Ans = 0
      frmPickShip.Hide
   End If
   If giGa1118 > 0 Then
      If giGa10EC(giGa1118) > 0 Then
         ErrGhost giGa10EC(giGa1118)
         UpdSbaseDat2 giGa1118
      End If
   End If
   If c = 1 Then
      giGa1118 = i3
      WShowShip
      WDrawSh
      ShowOrbitLs
      Ans = 1
      frmPickShip.Hide
   End If
   If c > 1 Then
      c = 0
      For d = 1 To giG1D70
         If giGa1092(d) = giGa104C(giGa111A) Then
            If giGa10A8(d) = giGa1062(giGa111A) Then
               If giGa10BE(d) = gi10EA Then
                  c = c + 1
                  y(c - 1) = d
                  giGa1118 = d
                  ReadSurf giGa10EC(giGa1118)
                  PrefReadData giGa1118
                  b$ = guDA4.Nm + " (" + Str(d) + " )"
                  lstShip.AddItem b$
               End If
            End If
         End If
      Next d
   End If
End Sub

' Sub PickF - Pick F
Sub PickF ()


   c = giGa1092(Ans)
   d = giGa10A8(Ans)
   i3 = 0
   For i4 = 1 To giG1D70
      If giGa1092(i4) = c And giGa10A8(i4) = d And giGa10BE(i4) = gi10EA Then
         i3 = i3 + 1
         i5 = i4
      End If
   Next i4
   Ans = 0
   If i3 = 0 Then
      frmPickShip.Hide
      Sig 1
   End If
   If i3 = 1 Then
      Ans = i5
      frmPickShip.Hide
   End If
   If i3 > 1 Then
      i3 = 0
      For i4 = 1 To giG1D70
         If giGa1092(i4) = c Then
            If giGa10A8(i4) = d Then
               If giGa10BE(i4) = gi10EA Then
                  ReadUnitRec giGa10EC(i4)
                  i3 = i3 + 1
                  y(i3 - 1) = i4
                  b$ = guGaE12.Nm + " (" + Str(i4) + " ) " + ZFmt(Str(giGa10D4(i4)))
                  lstShip.AddItem b$
               End If
            End If
         End If
      Next i4
   End If
End Sub

' Sub PickMy - Pick My
Sub PickMy ()
   c = guDA4.XPosn
   d = guDA4.YPosn
   i3 = 0
   For i4 = 1 To giG1D70
      If giGa1092(i4) = c And giGa10A8(i4) = d And giGa10BE(i4) > 0 Then
         If i4 <> giGa1118 Then
            i3 = i3 + 1
            i5 = i4
         End If
      End If
   Next i4
   Ans = 0
   If i3 = 0 Then
      frmPickShip.Hide
      Sig 1
   End If
   If i3 = 1 Then
      If giGa10BE(i5) = gi10EA Then
         ReadUnitRec giGa10EC(i5)
         b$ = guGaE12.Nm
      Else
         i6 = 0
         For i7 = 1 To giGa11DE
            If guGaF50(i7).ID = i5 Then
               b$ = guGaF50(i7).Nm
               i6 = i7
            End If
         Next i7
         If i6 = 0 Then
            b$ = Tribe(giGa10BE(i5), 1) + "[" + Str(i5) + " ]"
         End If
      End If
      MsgTxt = b$
      Ans = i5
      frmPickShip.Hide
   End If
   If i3 > 1 Then
      i3 = 0
      For i4 = 1 To giG1D70
         If giGa1092(i4) = c Then
            If giGa10A8(i4) = d Then
               If giGa10BE(i4) > 0 Then
                  If giGa10BE(i4) = gi10EA Then
                     If i4 <> giGa1118 Then
                        i3 = i3 + 1
                        y(i3 - 1) = i4
                        ReadUnitRec giGa10EC(i4)
                        b$ = Str(giGa10BE(i4)) + " : " + guGaE12.Nm + " (" + Str(i4) + " ) " + ZFmt(Str(giGa10D4(i4)))
                        lstShip.AddItem b$
                     End If
                  Else
                     i6 = 0
                     i3 = i3 + 1
                     y(i3 - 1) = i4
                     For i7 = 1 To giGa11DE
                        If guGaF50(i7).ID = i4 Then
                           b$ = Str(giGa10BE(i4)) + " : " + guGaF50(i7).Nm + "[" + Str(i4) + " ] " + ZFmt(Str(giGa10D4(i4)))
                           i6 = i7
                        End If
                     Next i7
                     If i6 = 0 Then
                        b$ = Str(giGa10BE(i4)) + " : " + Tribe(giGa10BE(i4), 1) + "[" + Str(i4) + " ]" + ZFmt(Str(giGa10D4(i4)))
                     End If
                     lstShip.AddItem b$
                  End If
               End If
            End If
         End If
      Next i4
   End If
End Sub

' Sub PickP - Pick P
Sub PickP ()

   If x = 3 Then
      c = guDA4.XDis + guDA4.XPosn
      d = guDA4.YDis + guDA4.YPosn
   End If
   If x = 2 Then
      c = giGa104C(giGa111A) + glGa1128
      d = giGa1062(giGa111A) + glGa112C
   End If
   If x = 7 Then
      c = guDA4.XPosn
      d = guDA4.YPosn
   End If
   i3 = 0
   For i4 = 1 To giG1D70
      If giGa1092(i4) = c Then
         If giGa10A8(i4) = d And giGa10BE(i4) > 0 Then
            i3 = i3 + 1
            i5 = i4
         End If
      End If
   Next i4
   Ans = 0
   If i3 = 0 Then
      frmPickShip.Hide
      Sig 1
   End If
   If i3 = 1 Then
      Ans = i5
      frmPickShip.Hide
   End If
   If i3 > 1 Then
      i3 = 0
      For i4 = 1 To giG1D70
         If giGa1092(i4) = c Then
            If giGa10A8(i4) = d Then
               If giGa10BE(i4) > 0 Then
                  If giGa10BE(i4) = gi10EA Then
                     i3 = i3 + 1
                     y(i3 - 1) = i4
                     ReadUnitRec giGa10EC(i4)
                     b$ = Str(giGa10BE(i4)) + " : " + guGaE12.Nm + " (" + Str(i4) + " ) " + ZFmt(Str(giGa10D4(i4)))
                     lstShip.AddItem b$
                  Else
                     i6 = 0
                     i3 = i3 + 1
                     y(i3 - 1) = i4
                     For i7 = 1 To giGa11DE
                        If guGaF50(i7).ID = i4 Then
                           b$ = Str(giGa10BE(i4)) + " : " + guGaF50(i7).Nm + "[" + Str(i4) + " ] " + ZFmt(Str(giGa10D4(i4)))
                           i6 = i7
                        End If
                     Next i7
                     If i6 = 0 Then
                        b$ = Str(giGa10BE(i4)) + " : " + Tribe(giGa10BE(i4), 1) + "[" + Str(i4) + " ]" + ZFmt(Str(giGa10D4(i4)))
                     End If
                     lstShip.AddItem b$
                  End If
               End If
            End If
         End If
      Next i4
   End If
End Sub

' Sub PickS - Pick S
Sub PickS ()

   c = giGa1092(Ans)
   d = giGa10A8(Ans)
   i3 = 0
   For i4 = 1 To giG1D70
      If giGa1118 <> i4 And giGa1092(i4) = c And giGa10A8(i4) = d And giGa10BE(i4) = gi10EA Then
         i3 = i3 + 1
         i5 = i4
      End If
   Next i4
   Ans = 0
   If i3 = 0 Then
      frmPickShip.Hide
      Sig 1
   End If
   If i3 = 1 Then
      Ans = i5
      frmPickShip.Hide
   End If
   If i3 > 1 Then
      i3 = 0
      For i4 = 1 To giG1D70
         If giGa1092(i4) = c Then
            If giGa10A8(i4) = d Then
               If giGa10BE(i4) = gi10EA Then
                  i3 = i3 + 1
                  y(i3 - 1) = i4
                  ReadUnitRec giGa10EC(i4)
                  b$ = guGaE12.Nm + " (" + Str(i4) + " ) " + ZFmt(Str(giGa10D4(i4)))
                  lstShip.AddItem b$
               End If
            End If
         End If
      Next i4
   End If
End Sub

' Sub PickT - Pick T
Sub PickT ()

   c = guDA4.XDis + guDA4.XPosn
   d = guDA4.YDis + guDA4.YPosn
   i3 = 0
   For i4 = 1 To giG1D70
      If giGa1092(i4) = c And giGa10A8(i4) = d And giGa10BE(i4) = gi10EA Then
         i3 = i3 + 1
         i5 = i4
      End If
   Next i4
   Ans = 0
   If i3 = 0 Then
      frmPickShip.Hide
      Sig 1
   End If
   If i3 = 1 Then
      Ans = i5
      frmPickShip.Hide
   End If
   If i3 > 1 Then
      i3 = 0
      For i4 = 1 To giG1D70
         If giGa1092(i4) = c Then
            If giGa10A8(i4) = d Then
               If giGa10BE(i4) = gi10EA Then
                  i3 = i3 + 1
                  y(i3 - 1) = i4
                  ReadUnitRec giGa10EC(i4)
                  b$ = guGaE12.Nm + " (" + Str(i4) + " ) " + ZFmt(Str(giGa10D4(i4)))
                  lstShip.AddItem b$
               End If
            End If
         End If
      Next i4
   End If
End Sub

