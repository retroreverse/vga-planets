' --------------------------------------------------------------------------
' UNPACK.BAS - Result file (.RST) unpacking into working .DAT/.DIS game files
' --------------------------------------------------------------------------
DefInt A-Z
Dim mVar6 As String
Dim mVarA As String
Dim mVarE As String
' Sub DoUnpBase - Do Unp Base
Sub DoUnpBase (pArg5 As Long)
    Dim lVa1 As Long
    Dim lVa3 As Long
    Dim lVa4 As Long
    Dim lVa2 As Long
    Dim lVa6 As Long

   lVa1 = 156
   iVa1 = FreeFile
   Open mVarE + "TEMP.DAT" For Binary As #iVa1
      Put #iVa1, 1, Base1
      sTe1$ = String$(lVa1, 32)
      Get #iVa1, 1, sTe1$
   Close #iVa1
   lVa2 = 0
   For lVa3 = 1 To lVa1
      lVa4 = Asc(Mid$(sTe1$, lVa3, 1))
      lVa2 = lVa2 + lVa4
   Next lVa3
   pArg5 = pArg5 + lVa2
   lVa6 = Base1.ID * 4 + 3997
   iVa1 = FreeFile
   Open mVarA For Binary As #iVa1
      Put #iVa1, lVa6, lVa2
   Close #iVa1
End Sub

' Sub DoUnpPlanet - Do Unp Planet
Sub DoUnpPlanet (pArg5 As Long)
    Dim lVa1 As Long
    Dim lVa4 As Long
    Dim lVa2 As Long
    Dim lVa6 As Long
    Dim lVa3 As Long

   lVa1 = 85
   iVa1 = FreeFile
   Open mVarE + "TEMP.DAT" For Binary As #iVa1
      Put #iVa1, 1, Plan1
      sTe1$ = String$(lVa1, 32)
      Get #iVa1, 1, sTe1$
   Close #iVa1
   lVa2 = 0
   For lVa3 = 1 To lVa1
      lVa4 = Asc(Mid$(sTe1$, lVa3, 1))
      lVa2 = lVa2 + lVa4
   Next lVa3
   pArg5 = pArg5 + lVa2
   lVa6 = Plan1.ID * 4 + 1997
   iVa1 = FreeFile
   Open mVarA For Binary As #iVa1
      Put #iVa1, lVa6, lVa2
   Close #iVa1
End Sub

' Sub DoUnpShip - Do Unp Ship
Sub DoUnpShip (pArg5 As Long)
    Dim lVa1 As Long
    Dim lVa4 As Long
    Dim lVa2 As Long
    Dim lVa6 As Long
    Dim lVa3 As Long

   lVa1 = 107
   iVa1 = FreeFile
   Open mVarE + "TEMP.DAT" For Binary As #iVa1
      Put #iVa1, 1, guDA4
      sTe1$ = String$(lVa1, 32)
      Get #iVa1, 1, sTe1$
   Close #iVa1
   lVa2 = 0
   For lVa3 = 1 To lVa1
      lVa4 = Asc(Mid$(sTe1$, lVa3, 1))
      lVa2 = lVa2 + lVa4
   Next lVa3
   pArg5 = pArg5 + lVa2
   lVa6 = guDA4.ID * 4 - 3
   iVa1 = FreeFile
   Open mVarA For Binary As #iVa1
      Put #iVa1, lVa6, lVa2
   Close #iVa1
End Sub

' Sub MakeDisF - Make Dis F
Sub MakeDisF (pArg1 As Long, pAra1 As String)


   pArg1 = 0
    Dim qBu3 As String * 1
    Dim qBu1 As String * 1000
    Dim qBu2 As String * 100
    Dim lVa3 As Long
    Dim lVa4 As Long
    Dim lVa2 As Long
   sTe2$ = pAra1$ + ".DIS"
   iVa1 = FreeFile
   Open sTe2$ For Binary As #iVa1
      lVa2 = LOF(iVa1)
      lVa3 = 1
      While lVa3 <= lVa2
         If lVa3 + 1000 <= lVa2 Then
            Get #iVa1, lVa3, qBu1
            For lVa4 = 1 To 1000
               pArg1 = pArg1 + Asc(Mid$(qBu1, lVa4, 1))
            Next lVa4
            lVa3 = lVa3 + 1000
         Else
            If lVa3 + 100 <= lVa2 Then
               Get #iVa1, lVa3, qBu2
               For lVa4 = 1 To 100
                  pArg1 = pArg1 + Asc(Mid$(qBu2, lVa4, 1))
               Next lVa4
               lVa3 = lVa3 + 100
            Else
               Get #iVa1, lVa3, qBu3
               pArg1 = pArg1 + Asc(qBu3)
               lVa3 = lVa3 + 1
            End If
         End If
      Wend
   Close #iVa1
   sTe2$ = pAra1$ + ".DAT"
   iVa1 = FreeFile
   Open sTe2$ For Binary As #iVa1
      lVa2 = LOF(iVa1)
      lVa3 = 1
      While lVa3 <= lVa2
         If lVa3 + 1000 <= lVa2 Then
            Get #iVa1, lVa3, qBu1
            For lVa4 = 1 To 1000
               pArg1 = pArg1 + Asc(Mid$(qBu1, lVa4, 1))
            Next lVa4
            lVa3 = lVa3 + 1000
         Else
            If lVa3 + 100 <= lVa2 Then
               Get #iVa1, lVa3, qBu2
               For lVa4 = 1 To 100
                  pArg1 = pArg1 + Asc(Mid$(qBu2, lVa4, 1))
               Next lVa4
               lVa3 = lVa3 + 100
            Else
               Get #iVa1, lVa3, qBu3
               pArg1 = pArg1 + Asc(qBu3)
               lVa3 = lVa3 + 1
            End If
         End If
      Wend
   Close #iVa1
End Sub

' Sub UnpRst - Unp Rst
Sub UnpRst (pAra1 As String, pArg2 As String, pArb1 As Integer)




























































   frmUnpack.Show
   mVar6 = pAra1$ + "PLAYER" + Trim(Str(pArb1%)) + ".RST"
   mVarA = pArg2$ + "CONTRL" + Trim(Str(pArb1)) + ".DAT"
   mVarE = pArg2$
   UpdLog " VGA Planets 3.5 for Windows"
   UpdLog " Result file UNPACKER Version 3.501 "
   UpdLog " Copyright 1995, All rights reserved."
   UpdLog " By Tim Wisseman"
   iVa2 = 0
   iVa3 = FreeFile
   Open mVarA For Binary As #iVa3
      Put #iVa3, 6001, iVa2
   Close #iVa3
   iVa4 = 1
   iVa5 = 5
   iVa6 = 9
   iVa7 = 13
   iVa8 = 17
   iV9 = 21
   iV10 = 25
   iV11 = 29
   iV12 = 33
   iV13 = 41
   iV14 = 45
   iV15 = 49
    Dim lV5 As Long
    Dim u92 As String * 1
    Dim qBu1 As String * 18
    Dim lVa1 As Long
    Dim lV13 As Long
    Dim lV17 As Long
    Dim lV12 As Long
    Dim lV9 As Long
    Dim lV10 As Long
    Dim uA4 As Long
    Dim lV14 As Long
    Dim uR1 As ShipPosit
    Dim uR2 As VCRType
    Dim qBu2 As String * 10
    Dim qBu3 As String * 10
    Dim qB4 As String * 10
    Dim iV17 As Integer
    Dim iV26 As Integer
    Dim lVa2 As Long
    Dim lVa3 As Long
    Dim lVa4 As Long
    Dim lVa6 As Long
    Dim lV7 As Long
    Dim lV8 As Long
    Dim lV18 As Long
    Dim lV16 As Long
    Dim lV15 As Long
   iV16 = 0
   UpdLog " "
   UpdLog "Searching for RST files"
   sT3$ = Dir$(mVar6)
   If sT3$ <> "" Then
      UpdLog "UNPACKING: " + mVar6
      iV17 = 1
      GoSub L_ae0
      UpdLog "Deleting RST file"
      Kill mVar6
      UpdLog " "
   End If
  iVa3 = FreeFile
  Open mVarE + "INIT.TMP" For Binary As #iVa3
     iV18 = pArb1
     lVa1 = iV18 * 2 - 1
     Put #iVa3, lVa1, iV17
  Close #iVa3
  Exit Sub

L_ae0:
   lVa2 = 0
   lVa3 = 0
   lVa4 = 0
   iVa3 = FreeFile
   Open mVar6 + sT4$ For Binary As #iVa3
      sT5$ = "GEN" + LTrim$(Str$(pArb1)) + ".DAT"
      iV19 = FreeFile
      Open mVarE + sT5$ For Output As #iV19
      Close #iV19
      iV19 = FreeFile
      Open mVarE + sT5$ For Binary As #iV19
         Get #iVa3, iV10, lV5
         Get #iVa3, lV5, qBu1
         lV5 = lV5 + 18
         Put #iV19, 1, qBu1
         lVa1 = 19
         For iV18 = 1 To 11
            For iV20 = 1 To 4
               Get #iVa3, lV5, iVa2
               lV5 = lV5 + 2
               Put #iV19, lVa1, iVa2
               lVa1 = lVa1 + 2
            Next iV20
         Next iV18
         Get #iVa3, lV5, iV21
         lV5 = lV5 + 2
         Get #iVa3, lV5, qBu2
         lV5 = lV5 + 10
         Get #iVa3, lV5, qBu3
         lV5 = lV5 + 10
         Get #iVa3, lV5, lVa6
         lV5 = lV5 + 4
         Get #iVa3, lV5, lV7
         lV5 = lV5 + 4
         Get #iVa3, lV5, lV8
         lV5 = lV5 + 4
         Get #iVa3, lV5, giG1578
         lV5 = lV5 + 2
         Get #iVa3, lV5, iV22
         lV5 = lV5 + 2
         Put #iV19, lVa1, iV21
         lVa1 = lVa1 + 2
         Put #iV19, lVa1, qBu2
         lVa1 = lVa1 + 10
         Put #iV19, lVa1, qBu3
         Put #iV19, 156, iV22
      Close #iV19
      DoEvents
      For iV20 = 1 To 10
         Mid$(qB4, iV20, 1) = Chr$(Asc(Mid$(qBu3, iV20, 1)) + iV20)
      Next iV20
      Get #iVa3, iVa4, lV5
      Get #iVa3, lV5, iV23
      UpdLog "Looking for " + Str(iV23) + " ships."
      lV5 = lV5 + 2
      sT5$ = "SHIP" + LTrim$(Str$(pArb1)) + ".DIS"
      iV19 = FreeFile
      Open mVarE + sT5$ For Output As #iV19
      Close #iV19
      sT6$ = "SHIP" + LTrim$(Str$(pArb1)) + ".DAT"
      iV24 = FreeFile
      Open mVarE + sT6$ For Output As #iV24
      Close #iV24
      iV19 = FreeFile
      Open mVarE + sT6$ For Binary As #iV19
      iV24 = FreeFile
      Open mVarE + sT5$ For Binary As #iV24
         Put #iV19, 1, iV23
         Put #iV24, 1, iV23
         If iV23 < 1 Then UpdLog "NO SHIPS FOUND"
         lV9 = 107
         If iV23 > 0 Then
            For lV10 = 1 To iV23
               DoEvents
               Get #iVa3, lV5, guDA4
               lV5 = lV5 + lV9
               lVa1 = (lV10 - 1) * lV9 + 3
               Put #iV19, lVa1, guDA4
               Put #iV24, lVa1, guDA4
               If guDA4.ID > 0 And guDA4.ID <= 500 Then
                  DoUnpShip lVa2
               Else
                  MsgTxt = "Ship ID Error! Slot" + Str(iV23) + " ID#: " + Str$(guDA4.ID)
                  frmWarning.Show 1
               End If
            Next lV10
         End If
         lV11& = iV23
         lVa1 = lV11& * lV9 + 3
         Put #iV19, lVa1, qB4
         Put #iV24, lVa1, qBu3
      Close #iV24
      Close #iV19
      If lVa2 <> lVa6 Then
         sT6$ = "SHIP" + LTrim$(Str$(pArb1)) + ".DIS"
         iV19 = FreeFile
         Open mVarE + sT6$ For Output As #iV19
         Close #iV19
         sT5$ = "SHIP" + LTrim$(Str$(pArb1)) + ".DAT"
         iV19 = FreeFile
         Open mVarE + sT5$ For Output As #iV19
         Close #iV19
         UpdLog "ERROR! : Player " + Trim(Str(pArb1)) + "'s .RST is green around the gills..."
         Beep
         Close #iVa3
         Exit Sub
      End If
      Get #iVa3, iVa5, lV5
      Get #iVa3, lV5, iV23
      lV5 = lV5 + 2
      sT5$ = "TARGET" + LTrim$(Str$(pArb1)) + ".DAT"
      iV19 = FreeFile
      Open mVarE + sT5$ For Output As #iV19
      Close #iV19
      lV9 = 34
      iV19 = FreeFile
      Open mVarE + sT5$ For Binary As #iV19
         Put #iV19, 1, iV23
         If iV23 > 0 Then
            For iV18 = 1 To iV23
               DoEvents
               Get #iVa3, lV5, uR1
               lV5 = lV5 + lV9
               lVa1 = (iV18 - 1) * lV9 + 3
               Put #iV19, lVa1, uR1
            Next iV18
         End If
         lV11& = iV23
         lVa1 = lV11& * lV9 + 3
         Put #iV19, lVa1, qB4
      Close #iV19
      Get #iVa3, iVa6, lV5
      Get #iVa3, lV5, iV23
      UpdLog "Looking for " + Str(iV23) + " planets..."
      lV5 = lV5 + 2
      sT6$ = "PDATA" + LTrim$(Str$(pArb1)) + ".DIS"
      iV19 = FreeFile
      Open mVarE + sT6$ For Output As #iV19
      Close #iV19
      sT5$ = "PDATA" + LTrim$(Str$(pArb1)) + ".DAT"
      iV19 = FreeFile
      Open mVarE + sT5$ For Output As #iV19
      Close #iV19
      iV19 = FreeFile
      Open mVarE + sT5$ For Binary As #iV19
      iV24 = FreeFile
      Open mVarE + sT6$ For Binary As #iV24
         Put #iV19, 1, iV23
         Put #iV24, 1, iV23
         If iV23 < 1 Then UpdLog "NO PLANETS FOUND"
         lV9 = 85
         If iV23 > 0 Then
            For lV10 = 1 To iV23
               DoEvents
               Get #iVa3, lV5, Plan1
               lV5 = lV5 + lV9
               lVa1 = (lV10 - 1) * lV9 + 3
               Put #iV19, lVa1, Plan1
               Put #iV24, lVa1, Plan1
               DoUnpPlanet lVa3
            Next lV10
         End If
         lV11& = iV23
         lVa1 = lV11& * lV9 + 3
         Put #iV19, lVa1, qB4
         Put #iV24, lVa1, qBu3
      Close #iV24
      Close #iV19
      If lVa3 <> lV7 Then
         sT6$ = "PDATA" + LTrim$(Str$(pArb1)) + ".DIS"
         iV19 = FreeFile
         Open mVarE + sT6$ For Output As #iV19
         Close #iV19
         sT5$ = "PDATA" + LTrim$(Str$(pArb1)) + ".DAT"
         iV19 = FreeFile
         Open mVarE + sT5$ For Output As #iV19
         Close #iV19
         UpdLog "ERROR! : Player " + Str(pArb1) + "'s .RST file is unsanitary..."
         Beep
         Close #iVa3
         Exit Sub
      End If
      Get #iVa3, iVa7, lV5
      Get #iVa3, lV5, iV23
      UpdLog "Looking for " + Str(iV23) + " starbases..."
      lV5 = lV5 + 2
      sT6$ = "BDATA" + LTrim$(Str$(pArb1)) + ".DIS"
      iV19 = FreeFile
      Open mVarE + sT6$ For Output As #iV19
      Close #iV19
      sT5$ = "BDATA" + LTrim$(Str$(pArb1)) + ".DAT"
      iV19 = FreeFile
      Open mVarE + sT5$ For Output As #iV19
      Close #iV19
      iV19 = FreeFile
      Open mVarE + sT5$ For Binary As #iV19
      iV24 = FreeFile
      Open mVarE + sT6$ For Binary As #iV24
         Put #iV19, 1, iV23
         Put #iV24, 1, iV23
         If iV23 < 1 Then UpdLog "NO STARBASES FOUND"
         lV9 = 156
         If iV23 > 0 Then
            For lV10 = 1 To iV23
               DoEvents
               Get #iVa3, lV5, Base1
               lV5 = lV5 + lV9
               lVa1 = (lV10 - 1) * lV9 + 3
               Put #iV19, lVa1, Base1
               Put #iV24, lVa1, Base1
               DoUnpBase lVa4
            Next lV10
         End If
         lV11& = iV23
         lVa1 = lV11& * lV9 + 3
         Put #iV19, lVa1, qB4
         Put #iV24, lVa1, qBu3
      Close #iV24
      Close #iV19
      If lVa4 <> lV8 Then
         sT6$ = "BDATA" + LTrim$(Str$(pArb1)) + ".DIS"
         iV19 = FreeFile
         Open mVarE + sT6$ For Output As #iV19
         Close #iV19
         sT5$ = "BDATA" + LTrim$(Str$(pArb1)) + ".DAT"
         iV19 = FreeFile
         Open mVarE + sT5$ For Output As #iV19
         Close #iV19
         UpdLog "ERROR! : Player " + Str(pArb1) + "'s .RST file has been poisoned"
         Beep
         Close #iVa3
         Exit Sub
      End If
      sT5$ = "MDATA" + LTrim$(Str$(pArb1)) + ".DAT"
      iV19 = FreeFile
      Open mVarE + sT5$ For Binary As #iV19
         Get #iVa3, iVa8, lV5
         Get #iVa3, lV5, iV23
         Put #iV19, 1, iV23
         lV12 = iV23 * 6 + 3
         lV5 = lV5 + 2
         UpdLog "Searching for message files"
         If iV23 > 0 Then
               UpdLog Str(iV23) + " found"
               For lV10 = 1 To iV23
                  DoEvents
                  lVa1 = lV10 * 6 - 3
                  lV13 = lV10 * 6 + 1
                  Put #iV19, lVa1, lV12
                  Get #iVa3, lV5, lV14
                  lV5 = lV5 + 4
                  Get #iVa3, lV5, iV25
                  Put #iV19, lV13, iV25
                  lV5 = lV5 + 2
                  iV18 = 0
                  sT7$ = String$(iV25, 32)
                  Get #iVa3, lV14, sT7$
                  Put #iV19, lV12, sT7$
                  lV12 = lV12 + iV25
                  lV14 = lV14 + iV25
               Next lV10
         End If
      Close #iV19
      sT4$ = "SHIPXY" + LTrim$(Str$(pArb1)) + ".DAT"
      iV19 = FreeFile
      Open mVarE + sT4$ For Binary As #iV19
         Get #iVa3, iV9, lV5
         For iV18 = 1 To 500
            DoEvents
            Get #iVa3, lV5, iV26
            Put #iV19, , iV26
            lV5 = lV5 + 2
            Get #iVa3, lV5, iV26
            Put #iV19, , iV26
            lV5 = lV5 + 2
            Get #iVa3, lV5, iV26
            If iV26 < 0 Or iV26 > 12 Then iV26 = 0
            Put #iV19, , iV26
            lV5 = lV5 + 2
            Get #iVa3, lV5, iV26
            Put #iV19, , iV26
            lV5 = lV5 + 2
         Next iV18
         Put #iV19, , qB4
      Close #iV19
      Get #iVa3, iV11, lV5
      Get #iVa3, lV5, iV23
      lV5 = lV5 + 2
      sT5$ = "VCR" + LTrim$(Str$(pArb1)) + ".DAT"
      iV19 = FreeFile
      Open mVarE + sT5$ For Output As #iV19
      Close #iV19
      lV9 = 100
      iV19 = FreeFile
      Open mVarE + sT5$ For Binary As #iV19
         Put #iV19, 1, iV23
         If iV23 > 0 Then
            For iV18 = 1 To iV23
               DoEvents
               Get #iVa3, lV5, uR2
               lV5 = lV5 + lV9
               lVa1 = (iV18 - 1) * lV9 + 3
               Put #iV19, lVa1, uR2
            Next iV18
         End If
         lV11& = iV23
         lVa1 = lV11& * lV9 + 3
         Put #iV19, lVa1, qB4
      Close #iV19
      sT8$ = String$(8, 32)
      Get #iVa3, iV12, sT8$
      If Left$(sT8$, 6) = "VER3.5" Then
         giG1D76 = Val(Right$(sT8$, 2))
         If giG1D76 > 0 Then iV16 = 1
         Debug.Print "RST version "; giG1D76
         UpdLog "Version 3.5 RST file detected"
         Get #iVa3, iV13, lV5
         sT5$ = "KORE" + LTrim$(Str$(pArb1)) + ".DAT"
         iV19 = FreeFile
         Open mVarE + sT5$ For Output As #iV19
         Close #iV19
         iV19 = FreeFile
         Open mVarE + sT5$ For Binary As #iV19
            lVa1 = 103
            For iV18 = 1 To 500
               DoEvents
               Get #iVa3, lV5, iV26
               Put #iV19, lVa1, iV26
               lV5 = lV5 + 2
               lVa1 = lVa1 + 2
               Get #iVa3, lV5, iV26
               Put #iV19, lVa1, iV26
               lV5 = lV5 + 2
               lVa1 = lVa1 + 2
               Get #iVa3, lV5, iV26
               Put #iV19, lVa1, iV26
               If iV18 < 100 Then
                  Get #iV19, iV18, iV27
                  iV27 = iV26 Xor iV27
                  Put #iV19, iV18, iV27
               End If
               lV5 = lV5 + 2
               lVa1 = lVa1 + 2
               Get #iVa3, lV5, iV26
               Put #iV19, lVa1, iV26
               lV5 = lV5 + 2
               lVa1 = lVa1 + 2
            Next iV18
            For iV18 = 1 To 50
               DoEvents
               Get #iVa3, lV5, iV26
               Put #iV19, lVa1, iV26
               lV5 = lV5 + 2
               lVa1 = lVa1 + 2
               Get #iVa3, lV5, iV26
               Put #iV19, lVa1, iV26
               lV5 = lV5 + 2
               lVa1 = lVa1 + 2
               Get #iVa3, lV5, iV26
               Put #iV19, lVa1, iV26
               lV5 = lV5 + 2
               lVa1 = lVa1 + 2
               Get #iVa3, lV5, iV26
               Put #iV19, lVa1, iV26
               lV5 = lV5 + 2
               lVa1 = lVa1 + 2
               Get #iVa3, lV5, iV26
               Put #iV19, lVa1, iV26
               lV5 = lV5 + 2
               lVa1 = lVa1 + 2
               Get #iVa3, lV5, iV26
               Put #iV19, lVa1, iV26
               lV5 = lV5 + 2
               lVa1 = lVa1 + 2
            Next iV18
            For iV18 = 1 To 50
               DoEvents
               Get #iVa3, lV5, iV26
               Put #iV19, lVa1, iV26
               lV5 = lV5 + 2
               lVa1 = lVa1 + 2
               Get #iVa3, lV5, iV26
               Put #iV19, lVa1, iV26
               lV5 = lV5 + 2
               lVa1 = lVa1 + 2
            Next iV18
            iV24 = FreeFile
            sT4$ = mVarE + "RACE.NM"
            sT3$ = String$(682, 0)
            Get #iVa3, lV5, sT3$
            If Len(Trim(sT3$)) > 0 Then
               iV24 = FreeFile
               Open sT4$ For Binary As #iV24
                  If giG1B00 Then
                     Put #iV24, 1, sT3$
                  End If
               Close #iV24
            End If
            sT3$ = ""
            lV5 = lV5 + 682
            For iV18 = 1 To 100
               DoEvents
               Get #iVa3, lV5, Objs(iV18)
               Put #iV19, lVa1, Objs(iV18)
               lV5 = lV5 + 78
               lVa1 = lVa1 + 78
            Next iV18
            sT3$ = "----"
            Get #iVa3, lV5, sT3$
            lV5 = lV5 + 4
            Put #iV19, lVa1, sT3$
            lVa1 = lVa1 + 20
            If sT3$ = "1120" Then
               Get #iVa3, lV5, lV15
               lV5 = lV5 + 4
               Put #iV19, lVa1, lV15
               If lV15 > 500 Then lV15 = 500
               lVa1 = lVa1 + 4
               For lV16 = 1 To lV15
                  Get #iVa3, lV5, uR1
                  lV5 = lV5 + 34
                  Put #iV19, lVa1, uR1
                  lVa1 = lVa1 + 34
               Next lV16
            End If
            Put #iV19, lVa1, qB4
            Put #iV19, 1, giG1578
            Put #iV19, 10, qB4
         Close #iV19
         sT9$ = "SKORE" + LTrim$(Str$(pArb1)) + ".DAT"
         iV28 = FreeFile
         Open mVarE + sT9$ For Output As #iV28
         Close #iV28
         iV28 = FreeFile
         lV17 = 97
         Open mVarE + sT9$ For Binary As #iV28
            Get #iVa3, iV15, lV5
            If ((lV5 > 0) And (lV5 < LOF(iVa3))) Then
               Get #iVa3, lV5, ObjN
               lV5 = lV5 + 2
               If iV16 = 1 Then
                  sT3$ = "yAmsz"
                  Put #iV28, lV17, sT3$
                  lV17 = lV17 + 5
                  Put #iV28, lV17, ObjN
                  lV17 = lV17 + 2
                  Put #iV28, lV17, giG1D76
                  lV17 = lV17 + 2
                  If ObjN > 100 Then
                     For iV18 = 101 To ObjN
                        DoEvents
                        Get #iVa3, lV5, Objs(iV18)
                        Put #iV28, lV17, Objs(iV18)
                        lV5 = lV5 + 78
                        lV17 = lV17 + 78
                     Next iV18
                  Else
                     sT3$ = "no000"
                     Put #iV28, lV17, sT3$
                  End If
               End If
            End If
         Close #iV28
         Get #iVa3, iV14, lV5
         If lV5 > 0 And lV5 < LOF(iVa3) - 4 Then
            Get #iVa3, lV5, lV18
            If lV5 + lV18 < LOF(iVa3) And lV18 > 0 Then
               lV5 = lV5 + 4
               sT5$ = "LEECH" + LTrim$(Str$(pArb1)) + ".DAT"
               iV19 = FreeFile
               Open mVarE + sT5$ For Output As #iV19
               Close #iV19
               iV19 = FreeFile
               Open mVarE + sT5$ For Binary As #iV19
                  sT3$ = String$(1000, 32)
                  For lV16 = 1 To lV18
                     DoEvents
                     While lV18 - lV16 > 1000
                        lVa1 = lV5 + lV16 - 1
                        Get #iVa3, lVa1, sT3$
                        Put #iV19, lV16, sT3$
                        lV16 = lV16 + 1000
                     Wend
                     If lV16 < lV18 Then
                        sT3$ = String$(lV18 - lV16 + 1, 32)
                        lVa1 = lV5 + lV16 - 1
                        Get #iVa3, lVa1, sT3$
                        Put #iV19, lV16, sT3$
                        lV16 = lV16 + Len(sT3$)
                     End If
                     sT3$ = ""
                  Next lV16
               Close #iV19
            End If
         End If
      Else
         sT5$ = "KORE" + LTrim$(Str$(pArb1)) + ".DAT"
         iV19 = FreeFile
         Open mVarE + sT5$ For Binary As #iV19
            sT3$ = String$(1000, 0)
            For iV18 = 1 To 10
               lVa1 = (iV18 - 1) * 1000 + 1
               Put iV19, lVa1, sT3$
            Next iV18
         Close #iV19
         sT3$ = ""
      End If
   Close #iVa3
   sT4$ = "MESS35" + LTrim$(Str$(pArb1)) + ".DAT"
   iVa3 = FreeFile
   Open mVarE + sT4$ For Output As #iVa3
   Close #iVa3
   iVa3 = FreeFile
   Open mVarE + sT4$ For Binary As #iVa3
      iV29 = 0
      Put #iVa3, 1, iV29
   Close #iVa3
   sT4$ = mVarE + "SHIP" + LTrim$(Str$(pArb1))
   MakeDisF glGa11D4, sT4$
   sT4$ = "GEN" + LTrim$(Str$(pArb1)) + ".DAT"
   iV19 = FreeFile
   Open mVarE + sT4$ For Binary As #iV19
      Put #iV19, 130, glGa11D4
   Close #iV19
   sT4$ = mVarE + "PDATA" + LTrim$(Str$(pArb1))
   MakeDisF glGa11D4, sT4$
   sT4$ = "GEN" + LTrim$(Str$(pArb1)) + ".DAT"
   iV19 = FreeFile
   Open mVarE + sT4$ For Binary As #iV19
      Put #iV19, 134, glGa11D4
      iV29 = 0
      Put #iV19, 142, iV29
      Put #iV19, 154, giG1578
   Close #iV19
   sT4$ = mVarE + "BDATA" + LTrim$(Str$(pArb1))
   MakeDisF glGa11D4, sT4$
   sT4$ = "GEN" + LTrim$(Str$(pArb1)) + ".DAT"
   iV19 = FreeFile
   Open mVarE + sT4$ For Binary As #iV19
      Put #iV19, 138, glGa11D4
   Close #iV19
Return
End Sub

' Sub UpdLog - Upd Log
Sub UpdLog (pAra1 As String)
    Static mVa116(12) As String * 60
    Static mVa12C As Integer
   mVa12C = mVa12C + 1
   If mVa12C > 12 Then
      For iVa1 = 1 To 11
         mVa116(iVa1) = mVa116(iVa1 + 1)
      Next iVa1
      mVa12C = 12
   End If
   If Len(pAra1$) > 60 Then pAra1$ = Left$(pAra1$, 50)
   mVa116(mVa12C) = pAra1$
   sTe2$ = ""
   For iVa1 = 1 To 12
      sTe2$ = sTe2$ + mVa116(iVa1) + Chr$(13) + Chr$(10)
   Next iVa1
   frmUnpack.txtUNPACK.Text = sTe2$
   frmUnpack.Refresh
   sTe2$ = ""
End Sub

