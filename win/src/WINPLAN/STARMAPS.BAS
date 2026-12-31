' --------------------------------------------------------------------------
' STARMAPS.BAS - Starmap rendering, coordinate picking, sound config, and formatting
' --------------------------------------------------------------------------
DefInt A-Z
' Sub BufXorKey - Buf Xor Key
Sub BufXorKey (pArgS1 As String)
   iVal1 = Len(pArgS1$)
   For iVal2 = 1 To iVal1
      sTex2$ = Mid$(pArgS1$, iVal2, 1)
      iVal3 = Asc(sTex2$)
      iVal4 = 0
      Select Case iVal3
         Case 225
            iVal4 = 223
         Case 132
            iVal4 = 228
         Case 137
            iVal4 = 235
         Case 148
            iVal4 = 246
         Case 129
            iVal4 = 252
         Case 166
            iVal4 = 170
         Case 167
            iVal4 = 186
         Case 138
            iVal4 = 232
         Case 130
            iVal4 = 233
         Case 135
            iVal4 = 231
         Case 164
            iVal4 = 241
         Case 142
            iVal4 = 196
         Case 153
            iVal4 = 214
         Case 154
            iVal4 = 220
      End Select
      If iVal4 > 0 Then Mid$(pArgS1$, iVal2, 1) = Chr$(iVal4)
   Next iVal2
End Sub

' Sub ByteXorStr - Byte Xor Str
Sub ByteXorStr (pArgS1 As String)
   iVal1 = Len(pArgS1$)
   For iVal2 = 1 To iVal1
      sTex2$ = Mid$(pArgS1$, iVal2, 1)
      iVal3 = Asc(sTex2$)
      iVal4 = 0
      Select Case iVal3
         Case 223
            iVal4 = 225
         Case 228
            iVal4 = 132
         Case 235
            iVal4 = 137
         Case 246
            iVal4 = 148
         Case 252
            iVal4 = 129
         Case 170
            iVal4 = 166
         Case 186
            iVal4 = 167
         Case 232
            iVal4 = 138
         Case 233
            iVal4 = 130
         Case 231
            iVal4 = 135
         Case 241
            iVal4 = 164
         Case 196
            iVal4 = 142
         Case 214
            iVal4 = 153
         Case 220
            iVal4 = 154
      End Select
      If iVal4 > 0 Then Mid$(pArgS1$, iVal2, 1) = Chr$(iVal4)
   Next iVal2
End Sub

' Sub ChkCheat - Chk Cheat
Sub ChkCheat ()
    Dim iVal1 As Integer
    Dim iVal2 As Integer
    Dim iVal3 As Integer
    Dim iVal4 As Integer
    Dim iVal5 As Integer
    Dim iVal6 As Integer
    Dim iVal7 As Integer
    Dim iVal8 As Integer
    Dim qBuf1 As String * 3
    Dim qBuf2 As String * 20

   sTex1$ = frmRace.txtLINK.Text
   frmRace.txtLINK.Text = ""
   sTex2$ = Mid$(sTex1$, 1, 3)
   Select Case sTex2$
      Case "TIM"
         MsgBox sTex1$
      Case "NOT"
         PutShipRec
      Case "BOO"
         frmRace.cmdBack = True
      Case "SS1"
         iVal1 = Val(Trim$(Mid$(sTex1$, 4, 5)))
         iVal2 = Val(Trim$(Mid$(sTex1$, 9, 5)))
         iVal3 = Val(Trim$(Mid$(sTex1$, 14, 3)))
         iVal4 = Val(Trim$(Mid$(sTex1$, 17, 3)))
         iVal5 = Val(Trim$(Mid$(sTex1$, 20, 3)))
         iVal6 = Val(Trim$(Mid$(sTex1$, 23, 3)))
         iVal7 = Val(Trim$(Mid$(sTex1$, 26, 3)))
         iVal8 = Val(Trim$(Mid$(sTex1$, 29, 3)))
         qBuf1 = Mid$(sTex1$, 32, 3)
         qBuf2 = Mid$(sTex1$, 35, 20)
         If giGa10EC(giGa1118) > 0 Then
            ErrGhost giGa10EC(giGa1118)
            UpdSbaseDat2 (giGa1118)
         End If
         If Stat(10) <> 0 Then
            Unload frmWayPoint
            Stat(10) = 0
         End If
         If Stat(11) <> 0 Then
            Unload frmTask
            Stat(11) = 0
         End If
         iVal9 = giGa1118
         If iVal3 > 0 And iVal3 <= 500 Then
            If giGa10EC(iVal3) > 0 Then
               giGa1118 = iVal3
               ReadSurf giGa10EC(iVal3)
               PrefReadData iVal3
               guDA4.XDis = iVal1
               guDA4.YDis = iVal2
               giG134E(iVal3) = iVal1
               giG1364(iVal3) = iVal2
               guDA4.FCode = qBuf1
               guDA4.Warp = iVal7
               guDA4.Mission = iVal4
               guDA4.Enemy = iVal8
               guDA4.Intercp = iVal5
               guDA4.Tow = iVal6
               guDA4.Nm = qBuf2
               ErrGhost giGa10EC(iVal3)
               UpdSbaseDat2 iVal3
            End If
         End If
         giGa1118 = iVal9
         If giGa10EC(giGa1118) > 0 Then
            ReadSurf giGa10EC(giGa1118)
            PrefReadData giGa1118
            If Stat(5) = 1 Then
               WDrawSh
               ShowOrbitLs
               frmShip.lblEnemy.Caption = Tribe(guDA4.Enemy, 3)
               frmShip.lblMission.Caption = ShpMs(guDA4.Mission)
               frmShip.lblName.Caption = guDA4.Nm
               frmShip.lblFcode.Caption = guDA4.FCode
               frmShip.lblEnemy.Caption = Tribe(guDA4.Enemy, 3)
            End If
            If Stat(7) = 1 Then
               If frmChartPan.chkWayPoint.Value = True Then
                  gi1D92 = 1
               End If
            End If
            If Stat(8) = 1 Then
               frmVScan.cmdCheck = True
               frmShip.Show
            End If
            If Stat(24) = 1 Then frmFleet.cmdFill = True
         End If
   End Select
End Sub

' Sub GetBmpA - Get Bmp A
Sub GetBmpA (pArgI1 As Integer)
   If pArgI1 < 1 Or pArgI1 > 160 Then Exit Sub
    Dim lVal1 As Long
    Dim iVal5 As Integer
   iVal2 = FreeFile
   Open gsGa11F2 + "WPVCR.DLL" For Binary As #iVal2
       iVal3 = (pArgI1 - 1) * 4 + 1
       iVal4 = (pArgI1 - 1) * 2 + 650
       Get iVal2, iVal3, lVal1
       Get iVal2, iVal4, iVal5
       If lVal1 > 0 And iVal5 > 0 Then
          sTex1$ = String$(iVal5, 32)
          Get iVal2, lVal1, sTex1$
          iVal6 = FreeFile
          Open gsGa11F2 + "TEMP.BMP" For Binary As #iVal6
             Put #iVal6, 1, sTex1$
          Close #iVal6
       End If
    Close #iVal2
End Sub

' Sub GetBmpB - Get Bmp B
Sub GetBmpB (pArgI1 As Integer)
   If pArgI1 < 1 Or pArgI1 > 160 Then Exit Sub
    Dim lVal1 As Long
    Dim iVal5 As Integer
   iVal2 = FreeFile
   Open gsGa11F2 + "WPVCR.DLL" For Binary As #iVal2
       iVal3 = (pArgI1 - 1) * 4 + 1001
       iVal4 = (pArgI1 - 1) * 2 + 1650
       Get iVal2, iVal3, lVal1
       Get iVal2, iVal4, iVal5
       If lVal1 > 0 And iVal5 > 0 Then
          sTex1$ = String$(iVal5, 32)
          Get iVal2, lVal1, sTex1$
          iVal6 = FreeFile
          Open gsGa11F2 + "TEMP.BMP" For Binary As #iVal6
             Put #iVal6, 1, sTex1$
          Close #iVal6
       End If
    Close #iVal2
End Sub

' Sub MapBlue - Map Blue
Sub MapBlue ()

































   On Error GoTo L_3b5c
   gsG1B02 = "BlueMap 1"
    Dim lVa20 As Long
    Dim lVa21 As Long
    Dim lVa22 As Long
    Dim lVal7 As Long
    Dim lVal8 As Long
    Dim lVal6 As Long
    Dim lVal5 As Long
    Dim lVal4 As Long
    Dim lVal2 As Long
    Dim lVal3 As Long
    Dim lVal10 As Long
    Dim lVal9 As Long
    Dim lVal12 As Long
    Dim lVal11 As Long
    Dim lVal14 As Long
    Dim lVal13 As Long
    Dim lVal15 As Long
    Dim lVal16 As Long
    Dim lVal17 As Long
    Dim lVal18 As Long
    Dim lVa23 As Long
    Dim lVa24 As Long
    Dim lVal1 As Long
    Dim lVa19 As Long
   lVal1 = &HFFFFFE&
   frmChart.Cls
   lVal2 = frmChart.Height + 200
   lVal3 = frmChart.Width + 800
   lVal4 = glG12B2
   lVal5 = glG12B6
   lVal5 = lVal5 - ((lVal3 \ 2 - 1) \ lVal4) \ 4
   lVal6 = glG12B6
   lVal6 = lVal6 + ((lVal3 \ 2 - 1) \ lVal4) \ 4
   lVal7 = glG12BA
   lVal7 = lVal7 - ((lVal2 \ 2 - 1) \ lVal4) \ 4
   lVal8 = glG12BA
   lVal8 = lVal8 + ((lVal2 \ 2 - 1) \ lVal4) \ 4
   lVal9 = lVal3 \ 32
   lVal10 = lVal2 \ 32
   gsG1B02 = "Bluemap 1b"
   iVal1 = frmChart.hDC
   frmChartPan.ForeColor = QBColor(8)
   frmChart.ForeColor = QBColor(8)
   If frmChartPan.chkWayPoint.Value = True Then iVal2 = 1
   If frmChartPan.chkGrid.Value = True Then
      lVal11 = lVal7
      If lVal11 < 1000 Then lVal11 = 1000
      lVal12 = lVal8
      If lVal12 > 3000 Then lVal12 = 3000
      lVal13 = lVal5
      If lVal13 < 1000 Then lVal13 = 1000
      lVal14 = lVal6
      If lVal14 > 3000 Then lVal14 = 3000
      For lVal15 = 1000 To 3000 Step 100
         If lVal15 >= lVal13 Then
            If lVal15 <= lVal14 Then
               iVal3 = (glG12BA - lVal11) * lVal4 \ 4 + lVal10
               lVal16 = (lVal15 - glG12B6) * lVal4 \ 4 + lVal9
               iVal4 = (glG12BA - lVal12) * lVal4 \ 4 + lVal10
               frmChart.Line (lVal16, iVal3)-(lVal16, iVal4)
            End If
         End If
      Next lVal15
      gsG1B02 = "Bluemap 1c"
      For lVal15 = 1000 To 3000 Step 100
         If lVal15 >= lVal11 Then
            If lVal15 <= lVal12 Then
               iVal5 = (lVal13 - glG12B6) * lVal4 \ 4 + lVal9
               lVal17 = (glG12BA - lVal15) * lVal4 \ 4 + lVal10
               iVal6 = (lVal14 - glG12B6) * lVal4 \ 4 + lVal9
               frmChart.Line (iVal5, lVal17)-(iVal6, lVal17)
            End If
         End If
      Next lVal15
   End If
   gsG1B02 = "BlueMap 2"
   If frmChartPan.chkMine = True Then
      frmChart.ForeColor = QBColor(12)
      If giG1B0C = True Then
         frmChart.FillStyle = 7
      Else
         frmChart.FillStyle = 1
      End If
      iVal7 = 0
      For lVal15 = 1 To giG1D6E
         If Cnt13A(lVal15) > 0 Then
            If giG1320(lVal15) > 0 Then
               If giG12DE(lVal15) + Cnt13A(lVal15) > lVal5 Then
                  If giG12DE(lVal15) - Cnt13A(lVal15) < lVal6 Then
                     If giG12F4(lVal15) + Cnt13A(lVal15) > lVal7 Then
                        If giG12F4(lVal15) - Cnt13A(lVal15) < lVal8 Then
                           lVal16 = giG12DE(lVal15)
                           lVal16 = lVal16 - glG12B6
                           lVal16 = lVal16 * lVal4 \ 4 + lVal9
                           lVal17 = glG12BA
                           lVal17 = lVal17 - giG12F4(lVal15)
                           lVal17 = lVal17 * lVal4 \ 4 + lVal10
                           lVal18 = Cnt13A(lVal15)
                           lVal18 = lVal18 * lVal4 \ 4
                           iVal8 = 10
                           If giG1320(lVal15) <> gi10EA Then iVal8 = 12
                           If giG1320(lVal15) = 12 Then iVal8 = 13
                           If iVal7 <> iVal8 Then
                              frmChart.ForeColor = QBColor(iVal8)
                              frmChart.FillColor = QBColor(iVal8)
                              iVal7 = iVal8
                           End If
                           iVal9 = ellipse(iVal1, lVal16 - lVal18, lVal17 - lVal18, lVal16 + lVal18, lVal17 + lVal18)
                           If lVal4 >= 8 Then
                              sTex1$ = ""
                              If giG1320(lVal15) < 12 And giG1320(lVal15) <> gi10EA Then
                                 sTex1$ = Tribe(giG1320(lVal15), 3)
                              Else
                                 If giG1320(lVal15) = 12 Then
                                    sTex1$ = "Web Mines"
                                 End If
                              End If
                              If giG1320(lVal15) = gi10EA Or (gi10EA = 7 And giG1320(lVal15) = 12) Then
                                 sTex1$ = "Fcode: " + gqG1338(lVal15)
                              End If
                              If Len(sTex1$) > 0 Then iVal9 = TextOut(iVal1, lVal16 - 30, lVal17 + 40, sTex1$, Len(sTex1$))
                           End If
                        End If
                     End If
                  End If
               End If
            End If
         End If
      Next lVal15
   End If
   iVal7 = 0
   frmChart.FillStyle = 1
   gsG1B02 = "BlueMap 3"
   If frmChartPan.chkION = True Then
      frmChart.ForeColor = QBColor(14)
      If giG1B0C = True Then
         frmChart.FillStyle = 7
      End If
      frmChart.FillColor = QBColor(6)
      For lVal15 = 1 To giG1D6C
         If giG13BC(lVal15) > 0 Then
            If giG137A(lVal15) + giG13A6(lVal15) > lVal5 Then
               If giG137A(lVal15) - giG13A6(lVal15) < lVal6 Then
                  If giG1390(lVal15) + giG13A6(lVal15) > lVal7 Then
                     If giG1390(lVal15) - giG13A6(lVal15) < lVal8 Then
                        lVal16 = (giG137A(lVal15) - glG12B6)
                        lVal16 = lVal16 * lVal4 \ 4 + lVal9
                        lVal17 = (glG12BA - giG1390(lVal15))
                        lVal17 = lVal17 * lVal4 \ 4 + lVal10
                        lVal18 = giG13A6(lVal15)
                        lVal18 = lVal18 * lVal4 \ 4
                        iVal9 = ellipse(iVal1, lVal16 - lVal18, lVal17 - lVal18, lVal16 + lVal18, lVal17 + lVal18)
                        lVal18 = lVal18 - lVal18
                        iVal9 = ellipse(iVal1, lVal16 - lVal18, lVal17 - lVal18, lVal16 + lVal18, lVal17 + lVal18)
                        If iVal2 = 1 Then
                          frmChart.Line (lVal16, lVal17)-(lVal16 + giG13FE(lVal15) * lVal4 \ 4, lVal17 - giG1414(lVal15) * lVal4 \ 4), QBColor(14)
                        End If
                        If lVal4 >= 8 Then
                           iVal10 = lVal15
                           sTex1$ = "V=" + Str(giG13BC(lVal15)) + " " + StormName(iVal10)
                           iVal9 = TextOut(frmChart.hDC, lVal16 - 10, lVal17, sTex1$, Len(sTex1$))
                        End If
                     End If
                  End If
               End If
            End If
         End If
      Next lVal15
   End If
   frmChart.FillStyle = 1
   gsG1B02 = "BlueMap 4"
   frmChart.ForeColor = QBColor(14)
   iVal7 = 14
   For lVal15 = 1 To 5
      If giG16E0(lVal15) > 0 Then
         lVal16 = (giG16E0(lVal15) - glG12B6)
         lVal16 = lVal16 * lVal4 \ 4 + lVal9
         lVal17 = (glG12BA - giG16F6(lVal15))
         lVal17 = lVal17 * lVal4 \ 4 + lVal10
         lVal18 = 350 * lVal4 \ 4
         frmChart.ForeColor = QBColor(14)
         iVal9 = ellipse(iVal1, lVal16 - lVal18, lVal17 - lVal18, lVal16 + lVal18, lVal17 + lVal18)
         frmChart.ForeColor = QBColor(6)
         lVal18 = 340 * lVal4 \ 4
         iVal9 = ellipse(iVal1, lVal16 - lVal18, lVal17 - lVal18, lVal16 + lVal18, lVal17 + lVal18)
         lVal18 = 360 * lVal4 \ 4
         iVal9 = ellipse(iVal1, lVal16 - lVal18, lVal17 - lVal18, lVal16 + lVal18, lVal17 + lVal18)
         frmChart.Line (lVal16 - 10, lVal17)-(lVal16 + 10, lVal17), QBColor(14)
         frmChart.Line (lVal16, lVal17 - 10)-(lVal16, lVal17 + 10), QBColor(14)
      End If
   Next lVal15
   gsG1B02 = "BlueMap 7"
   If frmChartPan.chkBoom = True Then
      frmChart.ForeColor = QBColor(4)
      For lVal15 = 1 To giG1D74
         If giG142A(lVal15) > 0 Then
            If giG142A(lVal15) > lVal5 And giG142A(lVal15) < lVal6 Then
               If giG1440(lVal15) > lVal7 And giG1440(lVal15) < lVal8 Then
                  lVal16 = (giG142A(lVal15) - glG12B6)
                  lVal16 = lVal16 * lVal4 \ 4 + lVal9
                  lVal17 = (glG12BA - giG1440(lVal15))
                  lVal17 = lVal17 * lVal4 \ 4 + lVal10
                  lVal18 = 5 * lVal4 \ 4 + 2
                  frmChart.Line (lVal16 - lVal18, lVal17)-(lVal16 + lVal18, lVal17)
                  frmChart.Line (lVal16, lVal17 - lVal18)-(lVal16, lVal17 + lVal18)
                  frmChart.Line (lVal16 - lVal18, lVal17 + lVal18)-(lVal16 + lVal18, lVal17 - lVal18)
                  frmChart.Line (lVal16 + lVal18, lVal17 + lVal18)-(lVal16 - lVal18, lVal17 - lVal18)
               End If
            End If
         End If
      Next lVal15
   End If
   iVal7 = 0
   gsG1B02 = "BlueMap 8"
   For lVal15 = 1 To ObjN
      If Objs(lVal15).ObjTyp > 0 Then
         If Objs(lVal15).X > lVal5 And Objs(lVal15).X < lVal6 Then
            If Objs(lVal15).Y > lVal7 And Objs(lVal15).Y < lVal8 Then
               lVal16 = Objs(lVal15).X
               lVal16 = lVal16 - glG12B6
               lVal16 = lVal16 * lVal4 \ 4 + lVal9
               lVal17 = glG12BA
               lVal17 = lVal17 - Objs(lVal15).Y
               lVal17 = lVal17 * lVal4 \ 4 + lVal10
               lVal18 = 3 * lVal4 \ 4 + 4
               iVal8 = Objs(lVal15).ObjTyp
               If iVal8 > 15 Or iVal8 < 0 Then iVal8 = 15
               If iVal7 <> iVal8 Then
                  iVal7 = iVal8
                  frmChart.ForeColor = QBColor(iVal8)
               End If
               frmChart.Line (lVal16 - lVal18, lVal17)-(lVal16 + lVal18, lVal17)
               frmChart.Line (lVal16, lVal17 - lVal18)-(lVal16, lVal17 + lVal18)
               frmChart.Line (lVal16 - lVal18, lVal17 + lVal18)-(lVal16 + lVal18, lVal17 - lVal18)
               frmChart.Line (lVal16 + lVal18, lVal17 + lVal18)-(lVal16 - lVal18, lVal17 - lVal18)
               frmChart.Line (lVal16 + lVal18, lVal17 + lVal18)-(lVal16 - lVal18, lVal17 - lVal18), , B
               If iVal2 = 1 Then
                  frmChart.Line (lVal16, lVal17)-(lVal16 + giGa1020(lVal15) * lVal4 \ 4, lVal17 - giGa1036(lVal15) * lVal4 \ 4), QBColor(12)
               End If
               If Objs(lVal15).Mark > 3000 Then Objs(lVal15).Mark = 3000
               If Objs(lVal15).Mark > 4 Then
                  lVal18 = Objs(lVal15).Mark * lVal4 \ 4
                  iVal9 = ellipse(iVal1, lVal16 - lVal18, lVal17 - lVal18, lVal16 + lVal18, lVal17 + lVal18)
               End If
               If lVal4 >= 8 Then
                  sTex1$ = "(" + Str$(lVal15) + " ) " + Objs(lVal15).Nm
                  iVal9 = TextOut(iVal1, lVal16 - 10, lVal17, sTex1$, Len(sTex1$))
               End If
            End If
         End If
      End If
   Next lVal15
   gsG1B02 = "BlueMap 10X"
   iVal11 = frmChartPan.chkHYP.Value
   lVal18 = lVal4 + 2
   frmChart.ForeColor = QBColor(8)
   frmChart.FontSize = lVal4 / 2 + 10
   iVal7 = 0
   iVal12 = 0
   iVal13 = 1
   frmChart.FillStyle = 1
   For lVal15 = 1 To 500
      If giGa104C(lVal15) > lVal5 And giGa104C(lVal15) < lVal6 Then
         If giGa1062(lVal15) > lVal7 And giGa1062(lVal15) < lVal8 Then
            lVal16 = (giGa104C(lVal15) - glG12B6)
            lVal16 = lVal16 * lVal4 \ 4 + lVal9
            lVal17 = (glG12BA - giGa1062(lVal15))
            lVal17 = lVal17 * lVal4 \ 4 + lVal10
            If Mid$(gqG170E, lVal15, 1) = "X" Then
               frmChart.ForeColor = QBColor(6)
               iVal7 = 6
               iVa14 = lVal18 + 3
               frmChart.Line (lVal16 - iVa14, lVal17 - iVa14)-(lVal16 + iVa14, lVal17 + iVa14), , B
            End If
            If giGa1078(lVal15) = gi10EA Then
               iVal8 = 1
               iVa15 = 10
            Else
               iVal8 = 7
               iVa15 = 7
            End If
            If iVal13 = 1 And giG1B42(lVal15) > 0 Then
               iVal13 = 0
               frmChart.FillStyle = 0
            End If
            If iVal13 = 0 And giG1B42(lVal15) = 0 Then
               iVal13 = 1
               frmChart.FillStyle = 1
            End If
            If iVal12 <> giG1B42(lVal15) Then
               frmChart.FillColor = QBColor(giG1B42(lVal15))
               iVal12 = giG1B42(lVal15)
            End If
            If iVal7 <> iVal8 Then
               frmChart.ForeColor = QBColor(iVal8)
               iVal7 = iVal8
            End If
            iVa14 = lVal18
            iVal9 = ellipse(iVal1, lVal16 - iVa14, lVal17 - iVa14, lVal16 + iVa14, lVal17 + iVa14)
            If iVal13 = 0 Then
               frmChart.FillStyle = 1
               iVal13 = 1
            End If
            If giGa1078(lVal15) = gi10EA Then
               frmChart.ForeColor = QBColor(15)
               iVal7 = 15
               iVa14 = lVal18 - 2
               iVal9 = ellipse(iVal1, lVal16 - iVa14, lVal17 - iVa14, lVal16 + iVa14, lVal17 + iVa14)
            End If
            lVa19 = SetPixel(iVal1, (lVal16), (lVal17), lVal1)
            If iVal8 = 1 Then
               frmChart.FillStyle = 1
               iVal13 = 1
               iVa14 = lVal18 - 2
               iVal9 = ellipse(iVal1, lVal16 - iVa14, lVal17 - iVa14, lVal16 + iVa14, lVal17 + iVa14)
               frmChart.ForeColor = QBColor(iVal8)
               iVal7 = iVal8
               iVa14 = lVal18 - 3
               iVal9 = ellipse(iVal1, lVal16 - iVa14, lVal17 - iVa14, lVal16 + iVa14, lVal17 + iVa14)
            End If
            If giGa1146(lVal15) > 0 Then
               frmChart.FillStyle = 1
               iVal13 = 1
               frmChart.ForeColor = QBColor(11)
               iVal7 = 11
               iVa14 = lVal18 + lVal4 - 1
               iVal9 = ellipse(iVal1, lVal16 - iVa14, lVal17 - iVa14, lVal16 + iVa14, lVal17 + iVa14)
               frmChart.Line (lVal16 - lVal18, lVal17 + lVal18)-(lVal16, lVal17), , BF
            End If
            If lVal4 >= 8 Then
               iVal10 = lVal15
               sTex1$ = Str(lVal15) + "  " + SClip(iVal10)
               frmChart.ForeColor = QBColor(iVa15)
               iVal7 = iVa15
               iVal9 = TextOut(iVal1, lVal16, lVal17, sTex1$, Len(sTex1$))
               iVa16 = Asc(Mid$(gqG1904, lVal15, 1))
               If iVa16 > 0 Then
                  Select Case iVa16
                     Case 1
                        sTex1$ = "Humanoid"
                     Case 2
                        sTex1$ = "Bovinoid"
                     Case 3
                        sTex1$ = "Reptilian"
                     Case 4
                        sTex1$ = "Avian"
                     Case 5
                        sTex1$ = "Amorphous"
                     Case 6
                        sTex1$ = "Insectoid"
                     Case 7
                        sTex1$ = "Amphibian"
                     Case 8
                        sTex1$ = "Ghipsoldal"
                     Case 9
                        sTex1$ = "Siliconoid"
                  End Select
                  frmChart.ForeColor = QBColor(9)
                  iVal9 = TextOut(frmChart.hDC, lVal16 + 20, lVal17 - 20, sTex1$, Len(sTex1$))
               End If
            End If
            If giGa1078(lVal15) = gi10EA Then
               If giG14DE > 0 And giG14DE < 9 Then
                  frmChart.ForeColor = QBColor(9)
                  iVal7 = 9
                  For iVa17 = 1 To 7
                     If glG14C8(iVa17) > 0 Then
                        If glG14B2(lVal15) >= glG14C8(iVa17) Then
                           iVa14 = lVal18 + iVa17 * 2 + lVal4
                           iVal9 = ellipse(iVal1, lVal16 - iVa14, lVal17 - iVa14, lVal16 + iVa14, lVal17 + iVa14)
                        End If
                     End If
                  Next iVa17
               End If
            End If
         End If
      End If
   Next lVal15
   gsG1B02 = "BlueMap 9"
   iVal7 = 0
   For lVal15 = 1 To giG1D70
      If giGa10BE(lVal15) > 0 Then
         If giGa1092(lVal15) > lVal5 And giGa1092(lVal15) < lVal6 Then
            If giGa10A8(lVal15) > lVal7 And giGa10A8(lVal15) < lVal8 Then
               lVal16 = giGa1092(lVal15)
               lVal16 = lVal16 - glG12B6
               lVal16 = lVal16 * lVal4 \ 4 + lVal9
               lVal17 = glG12BA
               lVal17 = lVal17 - giGa10A8(lVal15)
               lVal17 = lVal17 * lVal4 \ 4 + lVal10
               If giGa10BE(lVal15) = gi10EA Then
                  iVal8 = giG1B14(gi10EA)
                  If iVal8 <> iVal7 Then
                     frmChart.ForeColor = QBColor(iVal8)
                     iVal7 = iVal8
                  End If
                  frmChart.Line (lVal16 - lVal18, lVal17)-(lVal16 + lVal18, lVal17)
                  frmChart.Line (lVal16, lVal17 - lVal18)-(lVal16, lVal17 + lVal18)
                  If iVal2 = 1 Then
                     If giG134E(lVal15) <> 0 Or giG1364(lVal15) <> 0 Then
                        lVa20 = giG134E(lVal15)
                        lVa20 = (lVa20 + .5) * lVal4 \ 4
                        lVa21 = giG1364(lVal15)
                        lVa21 = (lVa21 + .5) * lVal4 \ 4
                        frmChart.Line (lVal16, lVal17)-(lVal16 + lVa20, lVal17 - lVa21)
                     End If
                  End If
                  If iVal11 = True Then
                     If giGa10EC(lVal15) > 0 Then
                        If lVal15 = giGa1118 Then
                           guGaE12 = guDA4
                        Else
                           ReadUnitRec giGa10EC(lVal15)
                        End If
                        If guGaE12.FCode = "HYP" Then
                           lVa20 = guGaE12.XDis
                           lVa21 = guGaE12.YDis
                           lVa22 = Sqr(lVa20 ^ 2 + lVa21 ^ 2)
                           If lVa22 > 20 Then
                              fVa1! = 350 / lVa22
                              lVa20 = lVa20 * fVa1!
                              lVa21 = lVa21 * fVa1!
                              lVa23 = lVa20
                              lVa24 = lVa21
                              iVa18 = 200
                              iVa19 = 0
                              For iVa20 = 1 To 500
                                 lVa20 = giGa1092(lVal15) + lVa23
                                 lVa20 = lVa20 - giGa104C(iVa20)
                                 lVa21 = giGa10A8(lVal15) + lVa24
                                 lVa21 = lVa21 - giGa1062(iVa20)
                                 lVa22 = lVa20 * lVa20 + lVa21 * lVa21
                                 If lVa22 < iVa18 Then
                                    iVa19 = iVa20
                                    iVa18 = lVa22
                                 End If
                              Next iVa20
                              If iVa19 > 0 Then
                                lVa23 = giGa104C(iVa19)
                                lVa23 = lVa23 - guGaE12.XPosn
                                lVa24 = giGa1062(iVa19)
                                lVa24 = lVa24 - guGaE12.YPosn
                              End If
                              frmChart.Line (lVal16, lVal17)-(lVal16 + lVa23 * lVal4 \ 4, lVal17 - lVa24 * lVal4 \ 4), QBColor(15)
                           End If
                        End If
                     End If
                  End If
               Else
                  iVal8 = giG1B14(giGa10BE(lVal15))
                  If iVal8 <> iVal7 Then
                     frmChart.ForeColor = QBColor(iVal8)
                     iVal7 = iVal8
                  End If
                  frmChart.Line (lVal16 - lVal18 - 2, lVal17)-(lVal16 + lVal18 + 2, lVal17)
                  frmChart.Line (lVal16, lVal17 - lVal18 - 2)-(lVal16, lVal17 + lVal18 + 2)
                  If iVal2 = 1 Then
                     If giG134E(lVal15) <> 0 Or giG1364(lVal15) <> 0 Then
                        lVa20 = giG134E(lVal15)
                        lVa20 = lVa20 * lVal4 \ 4
                        lVa21 = giG1364(lVal15)
                        lVa21 = lVa21 * lVal4 \ 4
                        frmChart.Line (lVal16, lVal17)-(lVal16 + lVa20, lVal17 - lVa21)
                     End If
                  End If
               End If
               iVa21 = 0
               iVa22 = 0
               For lVal2 = 1 To 500
                  lVa20 = giGa1092(lVal15)
                  lVa20 = lVa20 - giGa104C(lVal2)
                  If lVa20 = 0 Then
                     lVa21 = giGa10A8(lVal15)
                     lVa21 = lVa21 - giGa1062(lVal2)
                     If lVa21 = 0 Then
                        If giGa10BE(lVal15) = gi10EA Then
                           iVa21 = 1
                        Else
                           iVa22 = 1
                        End If
                     End If
                  End If
               Next lVal2
               iVal8 = giG1B14(giGa10BE(lVal15))
               If iVal8 <> iVal7 Then
                  frmChart.ForeColor = QBColor(iVal8)
                  iVal7 = iVal8
               End If
               If iVa21 = 1 Then
                  iVa14 = lVal18 + lVal4
                  iVal9 = ellipse(iVal1, lVal16 - iVa14, lVal17 - iVa14, lVal16 + iVa14, lVal17 + iVa14)
               End If
               If iVa22 = 1 Then
                  iVa14 = lVal18 + lVal4 + 1
                  iVal9 = ellipse(iVal1, lVal16 - iVa14, lVal17 - iVa14, lVal16 + iVa14, lVal17 + iVa14)
               End If
            End If
         End If
      End If
   Next lVal15
   iVa23 = 0
   If glG1694 > 0 Then
      If glG1694 > lVal5 Then
         If glG1694 < lVal6 Then
            If glG1698 > lVal7 Then
               If glG1698 < lVal8 Then
                  lVal16 = (glG1694 - glG12B6)
                  lVal16 = lVal16 * lVal4 \ 4 + lVal9
                  lVal17 = (glG12BA - glG1698)
                  lVal17 = lVal17 * lVal4 \ 4 + lVal10
                  lVal18 = 3 * lVal4 \ 4 + 2
                  iVal8 = 1
                  frmChart.Line (lVal16 - lVal18, lVal17)-(lVal16 + lVal18, lVal17), QBColor(iVal8)
                  frmChart.Line (lVal16, lVal17 - lVal18)-(lVal16, lVal17 + lVal18), QBColor(iVal8)
                  iVa23 = lVal16
                  iVa24 = lVal17
               End If
            End If
         End If
      End If
   End If
   gsG1B02 = "BlueMap 5"
   iVa25 = 0
   If glG169C > 0 Then
      If glG169C > lVal5 Then
         If glG169C < lVal6 Then
            If glG16A0 > lVal7 Then
               If glG16A0 < lVal8 Then
                  iVa26 = 1
                  lVal16 = (glG169C - glG12B6)
                  lVal16 = lVal16 * lVal4 \ 4 + lVal9
                  lVal17 = (glG12BA - glG16A0)
                  lVal17 = lVal17 * lVal4 \ 4 + lVal10
                  lVal18 = 3 * lVal4 \ 4 + 2
                  iVal8 = 2
                  frmChart.Line (lVal16 - lVal18, lVal17)-(lVal16 + lVal18, lVal17), QBColor(iVal8)
                  frmChart.Line (lVal16, lVal17 - lVal18)-(lVal16, lVal17 + lVal18), QBColor(iVal8)
                  iVa25 = lVal16
                  iVa27 = lVal17
               End If
            End If
         End If
      End If
   End If
   gsG1B02 = "BlueMap 6"
   If iVa25 <> 0 And iVa23 <> 0 Then
      frmChart.Line (iVa25, iVa27)-(iVa23, iVa24), QBColor(3)
      lVa20 = glG1694 - glG169C
      lVa21 = glG1698 - glG16A0
      lVa22 = Sqr(lVa20 ^ 2 + lVa21 ^ 2)
      frmChartPan.lblDist = Str$(lVa22)
   End If
   gsG1B02 = "BlueMap 11"
   giG16BE = 1
   lVal16 = glG12B6
   lVal17 = glG12BA
   If lVal16 > 3100 Then lVal16 = 3100
   If lVal17 > 3100 Then lVal17 = 3100
   If lVal16 < 900 Then lVal16 = 900
   If lVal17 < 900 Then lVal17 = 900
   frmChart.scrX.Value = lVal16
   frmChart.scrY.Value = lVal17
   giG16BE = 0
   Exit Sub

L_3b5c:
Resume Next
End Sub

' Sub MapBx - Map Bx
Sub MapBx (pArg4 As Integer)









   On Error GoTo L_5c46
   gsG1B02 = "BlueX 1"
    Dim lVal8 As Long
    Dim lVal6 As Long
    Dim lVal7 As Long
    Dim lVal10 As Long
    Dim lVal11 As Long
    Dim lVal1 As Long
    Dim lVal9 As Long
    Dim lVal4 As Long
    Dim lVal5 As Long
    Dim lVal2 As Long
    Dim lVal3 As Long
   lVal1 = glG12B2
   lVal2 = frmChart.Height + 200
   lVal3 = frmChart.Width + 800
   lVal4 = lVal3 \ 32
   lVal5 = lVal2 \ 32
   If Cx < 0 Then Cx = 0
   If Cx > 4000 Then Cx = 4000
   If Cy < 0 Then Cy = 0
   If Cy > 4000 Then Cy = 4000
   If glG12B6 < 0 Then glG12B6 = 0
   If glG12B6 > 4000 Then glG12B6 = 4000
   If glG12BA > 4000 Then glG12BA = 4000
   If glG12BA < 0 Then glG12BA = 0
   iVal1 = (Cx - glG12B6) * lVal1 \ 4 + lVal4
   iVal2 = (glG12BA - Cy) * lVal1 \ 4 + lVal5
   iVal3 = 20 * glG12B2 \ 4
   gsG1B02 = "BlueX 2"
   If pArg4 = 1 Then
      frmChart.Line (iVal1 - iVal3, iVal2)-(iVal1 + iVal3, iVal2), QBColor(14)
      frmChart.Line (iVal1, iVal2 - iVal3)-(iVal1, iVal2 + iVal3), QBColor(14)
   Else
      frmChart.Line (iVal1 - iVal3, iVal2)-(iVal1 + iVal3, iVal2), QBColor(0)
      frmChart.Line (iVal1, iVal2 - iVal3)-(iVal1, iVal2 + iVal3), QBColor(0)
   End If
   If SelP > 0 Then
      If giGa1078(SelP) = gi10EA Then
         iVal5 = 1
      Else
         iVal5 = 15
      End If
      iVal3 = 16 * glG12B2 \ 4
      If pArg4 = 1 Then
         frmChart.Line (iVal1 - iVal3, iVal2 - iVal3)-(iVal1 + iVal3, iVal2 + iVal3), QBColor(iVal5), B
      Else
         frmChart.Line (iVal1 - iVal3, iVal2 - iVal3)-(iVal1 + iVal3, iVal2 + iVal3), QBColor(0), B
      End If
   End If
   If SelE > 0 Then
      gsG1B02 = "BlueX 2"
      If giGa10BE(SelE) = gi10EA Then
         iVal5 = 10
      Else
         iVal5 = 12
      End If
      iVal3 = 12 * glG12B2 \ 4
      If pArg4 = 1 Then
         frmChart.Line (iVal1 - iVal3, iVal2 - iVal3)-(iVal1 + iVal3, iVal2 + iVal3), QBColor(iVal5), B
         If frmChartPan.chkWayPoint = True Then
            If giG134E(SelE) <> 0 Or giG1364(SelE) <> 0 Then
               lVal6 = giG134E(SelE)
               lVal6 = (lVal6 + .5) * glG12B2 \ 4
               lVal7 = giG1364(SelE)
               lVal7 = (lVal7 + .5) * glG12B2 \ 4
               frmChart.Line (iVal1, iVal2)-(iVal1 + lVal6, iVal2 - lVal7), QBColor(14)
            End If
         End If
      Else
         frmChart.Line (iVal1 - iVal3, iVal2 - iVal3)-(iVal1 + iVal3, iVal2 + iVal3), QBColor(0), B
      End If
      If frmChartPan.chkHYP = True Then
         gsG1B02 = "BlueX 3"
         If giGa10EC(SelE) > 0 Then
            If SelE = giGa1118 Then
               guGaE12 = guDA4
            Else
               ReadUnitRec giGa10EC(SelE)
            End If
            If guGaE12.FCode = "HYP" Then
               lVal6 = guGaE12.XDis
               lVal7 = guGaE12.YDis
               lVal8 = Sqr(lVal6 ^ 2 + lVal7 ^ 2)
               If lVal8 > 20 And guGaE12.Neut >= 50 Then
                  fVa1! = 350 / lVal8
                  lVal6 = lVal6 * fVa1!
                  lVal7 = lVal7 * fVa1!
                  iVal6 = lVal6
                  iVal7 = lVal7
                  iVal8 = 200
                  iVal9 = 0
                  For iVal10 = 1 To 500
                     lVal6 = giGa1092(SelE) + iVal6
                     lVal6 = lVal6 - giGa104C(iVal10)
                     lVal7 = giGa10A8(SelE) + iVal7
                     lVal7 = lVal7 - giGa1062(iVal10)
                     lVal8 = lVal6 * lVal6 + lVal7 * lVal7
                     If lVal8 < iVal8 Then
                        iVal9 = iVal10
                        iVal8 = lVal8
                     End If
                  Next iVal10
                  If iVal9 > 0 Then
                     iVal6 = giGa104C(iVal9) - guGaE12.XPosn
                     iVal7 = giGa1062(iVal9) - guGaE12.YPosn
                  End If
                  frmChart.Line (iVal1, iVal2)-(iVal1 + iVal6 * glG12B2 \ 4, iVal2 - iVal7 * glG12B2 \ 4), QBColor(15)
               End If
            End If
         End If
      End If
   End If
   gsG1B02 = "BlueX 4"
   If SelS > 0 Or SelX > 0 Or SelM > 0 Then
      iVal3 = 14 * glG12B2 \ 4
      If pArg4 = 1 Then
         If SelS > 0 Then iVal5 = 15
         If SelX > 0 Then iVal5 = 14
         If SelM > 0 Then iVal5 = 12
      Else
         iVal5 = 0
      End If
      frmChart.Line (iVal1 - iVal3, iVal2 - iVal3)-(iVal1 + iVal3, iVal2 + iVal3), QBColor(iVal5), B
   End If
   gsG1B02 = "BlueX 5"
   If pArg4 = 0 Then
      If frmChartPan.chkMine = True Then
         For iVal11 = 1 To giG1D6E
            If Cnt13A(iVal11) > 0 Then
               If giG1320(iVal11) > 0 Then
                  If Cx = giG12DE(iVal11) Then
                     If Cy = giG12F4(iVal11) Then
                        lVal6 = giG12DE(iVal11)
                        lVal6 = lVal6 - glG12B6
                        lVal6 = lVal6 * lVal1 \ 4 + lVal4
                        lVal7 = glG12BA
                        lVal7 = lVal7 - giG12F4(iVal11)
                        lVal7 = lVal7 * lVal1 \ 4 + lVal5
                        lVal9 = Cnt13A(iVal11)
                        lVal9 = lVal9 * lVal1 \ 4
                        iVal5 = 10
                        If giG1320(iVal11) <> gi10EA Then iVal5 = 12
                        If giG1320(iVal11) = 12 Then iVal5 = 13
                        frmChart.Circle (lVal6, lVal7), lVal9, QBColor(iVal5)
                        If glG12B2 >= 8 Then
                           frmChart.ForeColor = QBColor(12)
                           If giG1320(iVal11) < 12 And giG1320(iVal11) <> gi10EA Then
                              sTex1$ = Tribe(giG1320(iVal11), 3)
                           Else
                              If giG1320(iVal11) = 12 Then
                                 sTex1$ = "Web Mines"
                              End If
                           End If
                           iVal12 = TextOut(frmChart.hDC, lVal6 - 30, lVal7, sTex1$, Len(sTex1$))
                        End If
                     End If
                  End If
               End If
            End If
         Next iVal11
      End If
      gsG1B02 = "BlueX 6"
      If frmChartPan.chkION = True Then
         For iVal11 = 1 To giG1D6C
            If giG13BC(iVal11) > 0 Then
               If Cx = giG137A(iVal11) Then
                  If Cy = giG1390(iVal11) Then
                     iVal13 = (giG137A(iVal11) - glG12B6)
                     iVal13 = iVal13 * lVal1 \ 4 + lVal4
                     iVa14 = (glG12BA - giG1390(iVal11))
                     iVa14 = iVa14 * lVal1 \ 4 + lVal5
                     lVal9 = giG13A6(iVal11)
                     lVal9 = lVal9 * lVal1 \ 4
                     frmChart.Circle (iVal13, iVa14), lVal9, QBColor(6)
                     frmChart.Circle (iVal13, iVa14), lVal9 + 1, QBColor(6)
                     If frmChartPan.chkWayPoint = True Then
                        frmChart.Line (iVal13, iVa14)-(iVal13 + giG13FE(iVal11) * glG12B2 \ 4, iVa14 - giG1414(iVal11) * glG12B2 \ 4), QBColor(14)
                     End If
                     If glG12B2 >= 8 Then
                        frmChart.ForeColor = QBColor(14)
                        sTex1$ = "V=" + Str(giG13BC(iVal11)) + " " + StormName(iVal11)
                        iVal12 = TextOut(frmChart.hDC, iVal13 - 10, iVa14, sTex1$, Len(sTex1$))
                     End If
                  End If
               End If
            End If
         Next iVal11
      End If
      gsG1B02 = "BlueX 7"
      If frmChartPan.chkBoom = True Then
         For iVal11 = 1 To giG1D74
            If Cx = giG142A(iVal11) Then
               If Cy = giG1440(iVal11) Then
                  iVal13 = (giG142A(iVal11) - glG12B6)
                  iVal13 = iVal13 * lVal1 \ 4 + lVal4
                  iVa14 = (glG12BA - giG1440(iVal11))
                  iVa14 = -iVa14 * lVal1 \ 4 + lVal5
                  lVal9 = 3 * lVal1 \ 4 + 2
                  iVal5 = 5
                  frmChart.Line (iVal13 - lVal9, iVa14)-(iVal13 + lVal9, iVa14), QBColor(iVal5)
                  frmChart.Line (iVal13, iVa14 - lVal9)-(iVal13, iVa14 + lVal9), QBColor(iVal5)
                  frmChart.Line (iVal13 - lVal9, iVa14 + lVal9)-(iVal13 + lVal9, iVa14 - lVal9), QBColor(iVal5)
                  frmChart.Line (iVal13 + lVal9, iVa14 + lVal9)-(iVal13 - lVal9, iVa14 - lVal9), QBColor(iVal5)
               End If
            End If
         Next iVal11
      End If
      gsG1B02 = "BlueX 8"
      For iVal11 = 1 To ObjN
         If Objs(iVal11).X = Cx Then
            If Objs(iVal11).Y = Cy Then
               If Objs(iVal11).ObjTyp > 0 Then
                  iVal13 = (Objs(iVal11).X - glG12B6)
                  iVal13 = iVal13 * lVal1 \ 4 + lVal4
                  iVa14 = (glG12BA - Objs(iVal11).Y)
                  iVa14 = iVa14 * lVal1 \ 4 + lVal5
                  lVal9 = 3 * lVal1 \ 4 + 4
                  iVal5 = Objs(iVal11).ObjTyp
                  If iVal5 > 15 Or iVal5 < 0 Then iVal5 = 15
                  frmChart.Line (iVal13 - lVal9, iVa14)-(iVal13 + lVal9, iVa14), QBColor(iVal5)
                  frmChart.Line (iVal13, iVa14 - lVal9)-(iVal13, iVa14 + lVal9), QBColor(iVal5)
                  frmChart.Line (iVal13 - lVal9, iVa14 + lVal9)-(iVal13 + lVal9, iVa14 - lVal9), QBColor(iVal5)
                  frmChart.Line (iVal13 + lVal9, iVa14 + lVal9)-(iVal13 - lVal9, iVa14 - lVal9), QBColor(iVal5)
                  frmChart.Line (iVal13 + lVal9, iVa14 + lVal9)-(iVal13 - lVal9, iVa14 - lVal9), QBColor(iVal5), B
                  If pArg4 = 1 Then
                     frmChart.Line (iVal13, iVa14)-(iVal13 + giGa1020(iVal11) * glG12B2 \ 4, iVa14 - giGa1036(iVal11) * glG12B2 \ 4), QBColor(12)
                  End If
                  If Objs(iVal11).Mark > 4 Then
                     lVal9 = Objs(iVal11).Mark * glG12B2 \ 4
                     frmChart.Circle (iVal13, iVa14), lVal9, QBColor(iVal5)
                  End If
                  If glG12B2 >= 8 Then
                     sTex1$ = "(" + Str$(iVal11) + " ) " + Objs(iVal11).Nm
                     iVal12 = TextOut(frmChart.hDC, iVal13 - 10, iVa14, sTex1$, Len(sTex1$))
                  End If
               End If
            End If
         End If
      Next iVal11
      lVal9 = glG12B2 + 2
      gsG1B02 = "BlueX 10"
      frmChart.FillStyle = 1
      For iVal11 = 1 To 500
         If giGa104C(iVal11) = Cx Then
            If giGa1062(iVal11) = Cy Then
               iVal13 = (giGa104C(iVal11) - glG12B6)
               iVal13 = iVal13 * lVal1 \ 4 + lVal4
               iVa14 = (glG12BA - giGa1062(iVal11))
               iVa14 = iVa14 * lVal1 \ 4 + lVal5
               If Mid$(gqG170E, iVal11, 1) = "X" Then
                  frmChart.Line (iVal13 - lVal9 - 3, iVa14 - lVal9 - 3)-(iVal13 + lVal9 + 3, iVa14 + lVal9 + 3), QBColor(6), B
               End If
               If giGa1078(iVal11) = gi10EA Then
                  iVal5 = 1
                  iVa15 = 10
               Else
                  iVal5 = 15
                  iVa15 = 15
               End If
               frmChart.FillStyle = 0
               frmChart.FillColor = QBColor(giG1B42(iVal11))
               frmChart.Circle (iVal13, iVa14), lVal9 - 1, QBColor(iVal5)
               frmChart.FillStyle = 1
               frmChart.PSet (iVal13, iVa14), QBColor(iVal5)
               If iVal5 = 1 Then frmChart.Circle (iVal13, iVa14), lVal9 - 2, QBColor(15)
               If giGa1146(iVal11) > 0 Then
                  frmChart.Circle (iVal13, iVa14), lVal9 + glG12B2 - 1, QBColor(11)
               End If
               If glG12B2 >= 8 Then
                  sTex1$ = Str(iVal11) + "  " + SClip(iVal11)
                  frmChart.ForeColor = QBColor(iVa15)
                  iVal12 = TextOut(frmChart.hDC, iVal13, iVa14, sTex1$, Len(sTex1$))
                  iVa16 = Asc(Mid$(gqG1904, iVal11, 1))
                  If iVa16 > 0 Then
                     Select Case iVa16
                        Case 1
                           sTex1$ = "Humanoid"
                        Case 2
                           sTex1$ = "Bovinoid"
                        Case 3
                           sTex1$ = "Reptilian"
                        Case 4
                           sTex1$ = "Avian"
                        Case 5
                           sTex1$ = "Amorphous"
                        Case 6
                           sTex1$ = "Insectoid"
                        Case 7
                           sTex1$ = "Amphibian"
                        Case 8
                           sTex1$ = "Ghipsoldal"
                        Case 9
                           sTex1$ = "Siliconoid"
                     End Select
                     frmChart.ForeColor = QBColor(iVa15)
                     sTex1$ = Str(iVal11) + "  " + SClip(iVal11)
                     frmChart.ForeColor = QBColor(1)
                     iVal12 = TextOut(frmChart.hDC, iVal13 + 20, iVa14 - 20, sTex1$, Len(sTex1$))
                  End If
               End If
            End If
         End If
      Next iVal11
      iVa17 = 1
      gsG1B02 = "BlueX 9"
      For iVal11 = 1 To giG1D70
         If giGa10BE(iVal11) > 0 Then
            If giGa1092(iVal11) = Cx Then
               If giGa10A8(iVal11) = Cy Then
                  iVal13 = (giGa1092(iVal11) - glG12B6)
                  iVal13 = iVal13 * lVal1 \ 4 + lVal4
                  iVa14 = (glG12BA - giGa10A8(iVal11))
                  iVa14 = iVa14 * lVal1 \ 4 + lVal5
                  iVal5 = giG1B14(giGa10BE(iVal11))
                  If giGa10BE(iVal11) = gi10EA Then
                     frmChart.Line (iVal13 - lVal9, iVa14)-(iVal13 + lVal9, iVa14), QBColor(iVal5)
                     frmChart.Line (iVal13, iVa14 - lVal9)-(iVal13, iVa14 + lVal9), QBColor(iVal5)
                     If frmChartPan.chkWayPoint = True Then
                        If giG134E(iVal11) <> 0 Or giG1364(iVal11) <> 0 Then
                           lVal6 = giG134E(iVal11)
                           lVal6 = (lVal6 + .5) * glG12B2 \ 4
                           lVal7 = giG1364(iVal11)
                           lVal7 = (lVal7 + .5) * glG12B2 \ 4
                           frmChart.Line (iVal13, iVa14)-(iVal13 + lVal6, iVa14 - lVal7), QBColor(iVal5)
                        End If
                     End If
                  Else
                     frmChart.Line (iVal13 - lVal9 - 2, iVa14)-(iVal13 + lVal9 + 2, iVa14), QBColor(iVal5)
                     frmChart.Line (iVal13, iVa14 - lVal9 - 2)-(iVal13, iVa14 + lVal9 + 2), QBColor(iVal5)
                     If frmChartPan.chkWayPoint = True Then
                        If giG134E(iVal11) <> 0 Or giG1364(iVal11) <> 0 Then
                           lVal6 = giG134E(iVal11)
                           lVal6 = (lVal6 + .5) * glG12B2 \ 4
                           lVal7 = giG1364(iVal11)
                           lVal7 = (lVal7 + .5) * glG12B2 \ 4
                           frmChart.Line (iVal13, iVa14)-(iVal13 + lVal6, iVa14 - lVal7), QBColor(iVal5)
                        End If
                     End If
                  End If
                  iVa18 = 0
                  iVa19 = 0
                  For lVal2 = 1 To 500
                     lVal10 = giGa1092(iVal11)
                     lVal10 = lVal10 - giGa104C(lVal2)
                     If lVal10 = 0 Then
                        lVal11 = giGa10A8(iVal11)
                        lVal11 = lVal11 - giGa1062(lVal2)
                        If lVal11 = 0 Then
                           If giGa10BE(iVal11) = gi10EA Then
                              iVa18 = 1
                           Else
                              iVa19 = 1
                           End If
                        End If
                     End If
                  Next lVal2
                  If iVa18 = 1 Then
                     frmChart.Circle (iVal13, iVa14), lVal9 + glG12B2, QBColor(10)
                  End If
                  If iVa19 = 1 Then
                     frmChart.Circle (iVal13, iVa14), lVal9 + glG12B2 + 1, QBColor(12)
                  End If
               End If
            End If
         End If
      Next iVal11
   End If
   Exit Sub

L_5c46:
   LoadLocaleC
Resume Next
End Sub

' Sub MapPickPt - Map Pick Pt
Sub MapPickPt (pArg9 As Integer)

































   frmWayPoint.lblOBJNAME.Visible = False
    Dim lVal1 As Long
    Dim lVal2 As Long
    Dim lVal4 As Long
    Dim lVal3 As Long
    Dim lVal5 As Long
    Dim lVal6 As Long
   iVal1 = 200
   iVal2 = 200
   iVal3 = guDA4.XPosn + guDA4.XDis
   iVal4 = guDA4.YPosn + guDA4.YDis
   iVal5 = 1000
   iVal6 = 0
   For iVal7 = 1 To 500
      lVal1 = giGa104C(iVal7)
      lVal1 = lVal1 - iVal3
      lVal2 = giGa1062(iVal7)
      lVal2 = lVal2 - iVal4
      lVal3 = giGa104C(iVal7)
      lVal3 = lVal3 - guDA4.XPosn
      lVal4 = giGa1062(iVal7)
      lVal4 = lVal4 - guDA4.YPosn
      If Abs(lVal3) <= iVal1 And Abs(lVal4) <= iVal2 Then
         iVal8 = Sqr(lVal1 ^ 2 + lVal2 ^ 2)
         If iVal8 < iVal5 Then
            iVal5 = iVal8
            iVal6 = iVal7
         End If
      End If
   Next iVal7
   If iVal6 > 0 Then
      If frmWayPoint.optPlanet.Value = True And pArg9 = 0 Then
         guDA4.XDis = giGa104C(iVal6) - guDA4.XPosn
         guDA4.YDis = giGa1062(iVal6) - guDA4.YPosn
         frmWayPoint.lblOBJNAME.Caption = SClip(iVal6) + "  (" + Str(iVal6) + " )"
         frmWayPoint.lblOBJNAME.Visible = True
         giG134E(giGa1118) = guDA4.XDis
         giG1364(giGa1118) = guDA4.YDis
         If Stat(7) = 1 Then
            If frmChartPan.chkWayPoint.Value = True Then
               gi1D92 = 1
            End If
         End If
      End If
   End If
   iVal3 = guDA4.XPosn + guDA4.XDis
   iVal4 = guDA4.YPosn + guDA4.YDis
   iVal5 = 1000
   iVal6 = 0
   For iVal7 = 1 To giG1D70
      lVal1 = giGa1092(iVal7) - iVal3
      lVal2 = giGa10A8(iVal7) - iVal4
      lVal3 = giGa1092(iVal7) - guDA4.XPosn
      lVal4 = giGa10A8(iVal7) - guDA4.YPosn
      If Abs(lVal3) <= iVal1 And Abs(lVal4) <= iVal2 Then
         iVal10 = 0
         For iVal11 = 1 To 500
            If giGa1092(iVal7) = giGa104C(iVal11) Then
               If giGa10A8(iVal7) = giGa1062(iVal11) Then iVal10 = 1
            End If
         Next iVal11
         If giGa10BE(iVal7) = gi10EA Or iVal10 = 0 Then
            iVal8 = Sqr(lVal1 ^ 2 + lVal2 ^ 2)
            If iVal8 < iVal5 Then
               iVal5 = iVal8
               iVal6 = iVal7
            End If
         End If
      End If
   Next iVal7
   If iVal6 > 0 Then
      If frmWayPoint.optShip.Value = True And pArg9 = 0 Then
         giGa11E2 = 0
         guDA4.XDis = giGa1092(iVal6) - guDA4.XPosn
         guDA4.YDis = giGa10A8(iVal6) - guDA4.YPosn
         giG134E(giGa1118) = guDA4.XDis
         giG1364(giGa1118) = guDA4.YDis
         If Stat(7) = 1 Then
            If frmChartPan.chkWayPoint.Value = True Then
               gi1D92 = 1
            End If
         End If
         If giGa10BE(iVal6) = gi10EA Then
            ReadUnitRec giGa10EC(iVal6)
            sTex1$ = guGaE12.Nm + "  (" + Str(iVal6) + " ) " + ZFmt(Str(giGa10D4(iVal6))) + "kt"
         Else
            iVal12 = 0
            For iVal11 = 1 To giGa11DE
               If guGaF50(iVal11).ID = iVal6 Then
                  sTex1$ = guGaF50(iVal11).Nm + "  [" + Str(iVal6) + " ] " + ZFmt(Str(giGa10D4(iVal6))) + "kt"
                  iVal12 = iVal11
               End If
            Next iVal11
            If iVal12 = 0 Then
               sTex1$ = Tribe(giGa10BE(iVal6), 1) + "  [" + Str(iVal6) + " ] " + ZFmt(Str(giGa10D4(iVal6))) + "kt"
            End If
         End If
         frmWayPoint.lblOBJNAME.Caption = sTex1$
         frmWayPoint.lblOBJNAME.Visible = True
      End If
   End If
      frmWayPoint.Cls
   If frmWayPoint.optMain.Value = True Then
      frmWayPoint.Line (iVal1, iVal2)-(iVal1 + guDA4.XDis, iVal2 - guDA4.YDis), QBColor(14)
      frmWayPoint.Circle (iVal1 + guDA4.XDis, iVal2 - guDA4.YDis), 3, QBColor(14)
      frmWayPoint.Line (iVal1, iVal2 - 5)-(iVal1, iVal2 + 5), QBColor(14)
      frmWayPoint.Line (iVal1 - 5, iVal2)-(iVal1 + 5, iVal2), QBColor(14)
      iVal6 = 0
      giGa11FE = guDA4.XPosn
      giGa1200 = guDA4.YPosn
   Else
      For iVal7 = 6 To 1 Step -1
         If guF72.XPos(iVal7) > 0 Then
            giGa11FE = guF72.XPos(iVal7)
            giGa1200 = guF72.YPos(iVal7)
         End If
      Next iVal7
      If giGa11FE = 0 Then
         giGa11FE = guDA4.XPosn
         giGa1200 = guDA4.YPosn
      End If
   End If
   iVal13 = 400
   iVa14 = 400
   iVa15 = giGa11FE - (iVa14 \ 2 - 1)
   iVa16 = giGa11FE + (iVa14 \ 2 - 1)
   iVa17 = giGa1200 - (iVal13 \ 2 - 1)
   iVa18 = giGa1200 + (iVal13 \ 2 - 1)
   frmWayPoint.ForeColor = QBColor(12)
   frmWayPoint.FillStyle = 1
   If giG1B0C Then frmWayPoint.FillStyle = 7
   For iVal7 = 1 To giG1D6E
      If Cnt13A(iVal7) > 0 Then
         If giG1320(iVal7) > 0 Then
            If giG12DE(iVal7) + Cnt13A(iVal7) > iVa15 Then
               If giG12DE(iVal7) - Cnt13A(iVal7) < iVa16 Then
                  If giG12F4(iVal7) + Cnt13A(iVal7) > iVa17 Then
                     If giG12F4(iVal7) - Cnt13A(iVal7) < iVa18 Then
                        iVal3 = giG12DE(iVal7) - giGa11FE + iVal1
                        iVal4 = giGa1200 - giG12F4(iVal7) + iVal2
                        iVal11 = Cnt13A(iVal7)
                        iVa19 = 10
                        If giG1320(iVal7) <> gi10EA Then iVa19 = 12
                        If giG1320(iVal7) = 12 Then iVa19 = 13
                        frmWayPoint.FillColor = QBColor(iVa19)
                        frmWayPoint.Circle (iVal3, iVal4), iVal11, QBColor(iVa19)
                     End If
                  End If
               End If
            End If
         End If
      End If
   Next iVal7
   For iVal7 = 1 To giG1D6C
      If giG13BC(iVal7) > 0 Then
         If giG137A(iVal7) + giG13A6(iVal7) > iVa15 Then
            If giG137A(iVal7) - giG13A6(iVal7) < iVa16 Then
               If giG1390(iVal7) + giG13A6(iVal7) > iVa17 Then
                  If giG1390(iVal7) - giG13A6(iVal7) < iVa18 Then
                     iVal3 = giG137A(iVal7) - giGa11FE + iVal1
                     iVal4 = giGa1200 - giG1390(iVal7) + iVal2
                     iVal11 = giG13A6(iVal7)
                     frmWayPoint.FillColor = QBColor(6)
                     frmWayPoint.Circle (iVal3, iVal4), iVal11, QBColor(6)
                     frmWayPoint.Circle (iVal3, iVal4), iVal11 + 1, QBColor(6)
                     frmWayPoint.Line (iVal3, iVal4)-(iVal3 + giG13FE(iVal7), iVal4 - giG1414(iVal7)), QBColor(14)
                  End If
               End If
            End If
         End If
      End If
   Next iVal7
   frmWayPoint.FillStyle = 1
   For iVal7 = 1 To ObjN
      If Objs(iVal7).ObjTyp > 0 Then
         If Objs(iVal7).X > iVa15 And Objs(iVal7).X < iVa16 Then
            If Objs(iVal7).Y > iVa17 And Objs(iVal7).Y < iVa18 Then
               iVal3 = Objs(iVal7).X - giGa11FE + iVal1
               iVal4 = giGa1200 - Objs(iVal7).Y + iVal2
               iVal11 = 3
               iVa19 = Objs(iVal7).ObjTyp
               If iVa19 > 15 Or iVa19 < 0 Then iVa19 = 15
               frmWayPoint.Line (iVal3 - iVal11, iVal4)-(iVal3 + iVal11, iVal4), QBColor(iVa19)
               frmWayPoint.Line (iVal3, iVal4 - iVal11)-(iVal3, iVal4 + iVal11), QBColor(iVa19)
               frmWayPoint.Line (iVal3 - iVal11, iVal4 + iVal11)-(iVal3 + iVal11, iVal4 - iVal11), QBColor(iVa19)
               frmWayPoint.Line (iVal3 + iVal11, iVal4 + iVal11)-(iVal3 - iVal11, iVal4 - iVal11), QBColor(iVa19)
               frmWayPoint.Line (iVal3 + iVal11, iVal4 + iVal11)-(iVal3 - iVal11, iVal4 - iVal11), QBColor(iVa19), B
               frmWayPoint.Line (iVal3, iVal4)-(iVal3 + giGa1020(iVal7), iVal4 - giGa1036(iVal7)), QBColor(12)
               If Objs(iVal7).Mark > 3000 Then Objs(iVal7).Mark = 3000
               If Objs(iVal7).Mark > 4 Then
                  iVal11 = Objs(iVal7).Mark
                  frmWayPoint.Circle (iVal3, iVal4), iVal11, QBColor(iVa19)
               End If
            End If
         End If
      End If
   Next iVal7
   For iVal7 = 1 To 500
      lVal5 = giGa104C(iVal7)
      lVal5 = lVal5 - giGa11FE
      lVal6 = giGa1062(iVal7)
      lVal6 = lVal6 - giGa1200
      If Abs(lVal5) < iVal1 And Abs(lVal6) < iVal2 Then
         If giG1B42(iVal7) > 0 Then
            frmWayPoint.FillStyle = 0
            frmWayPoint.FillColor = QBColor(giG1B42(iVal7))
            frmWayPoint.Circle (iVal1 + lVal5, iVal2 - lVal6), 4, QBColor(giG1B42(iVal7))
            frmWayPoint.FillStyle = 1
         End If
         frmWayPoint.PSet (iVal1 + lVal5, iVal2 - lVal6), QBColor(15)
         frmWayPoint.PSet (iVal1 + lVal5, iVal2 - lVal6 + 1), QBColor(15)
         If giGa1078(iVal7) = gi10EA Then
            frmWayPoint.Circle (iVal1 + lVal5, iVal2 - lVal6), 4, QBColor(9)
            If giGa1146(iVal7) > 0 Then
               frmWayPoint.Circle (iVal1 + lVal5, iVal2 - lVal6), 6, QBColor(11)
            End If
         End If
      End If
   Next iVal7
   For iVal7 = 1 To giG1D70
      lVal5 = giGa1092(iVal7) - giGa11FE
      lVal6 = giGa10A8(iVal7) - giGa1200
      If Abs(lVal5) <= iVal1 And Abs(lVal6) <= iVal2 Then
         If giGa1130(iVal7) <> 1 Then
            If giGa10BE(iVal7) = gi10EA Then
               If giGa1130(iVal7) = 2 Then
                  frmWayPoint.Circle (iVal1 + lVal5, iVal2 - lVal6), 5, QBColor(10)
               Else
                  frmWayPoint.PSet (iVal1 + lVal5, iVal2 - lVal6), QBColor(10)
                  frmWayPoint.PSet (iVal1 + 1 + lVal5, iVal2 - lVal6), QBColor(10)
               End If
            Else
               frmWayPoint.PSet (iVal1 + lVal5, iVal2 - lVal6), QBColor(12)
               frmWayPoint.PSet (iVal1 + 1 + lVal5, iVal2 - lVal6), QBColor(12)
            End If
         Else
            If giGa1130(iVal7) = 1 Then
               frmWayPoint.Circle (iVal1 + lVal5, iVal2 - lVal6), 7, QBColor(12)
            End If
         End If
      End If
   Next iVal7
   iVa20 = iVal1 + guDA4.XDis
   iVa21 = iVal2 - guDA4.YDis
   For iVal7 = 1 To 6
      If guF72.XPos(iVal7) < 0 Then guF72.XPos(iVal7) = 0
      If guF72.YPos(iVal7) < 0 Then guF72.YPos(iVal7) = 0
      lVal5 = guF72.XPos(iVal7) - giGa11FE
      lVal6 = guF72.YPos(iVal7) - giGa1200
      If guF72.Used(iVal7) = 1 Then
         frmWayPoint.Line (iVal1 + lVal5, iVal2 - 10 - lVal6)-(iVal1 + lVal5, iVal2 + 10 - lVal6), QBColor(10)
         frmWayPoint.Line (iVal1 - 10 + lVal5, iVal2 - lVal6)-(iVal1 + lVal5 + 10, iVal2 - lVal6), QBColor(10)
         frmWayPoint.optAW(iVal7).ForeColor = QBColor(10)
         frmWayPoint.Line (iVa20, iVa21)-(iVal1 + lVal5, iVal2 - lVal6), QBColor(10)
         iVa20 = iVal1 + lVal5
         iVa21 = iVal2 - lVal6
      Else
         frmWayPoint.Line (iVal1 + lVal5, iVal2 - 10 - lVal6)-(iVal1 + lVal5, iVal2 + 10 - lVal6), QBColor(12)
         frmWayPoint.Line (iVal1 - 10 + lVal5, iVal2 - lVal6)-(iVal1 + lVal5 + 10, iVal2 - lVal6), QBColor(12)
         frmWayPoint.optAW(iVal7).ForeColor = QBColor(12)
      End If
   Next iVal7
   frmWayPoint.lblXY.Caption = "X: " + Str$(guDA4.XDis + guDA4.XPosn) + "   Y: " + Str$(guDA4.YDis + guDA4.YPosn)
   If frmHyper.Visible = True Then Unload frmHyper
End Sub

' Sub MapSetWp - Map Set Wp
Sub MapSetWp (pArg5 As Integer, pArg3 As Integer, pArg4 As Integer)
    Static mVar2AA As Integer
    Static mVar2AC As Integer
    Dim lVal6 As Long
    Dim lVal3 As Long
    Dim lVal4 As Long
    Dim lVal5 As Long
    Dim lVal1 As Long
    Dim lVal2 As Long









   iVal1 = frmShip.picmap.ScaleWidth / 2
   iVal2 = frmShip.picmap.ScaleHeight / 2
   lVal1 = pArg3 - iVal1
   lVal2 = iVal2 - pArg4
   If pArg5 = 0 Then
      mVar2AA = guDA4.XPosn
      mVar2AC = guDA4.YPosn
   End If
   If pArg5 = 1 Then
      mVar2AA = mVar2AA + lVal1
      mVar2AC = mVar2AC + lVal2
      lVal3 = 3000
      iVal6 = 0
      For iVal7 = 1 To giG1D70
         If giGa10BE(iVal7) = gi10EA Then
            lVal4 = giGa1092(iVal7) - mVar2AA
            lVal5 = giGa10A8(iVal7) - mVar2AC
            lVal6 = Sqr(lVal4 ^ 2 + lVal5 ^ 2)
            If lVal6 < lVal3 Then
               lVal3 = lVal6
               iVal6 = iVal7
            End If
         End If
      Next iVal7
      If iVal6 > 0 Then
         pArg3 = giGa1092(iVal6)
         pArg4 = giGa10A8(iVal6)
         ItemShipWt pArg3, pArg4, 1, 1, iVal8, iVal9
         If iVal8 > 1 Then
            Ans = iVal6
            frmPickShip.Tag = "xjumpX"
            frmPickShip.Show 1
            iVal6 = Ans
         End If
         If iVal6 > 0 Then
            ErrGhost giGa10EC(giGa1118)
            UpdSbaseDat2 giGa1118
            If giGa10EC(giGa1118) > 0 Then
               giGa1118 = iVal6
               WShowShip
               giGa11E4 = 0
               frmShip.cmdX.Enabled = True
               WDrawSh
               ShowOrbitLs
               giGa11FE = guDA4.XPosn
               giGa1200 = guDA4.YPosn
               If Stat(10) = 1 Then
                  frmWayPoint.cmdUpdateScroll.Value = True
                  Obj = 0
                  MapPickPt 0
               End If
            End If
         End If
      End If
   End If
   If pArg5 = 2 Then
      mVar2AA = mVar2AA + lVal1
      mVar2AC = mVar2AC + lVal2
   End If
   If pArg5 = 2 Or pArg5 = 0 Then
      frmShip.picmap.Cls
      For iVal7 = 1 To 500
         lVal1 = giGa104C(iVal7)
         lVal1 = lVal1 - mVar2AA
         lVal2 = giGa1062(iVal7)
         lVal2 = lVal2 - mVar2AC
         If Abs(lVal1) < iVal1 And Abs(lVal2) < iVal2 Then
            frmShip.picmap.PSet (iVal1 + lVal1, iVal2 - lVal2), QBColor(15)
            frmShip.picmap.PSet (iVal1 + lVal1, iVal2 - lVal2 + 1), QBColor(15)
            If giGa1078(iVal7) = gi10EA Then
               frmShip.picmap.Circle (iVal1 + lVal1, iVal2 - lVal2), 4, QBColor(9)
               If giGa1146(iVal7) > 0 Then
                  frmShip.picmap.Circle (iVal1 + lVal1, iVal2 - lVal2), 6, QBColor(11)
               End If
            End If
         End If
      Next iVal7
      For iVal7 = 1 To giG1D70
         lVal1 = giGa1092(iVal7)
         lVal1 = lVal1 - mVar2AA
         lVal2 = giGa10A8(iVal7)
         lVal2 = lVal2 - mVar2AC
         If Abs(lVal1) < iVal1 And Abs(lVal2) < iVal2 Then
            If giGa1130(iVal7) <> 1 Then
               If giGa10BE(iVal7) = gi10EA Then
                  If giGa1130(iVal7) = 2 Then
                     frmShip.picmap.Circle (iVal1 + lVal1, iVal2 - lVal2), 5, QBColor(10)
                  Else
                     frmShip.picmap.PSet (iVal1 + lVal1, iVal2 - lVal2), QBColor(10)
                     frmShip.picmap.PSet (iVal1 + 1 + lVal1, iVal2 - lVal2), QBColor(10)
                  End If
               Else
                  frmShip.picmap.PSet (iVal1 + lVal1, iVal2 - lVal2), QBColor(12)
                  frmShip.picmap.PSet (iVal1 + 1 + lVal1, iVal2 - lVal2), QBColor(12)
               End If
            Else
               If giGa1130(iVal7) = 1 Then
                  frmShip.picmap.Circle (iVal1 + lVal1, iVal2 - lVal2), 7, QBColor(12)
               End If
            End If
         End If
      Next iVal7
   End If
End Sub

' Function ObjNm - Obj Nm
Function ObjNm$ (pArgI1 As Integer)
   If giGa10BE(pArgI1) = gi10EA Then
      ReadUnitRec giGa10EC(pArgI1)
      sTex1$ = guGaE12.Nm
   Else
      For iVal2 = 1 To giGa11DE
         If guGaF50(iVal2).ID = pArgI1 Then
            sTex1$ = guGaF50(iVal2).Nm
            iVal3 = iVal2
         End If
      Next iVal2
      If iVal3 = 0 Then
         sTex1$ = Tribe(giGa10BE(pArgI1), 3) + " Ship"
      End If
   End If
   ObjNm = sTex1$
End Function

' Sub ReadSounds - Read Sounds
Sub ReadSounds ()
    Dim qBuf1 As String * 1

   iVal1 = FreeFile
   Open gsGa11F2 + "VPSOUND.INI" For Binary As #iVal1
      iVal2 = LOF(iVal1)
      If iVal2 > 0 Then
         For iVal3 = 1 To iVal2
            Get #iVal1, iVal3, qBuf1
            If qBuf1 <> Chr(13) And qBuf1 <> Chr(10) And Asc(qBuf1) > 32 Then
               sTex1$ = sTex1$ + qBuf1
            Else
               If qBuf1 = Chr(13) Then
                  iVal4 = Len(sTex1$)
                  If iVal4 > 3 Then
                     If Left(sTex1$, 1) = "'" Or UCase(Left(sTex1$, 3)) = "REM" Then
                        sTex1$ = ""
                     Else
                        If iVal4 = 7 And UCase$(sTex1$) = "EXEPATH" Then
                           sTex1$ = gsGa11F2
                           iVal4 = Len(sTex1$)
                        End If
                        If iVal4 > 9 Then
                           If UCase(Left(sTex1$, 8)) = "EXEPATH+" Then
                              sTex2$ = Right(sTex1$, iVal4 - 8)
                              If Left(sTex2$, 1) = "\" Then sTex2$ = Right(sTex1$, iVal4 - 9)
                              sTex1$ = gsGa11F2 + sTex2$
                           End If
                        End If
                        If UCase(sTex1$) = "NONE" Then
                           sTex1$ = ""
                           iVal5 = iVal5 + 1
                        Else
                           iVal5 = iVal5 + 1
                           If iVal5 < 100 Then
                              gqG146E(iVal5) = sTex1$
                              sTex1$ = ""
                              giG1456(iVal5) = 1
                           End If
                        End If
                     End If
                  End If
               End If
            End If
            If iVal5 = 100 Then Exit For
         Next iVal3
      End If
   Close #iVal1
   sTex1$ = ""
   iVal5 = 0
   iVal1 = FreeFile
   Open gsGa11F2 + "VPMIDI.INI" For Binary As #iVal1
      iVal2 = LOF(iVal1)
      If iVal2 > 0 Then
         For iVal3 = 1 To iVal2
            Get #iVal1, iVal3, qBuf1
            If qBuf1 <> Chr(13) And qBuf1 <> Chr(10) And Asc(qBuf1) > 32 Then
               sTex1$ = sTex1$ + qBuf1
            Else
               If qBuf1 = Chr(13) Then
                  iVal4 = Len(sTex1$)
                  If iVal4 > 3 Then
                     If Left(sTex1$, 1) = "'" Or UCase(Left(sTex1$, 3)) = "REM" Then
                        sTex1$ = ""
                     Else
                        If iVal4 = 7 And UCase$(sTex1$) = "EXEPATH" Then
                           sTex1$ = gsGa11F2
                           iVal4 = Len(sTex1$)
                        End If
                        If iVal4 > 9 Then
                           If UCase(Left(sTex1$, 8)) = "EXEPATH+" Then
                              sTex2$ = Right(sTex1$, iVal4 - 8)
                              If Left(sTex2$, 1) = "\" Then sTex2$ = Right(sTex1$, iVal4 - 9)
                              sTex1$ = gsGa11F2 + sTex2$
                           End If
                        End If
                        If UCase(sTex1$) = "NONE" Then
                           sTex1$ = ""
                           iVal5 = iVal5 + 1
                        Else
                           iVal5 = iVal5 + 1
                           If iVal5 < 100 Then
                              gqG149C(iVal5) = sTex1$
                              sTex1$ = ""
                              giG1484(iVal5) = 1
                           End If
                        End If
                     End If
                  End If
               End If
            End If
            If iVal5 = 40 Then Exit For
         Next iVal3
      End If
   Close #iVal1
End Sub

' Sub SaveSnooker - Save Snooker
Sub SaveSnooker ()
    Dim qBuf1 As String * 18
    Dim iVal3 As Integer
    Dim lVal1 As Long





   iVal1 = 0
   iVal2 = FreeFile
   Open gsGa11F2 + "SNOOKER.DAT" For Binary As iVal2
      Get #iVal2, 1, iVal3
      If iVal3 > 40 Or iVal3 < 1 Then iVal3 = 1
      For iVal4 = 1 To 40
         iVal5 = (iVal4 - 1) * 18 + 3
         Get #iVal2, iVal5, qBuf1
         If qBuf1 = gqG14E8 Then
            iVal1 = iVal4
            Exit For
         End If
      Next iVal4
      If iVal1 = 0 Then
         iVal3 = iVal3 + 1
         If iVal3 > 40 Then iVal3 = 1
         sTex1$ = Time$ + Date$ + gqG14E8
         For iVal4 = 1 To 36
            lVal1 = lVal1 + Asc(Mid$(sTex1$, iVal4, 1)) + (iVal4 Mod 7)
         Next iVal4
         For iVal4 = 1 To 11
            glG1562(iVal4) = lVal1 Xor (Rnd * 923828222)
            iVal5 = ((iVal4 - 1) * 4) + 723 + (iVal3 - 1) * 44
            Put #iVal2, iVal5, glG1562(iVal4)
         Next iVal4
         Put #iVal2, 1, iVal3
         iVal5 = (iVal3 - 1) * 18 + 3
         Put #iVal2, iVal5, gqG14E8
      End If
   Close #iVal2
End Sub

' Function StormName - Storm Name
Function StormName$ (pArgI1 As Integer)
   If giG13BC(pArgI1) >= 150 Then
      iVal2 = FreeFile
      Open gsGa11F2 + "STORM.NM" For Binary As #iVal2
         iVal3 = (pArgI1 - 1) * 20 + 1
         sTex1$ = String$(20, 32)
         Get #iVal2, iVal3, sTex1$
      Close #iVal2
      StormName$ = Trim(sTex1$)
   Else
      StormName$ = ""
   End If
End Function

' Sub SurveyLoadImage - Survey Load Image
Sub SurveyLoadImage (pArgS1 As String, pArg2 As String, pArgI1 As Integer)



If giG1B06 Then Exit Sub
    Static mVar336 As String
    Static mVar33A As String
    Static mVar33E As Integer
   If mVar33E = 0 And pArgI1 = 2 Then Exit Sub
   If pArgI1 = 3 Then
      mVar33E = 0
      Exit Sub
   End If
   If pArgI1 = 1 Then
      mVar33E = 1
      mVar336 = pArgS1$
      mVar33A = pArg2$
   Else
      mVar33E = mVar33E + 1
      If mVar33E > 3 Then
         mVar33E = 0
         frmSurvey.imgPlanet = LoadPicture(mVar336)
         frmSurvey.imgPlanet.Visible = True
         If UCase(Right$(mVar33A, 3)) = "BMP" Then
            frmSurvey.imgRace = LoadPicture(mVar33A)
            frmSurvey.imgRace.Visible = True
         End If
      End If
   End If
End Sub

' Sub TaxMoodP - Tax Mood P
Sub TaxMoodP ()
    Dim iVal1 As Integer


















   iVal1 = (1000 - Sqr(Plan1.Clan) - Plan1.CTax * 80 - Abs(50 - Plan1.Climate) * 3 - (Plan1.Factories + Plan1.Mines) \ 3) \ 100
   GoSub L_8884
   frmPlanet.lblTaxRate.ForeColor = QBColor(iVal2)
   If Plan1.Native > 0 Then
      iVal1 = (1000 - Sqr(Plan1.Native) - Plan1.NTax * 85 - (Plan1.Factories + Plan1.Mines) \ 2 - (10 - Plan1.Gov) * 50) \ 100
      GoSub L_8884
      frmPlanet.lblNTaxRate.ForeColor = QBColor(iVal2)
   End If
   Exit Sub

L_8884:
   Select Case iVal1
      Case Is < -5
         iVal2 = 12
      Case Is < 0
         iVal2 = 12
      Case 0
         iVal2 = 14
      Case Is < 5
         iVal2 = 11
      Case Is > 4
         iVal2 = 10
   End Select
Return
End Sub

' Sub TraceObj - Trace Obj
Sub TraceObj (pAra2 As Integer, pArg1 As Long, pArgI1 As Integer)






   pArgI1 = 0
   If pArg1 < 1 Or pArg1 > 500 Then Exit Sub
   If pAra2 = 1 Then
    Dim lVal3 As Long
    Dim lVal2 As Long
      lVal2 = pArg1
      lVal3 = (lVal2 - 1) * 200 + 1
      sTex1$ = String(200, 32)
      Get giG128A(3), lVal3, sTex1$
      sTex1$ = Trim$(sTex1$)
      If Len(sTex1$) > 0 Then pArgI1 = 1
   End If
   If pAra2 = 2 Then
      lVal2 = pArg1
      lVal3 = (lVal2 - 1) * 200 + 100001
      sTex1$ = String(200, 32)
      Get giG128A(3), lVal3, sTex1$
      sTex1$ = Trim$(sTex1$)
      If Len(sTex1$) > 0 Then pArgI1 = 1
   End If
End Sub

' Function ZFmt - ZFmt
Function ZFmt$ (pArgS1 As String)
   pArgS1$ = RTrim$(LTrim$(pArgS1$))
   If Len(pArgS1$) < 4 Then
      ZFmt$ = " " + pArgS1$
      Exit Function
   End If
    Dim qBuf1 As String * 1
   For iVal1 = Len(pArgS1$) To 1 Step -1
      iVal2 = iVal2 + 1
      qBuf1 = Mid$(pArgS1$, iVal1, 1)
      sTex2$ = qBuf1 + sTex2$
      If iVal2 = 3 And iVal1 > 1 Then
         iVal2 = 0
         sTex2$ = "," + sTex2$
      End If
   Next iVal1
   ZFmt$ = " " + sTex2$
End Function

