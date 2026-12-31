' --------------------------------------------------------------------------
' LOADDATA.BAS - Game data loaders, race/mission lookups, and form synchronization
' --------------------------------------------------------------------------
DefInt A-Z
' Sub XGetNotePl - XGet Note Pl
Sub XGetNotePl (pArgI01 As Integer)
    Dim lVal2 As Long
    Dim lVal1 As Long
   lVal1 = pArgI01
   lVal2 = (lVal1 - 1) * 200 + 100001
   sText1$ = String$(200, 32)
   Put giG128A(3), lVal2, sText1$
End Sub

' Sub XLoadEn - XLoad En
Sub XLoadEn (pArgI01 As Integer, pArgI2 As Integer)
   If pArgI01 < 1 Or pArgI01 > 9 Then Sig 1
   If pArgI2 = 0 Then
      iVal3 = 66
      sText1$ = gs11F6 + "ENGSPEC.DAT"
      If Len(Dir$(sText1$)) = 0 Then sText1$ = gsGa11F2 + "ENGSPEC.DAT"
      iVal4 = FreeFile
      Open sText1$ For Binary As #iVal4
         For iVal5 = 1 To 9
           iVal6 = (iVal5 - 1) * iVal3 + 1
           Get #iVal4, iVal6, gu1176(iVal5)
         Next iVal5
      Close #iVal4
   Else
      guGaF0C = gu1176(pArgI01)
   End If
End Sub

' Sub XLoadHul - XLoad Hul
Sub XLoadHul (pArgI01 As Integer, pArgI2 As Integer)
   If pArgI01 < 1 Then Exit Sub
   If pArgI2 = 0 Then
       sText1$ = gs11F6 + "HULLSPEC.DAT"
       If Len(Dir$(sText1$)) = 0 Then
          sText1$ = gsGa11F2 + "HULLSPEC.DAT"
          iVal3 = 1
       End If
       iVal4 = FreeFile
       iVal5 = 60
       Open sText1$ For Binary As #iVal4
          For iVal6 = 1 To 105
             iVal7 = (iVal6 - 1) * iVal5 + 1
             Get #iVal4, iVal7, gu11A6(iVal6)
          Next iVal6
          If iVal3 = 1 Then
             gu11A6(88).Nm = "GUARDIAN CLASS DESTROYER  "
             gu11A6(65).Nm = "TOPAZ CLASS GUNBOAT  "
             gu11A6(104).Pic = 152
             gu11A6(105).Pic = 153
          End If
       Close #iVal4
   Else
      giGa11F0 = pArgI01
      guGaE80 = gu11A6(pArgI01)
   End If
End Sub

' Sub XLoadWorldD - XLoad World D
Sub XLoadWorldD ()
    Dim lVal2 As Long
    Dim lVal9 As Long
    Dim lVal6 As Long
    Dim lVal1 As Long
    Dim iVal7 As Integer
    Dim fVal2 As Single
    Dim fVal1 As Single
    Dim lVal3 As Long
    Dim lVal4 As Long
    Dim lVal5 As Long
    Dim lVal8 As Long






























































   For lVal1 = 1 To 500
      giGa1130(lVal1) = 0
      giGa1102(lVal1) = 0
      giGa10EC(lVal1) = 0
      giGa1146(lVal1) = 0
      glG1D7C(lVal1) = 0
   Next lVal1
   giGa111A = 0
   giGa1118 = 0
   giG128A(3) = FreeFile
   sText1$ = "NOTES" + LTrim$(Str(gi10EA)) + ".DAT"
   Open gs11F6 + sText1$ For Binary Shared As giG128A(3)
   If LOF(giG128A(3)) < 190000 Then
      sTex2$ = String$(1000, 32)
      For lVal1 = 1 To 200
         lVal2 = (lVal1 - 1) * 1000 + 1
         Put giG128A(3), lVal2, sTex2$
      Next lVal1
   End If
   If LOF(giG128A(3)) < 201001 Then iVal1 = 1
   If iVal1 = 0 Then
      sTex2$ = String$(1155, 0)
      Get giG128A(3), 200001, sTex2$
      For lVal1 = 1 To 500
         giG1B42(lVal1) = Asc(Mid$(sTex2$, lVal1, 1))
      Next lVal1
      For lVal1 = 0 To 15
         gqG1B2C(lVal1) = Mid$(sTex2$, 501 + (lVal1 * 40), 40)
      Next lVal1
      For lVal1 = 1 To 11
         giG1B14(lVal1) = Asc(Mid$(sTex2$, 1140 + lVal1, 1))
      Next lVal1
   Else
      For lVal1 = 1 To 500
         giG1B42(lVal1) = 0
      Next lVal1
      For lVal1 = 1 To 11
         giG1B14(lVal1) = 12
      Next lVal1
      giG1B14(gi10EA) = 10
      For lVal1 = 0 To 15
         gqG1B2C(lVal1) = "Color " + Str$(lVal1)
      Next lVal1
   End If
   If LOF(giG128A(3)) > 201166 Then
      Get giG128A(3), 201156, gqG1B72
   Else
      gqG1B72 = String$(500, 0)
   End If
   giG128A(6) = FreeFile
   Open gs11F6 + "TEMP.DAT" For Binary Lock Write As giG128A(6)
   giG128A(7) = FreeFile
   sText1$ = gs11F6 + "CONTRL" + Trim(Str(gi10EA)) + ".DAT"
   Open sText1$ For Binary Lock Read Write As giG128A(7)
   sTex3$ = gs11F6 + "PLANET.NM"
   If Len(Dir$(sTex3$)) = 0 Then sTex3$ = gsGa11F2 + "PLANET.NM"
   giG128A(8) = FreeFile
   Open sTex3$ For Binary Shared As giG128A(8)
   iVal2 = FreeFile
   sTex3$ = "PREF" + Trim$(Str$(gi10EA)) + ".DAT"
   Debug.Print "P Path1 = "; gs11F6 + sTex3$
   Open gs11F6 + sTex3$ For Binary Shared As #iVal2
      If LOF(iVal2) > 10 Then
         Get #iVal2, , giG14E4
         Get #iVal2, , giG14E2
         For lVal1 = 1 To 23
            Get #iVal2, , Px(lVal1)
            Get #iVal2, , Py(lVal1)
            Get #iVal2, , glGa1248(lVal1)
            Get #iVal2, , glGa125E(lVal1)
         Next lVal1
         Debug.Print "Load Race pingw(1) INCLOSE ="; glGa1248(1)
         Get #iVal2, , giG16C0
         Get #iVal2, , giG16C2
         Get #iVal2, , giG16C4
         Get #iVal2, , giG16AE
         Get #iVal2, , giG16A4
         For lVal1 = 1 To 6
            Get #iVal2, , giG16C8(lVal1)
         Next lVal1
         Get #iVal2, , giG16DE
         Get #iVal2, , giG1AF8
         Get #iVal2, , giG1AFA
         Get #iVal2, , giG1AFC
         Get #iVal2, , giG1AFE
         For lVal1 = 1 To 23
            Get #iVal2, , giGa1274(lVal1)
         Next lVal1
         Get #iVal2, , giG1B06
         Get #iVal2, , giG1B08
         Get #iVal2, , giG1B0A
         Get #iVal2, , giG1B0C
         Get #iVal2, , giG1B0E
         Get #iVal2, , giG1B10
         Get #iVal2, , giG1B12
         Get #iVal2, , glG12B6
         Get #iVal2, , glG12BA
         Get #iVal2, , giG1D66
         Get #iVal2, , giG1D68
         Get #iVal2, , giG1D9C
      Else
         giG14E4 = True
         giG14E2 = True
         giG16C0 = 1
         giG1B10 = True
         giG1B12 = True
         giG1B0E = True
      End If
   Close #iVal2
   If giG1D66 = 13 Then
      frmbutbar.Tips1.Enabled = False
      frmPlanet.Tips1.Enabled = False
      frmSbase.Tips1.Enabled = False
      frmShip.Tips1.Enabled = False
   Else
      frmbutbar.Tips1.Enabled = True
      frmPlanet.Tips1.Enabled = True
      frmSbase.Tips1.Enabled = True
      frmShip.Tips1.Enabled = True
   End If
   If giG1D68 <> 0 And giG1D68 <> 1 Then giG1D68 = 1
   If glG12B6 < 500 Or glG12B6 > 4500 Then glG12B6 = 2000
   If glG12BA < 500 Or glG12BA > 4500 Then glG12BA = 2000
   If giG1B12 <> 0 Then giG1B12 = True
   If giG1B06 = 666 Then
      giG1B06 = True
   Else
      giG1B06 = False
   End If
   If giG1AFE <> 0 And giG1AFE <> 2 Then
      giG1AFE = 0
   End If
   For lVal1 = 1 To 23
      If giGa1274(lVal1) <> 0 And giGa1274(lVal1) <> 2 Then giGa1274(lVal1) = 0
   Next lVal1
   If giG16C0 > 1000 Or giG16C0 < 1 Then
      giG16C0 = 1
   End If
   frmRace.server.Interval = giG16C0
   If giG16A4 > 6 Then giG16A4 = 6
   If giG16A4 < 1 Then giG16A4 = 1
   If giG16C2 > 1 Then giG16C2 = 1
   If giG16C2 < 0 Then giG16C2 = 0
   For lVal1 = 1 To 6
      If giG16C8(lVal1) < 60 Then giG16C8(lVal1) = 100
      If giG16C8(lVal1) > 200 Then giG16C8(lVal1) = 100
   Next lVal1
   lVal3 = Screen.Width - 500
   lVal4 = Screen.Height - 500
   For lVal1 = 1 To 23
      If Px(lVal1) > lVal3 Or Py(lVal1) > lVal4 Then
         Px(lVal1) = 0
         Py(lVal1) = 0
      End If
      If Px(lVal1) < 0 Then
         Px(lVal1) = 0
      End If
      If Py(lVal1) < 0 Then
         Py(lVal1) = 0
      End If
      If glGa1248(lVal1) < 10 Or glGa1248(lVal1) > 2000000 Then
         glGa1248(lVal1) = 0
         glGa125E(lVal1) = 0
      End If
      If glGa125E(lVal1) < 10 Or glGa125E(lVal1) > 2000000 Then
         glGa1248(lVal1) = 0
         glGa125E(lVal1) = 0
      End If
   Next lVal1
   Debug.Print "Load Race A pingw(1)="; glGa1248(1)
   frmPlanet.WindowState = giGa1274(1)
   Debug.Print "Load Race B pingw(1)="; glGa1248(1)
   If frmPlanet.WindowState = 0 Then
      frmPlanet.Move Px(1), Py(1)
      Debug.Print "Load Race C pingw(1)="; glGa1248(1)
      If glGa1248(1) > 100 Then
         frmPlanet.Height = glGa125E(1)
         frmPlanet.Width = glGa1248(1)
         Debug.Print "Load Race pingw(1)="; glGa1248(1)
      Else
         frmPlanet.cmdNorm = True
      End If
   End If
   frmShip.WindowState = giGa1274(5)
   If frmShip.WindowState = 0 Then
      frmShip.Move Px(5), Py(5)
      If glGa1248(5) > 100 Then
         Ans = -999
         frmShip.Height = glGa125E(5)
         frmShip.Width = glGa1248(5)
         Ans = 0
      Else
         frmShip.cmdNorm = True
      End If
   End If
   frmSbase.WindowState = giGa1274(6)
   If frmSbase.WindowState = 0 Then
      frmSbase.Move Px(6), Py(6)
      If glGa1248(6) > 100 Then
         frmSbase.Height = glGa125E(6)
         frmSbase.Width = glGa1248(6)
      Else
         frmSbase.cmdNorm = True
      End If
   End If
   frmRace.WindowState = giGa1274(21)
   If frmRace.WindowState = 0 Then
      frmRace.Move Px(21), Py(21)
      If glGa1248(21) > 100 Then
         frmRace.Height = glGa125E(21)
         frmRace.Width = glGa1248(21)
      Else
         frmRace.cmdNorm = True
      End If
   End If
   lVal5 = 0
   sTex3$ = gs11F6 + "XYPLAN.DAT"
   If Len(Dir$(sTex3$)) = 0 Then sTex3$ = gsGa11F2 + "XYPLAN.DAT"
   iVal3 = FreeFile
   Open sTex3$ For Binary As iVal3
      For lVal1 = 1 To 500
         lVal2 = lVal1 * 6 - 5
         iVal4 = lVal1 * 6 - 3
         Get #iVal3, lVal2, giGa104C(lVal1)
         Get #iVal3, iVal4, giGa1062(lVal1)
         lVal5 = lVal5 + giGa104C(lVal1)
      Next lVal1
   Close iVal3
   If lVal5 <> 998681 Then
      sTex4$ = "DATA file XYPLAN.DAT has been tampered with." + Chr(13)
      sTex4$ = sTex4$ + "     Program terminated."
      ListErrM sTex4$
   End If
   ReadTorp 1, 0
   ReadBeam 1, 0
   XLoadHul 1, 0
   XLoadEn 1, 0
   sText1$ = "SHIPXY" + LTrim$(Str(gi10EA)) + ".DAT"
   ClearAllData iVal5%, sText1$
   If iVal5% = 0 Then
      sTex4$ = "File Not Found!" + Chr(13) + sText1$ + " is missing."
      ListErrM sTex4$
   End If
   iVal3 = FreeFile
   Open gs11F6 + sText1$ For Binary As #iVal3
      For lVal1 = 1 To 500
         Get #iVal3, , giGa1092(lVal1)
         Get #iVal3, , giGa10A8(lVal1)
         Get #iVal3, , giGa10BE(lVal1)
         Get #iVal3, , giGa10D4(lVal1)
         If giGa10BE(lVal1) > 12 Or giGa10BE(lVal1) < 0 Then giGa10BE(lVal1) = 0
         If Abs(giGa10A8(lVal1)) > 10000 Then giGa10A8(lVal1) = 0
         If Abs(giGa1092(lVal1)) > 10000 Then giGa1092(lVal1) = 0
         If Abs(giGa10D4(lVal1)) > 10000 Then giGa10D4(lVal1) = 0
         If giGa10BE(lVal1) > 0 Then giG1D70 = lVal1
      Next lVal1
   Close #iVal3
   For lVal1 = 1 To 500
      giGa10EC(lVal1) = 0
   Next lVal1
   sText1$ = "SHIP" + LTrim$(Str(gi10EA)) + ".DAT"
   ClearAllData iVal5%, sText1$
   If iVal5% = 0 Then
      sTex4$ = "File Not Found!" + Chr(13) + sText1$ + " is missing."
      ListErrM sTex4$
   End If
   giG128A(1) = FreeFile
   Open gs11F6 + sText1$ For Binary Shared As giG128A(1)
   Get giG128A(1), 1, iVal6
   iVal3 = FreeFile
   For iVal7 = 1 To 500
      If giGa10BE(iVal7) = gi10EA Then giGa10BE(iVal7) = 0
   Next iVal7
   If iVal6 > 0 Then
      For iVal7 = 1 To iVal6
         ReadSurf iVal7
         giGa10EC(guDA4.ID) = iVal7
         giGa10BE(guDA4.ID) = guDA4.Race
         If guDA4.ID > giG1D70 Then giG1D70 = guDA4.ID
         giGa1092(guDA4.ID) = guDA4.XPosn
         giGa10A8(guDA4.ID) = guDA4.YPosn
         giG134E(guDA4.ID) = guDA4.XDis
         giG1364(guDA4.ID) = guDA4.YDis
         If guDA4.ID > 0 And guDA4.Hull > 0 And guDA4.Hull < 255 Then
            iVal8 = Asc(Mid$(gqG1B72, guDA4.ID, 1))
            If iVal8 = 0 Then
               Mid$(gqG1B72, guDA4.ID, 1) = Chr$(guDA4.Hull)
            End If
            If iVal8 <> guDA4.Hull Then
               XGetNotePl guDA4.ID
               Mid$(gqG1B72, guDA4.ID, 1) = Chr$(guDA4.Hull)
            End If
         End If
      Next iVal7
   End If
   If giG1D70 > 500 Then giG1D70 = 500
   For lVal1 = 1 To 500
      giGa1102(lVal1) = 0
      giGa1078(lVal1) = 0
   Next lVal1
   gqG1904 = String$(500, 0)
   sText1$ = "PDATA" + LTrim$(Str(gi10EA)) + ".DAT"
   ClearAllData iVal5%, sText1$
   If iVal5% = 0 Then
      sTex4$ = "File Not Found!" + Chr(13) + sText1$ + " is missing."
      ListErrM sTex4$
   End If
   giG128A(4) = FreeFile
   Open gs11F6 + sText1$ For Binary Shared As giG128A(4)
   Get giG128A(4), 1, iVal9
   If iVal9 > 0 Then
      For iVal7 = 1 To iVal9
         ReadShipPos iVal7
         giGa1102(Plan1.ID) = iVal7
         giGa1078(Plan1.ID) = Plan1.Race
         If Plan1.Native > 0 Then
           If Plan1.NatRace < 11 And Plan1.NatRace > 0 Then
              Mid$(gqG1904, Plan1.ID, 1) = Chr$(Plan1.NatRace)
           End If
         End If
      Next iVal7
   End If
   For lVal1 = 1 To 500
      giGa1146(lVal1) = 0
   Next lVal1
   sText1$ = "BDATA" + LTrim$(Str(gi10EA)) + ".DAT"
   ClearAllData iVal5%, sText1$
   If iVal5% = 0 Then
      sTex4$ = "File Not Found!" + Chr(13) + sText1$ + " is missing."
      ListErrM sTex4$
   End If
   giG128A(5) = FreeFile
   Open gs11F6 + sText1$ For Binary Shared As giG128A(5)
   Get giG128A(5), 1, iVal10
   giG1D72 = 0
   If iVal10 > 0 Then
      For iVal7 = 1 To iVal10
         PrepRace iVal7
         giGa1146(Base1.ID) = iVal7
         If Base1.ID > giG1D72 Then giG1D72 = Base1.ID
      Next iVal7
   End If
   If giG1D72 > 500 Then giG1D72 = 500
   For lVal1 = 1 To 50
      giG134E(lVal1) = 0
      giG1364(lVal1) = 0
   Next lVal1
   sText1$ = "TARGET" + LTrim$(Str(gi10EA)) + ".DAT"
   ClearAllData iVal5%, sText1$
   If iVal5% = 0 Then
      sTex4$ = "File Not Found!" + Chr(13) + sText1$ + " is missing."
      ListErrM sTex4$
   End If
   iVal3 = FreeFile
   lVal6 = 34
   Open gs11F6 + sText1$ For Binary Shared As #iVal3
      Get #iVal3, 1, giGa11DE
      For lVal1 = 1 To giGa11DE
         lVal2 = (lVal1 - 1) * lVal6 + 3
         Get #iVal3, lVal2, guGaF50(lVal1)
         fVal1 = guGaF50(lVal1).Warp * guGaF50(lVal1).Warp
         iVal11 = guGaF50(lVal1).Hull
         If iVal11 = 44 Or iVal11 = 45 Or iVal11 = 46 Then iVal12 = iVal12 * 2
         fVal2 = guGaF50(lVal1).Heading
         If fVal2 >= 0 Then
            fVal2 = fVal2 * .017453
            giG134E(guGaF50(lVal1).ID) = Sin(fVal2) * fVal1
            giG1364(guGaF50(lVal1).ID) = Cos(fVal2) * fVal1
         End If
         If guGaF50(lVal1).ID > 0 And iVal11 > 0 And iVal11 < 255 Then
            iVal8 = Asc(Mid$(gqG1B72, guGaF50(lVal1).ID, 1))
            If iVal8 = 0 Then
               Mid$(gqG1B72, guGaF50(lVal1).ID, 1) = Chr$(iVal11)
            End If
            If iVal8 <> iVal11 Then
               XGetNotePl guGaF50(lVal1).ID
               Mid$(gqG1B72, guGaF50(lVal1).ID, 1) = Chr$(iVal11)
            End If
         End If
      Next lVal1
   Close #iVal3
   giG128A(2) = FreeFile
   sText1$ = "AUTO" + LTrim$(Str(gi10EA)) + ".DAT"
   lVal6 = 8
   Open gs11F6 + sText1$ For Binary Shared As giG128A(2)
   If LOF(giG128A(2)) < 1000 Then
      For lVal1 = 1 To 500
         lVal2 = (lVal1 - 1) * lVal6 + 3
         Put giG128A(2), lVal2, guGaF68
      Next lVal1
      lVal6 = 48
      For lVal1 = 1 To 6
         guF72.Used(lVal1) = 0
         guF72.XPos(lVal1) = 0
         guF72.YPos(lVal1) = 0
         guF72.Mission(lVal1) = 0
         guF72.AuxMission(lVal1) = 0
         guF72.FCode(lVal1) = "   "
         guF72.Warp(lVal1) = 0
         guF72.Repeat(lVal1) = 0
      Next lVal1
      For lVal1 = 1 To 500
         lVal7& = lVal1
         lVal2 = (lVal7& - 1) * lVal6 + 3 + 4010
         Put giG128A(2), lVal2, guF72
      Next lVal1
   End If
   For iVal13 = 1 To 500
      If giGa10BE(iVal13) > 0 Then
         For iVal14 = 1 To 500
            If giGa1092(iVal13) = giGa104C(iVal14) Then
               If giGa10A8(iVal13) = giGa1062(iVal14) Then
                   giGa1130(iVal13) = 1
                   If giGa10BE(iVal13) = gi10EA Then giGa1130(iVal13) = 2
               End If
            End If
         Next iVal14
      End If
   Next iVal13
   sTex3$ = gs11F6 + "TRUEHULL.DAT"
   If Len(Dir$(sTex3$)) = 0 Then
      sTex3$ = gsGa11F2 + "TRUEHULL.DAT"
   End If
   iVal3 = FreeFile
   Open sTex3$ For Binary As #iVal3
      For lVal1 = 1 To 20
         lVal2 = (lVal1 - 1) * 2 + (gi10EA - 1) * 40 + 1
         Get #iVal3, lVal2, giGa115C(lVal1)
      Next lVal1
   Close #iVal3
   frmRacePick.Hide
   frmRace.Show
   LoadToolbar
   iVal5 = 0
   For lVal1 = 1 To 500
      If giGa1102(lVal1) > 0 And giGa1078(lVal1) = gi10EA Then
         iVal5 = 1
         Exit For
      End If
   Next lVal1
   If iVal5 = 0 Then
      frmRace.cmdPlanet.Enabled = False
   Else
      frmRace.cmdPlanet.Enabled = True
   End If
   iVal5 = 0
   For lVal1 = 1 To 500
      If giGa10BE(lVal1) = gi10EA Then
         iVal5 = 1
         Exit For
      End If
   Next lVal1
   If iVal5 = 0 Then
      frmRace.cmdShip.Enabled = False
   Else
      frmRace.cmdShip.Enabled = True
   End If
   iVal5 = 0
   For lVal1 = 1 To 500
      If giGa1102(lVal1) > 0 And giGa1146(lVal1) > 0 And giGa1078(lVal1) = gi10EA Then
         iVal5 = 1
         Exit For
      End If
   Next lVal1
   If iVal5 = 0 Then
      frmRace.cmdBase.Enabled = False
   Else
      frmRace.cmdBase.Enabled = True
   End If
   iVal2 = FreeFile
   sTex3$ = "KORE" + LTrim$(Str$(gi10EA)) + ".DAT"
   Open gs11F6 + sTex3$ For Binary Shared As #iVal2
      lVal2 = 103
      For lVal1 = 1 To 500
         Get #iVal2, lVal2, giG12DE(lVal1)
         If giG12DE(lVal1) > 10000 Then giG12DE(lVal1) = 10000
         If giG12DE(lVal1) < 0 Then giG12DE(lVal1) = 0
         lVal2 = lVal2 + 2
         Get #iVal2, lVal2, giG12F4(lVal1)
         If giG12F4(lVal1) > 10000 Then giG12F4(lVal1) = 10000
         If giG12F4(lVal1) < 0 Then giG12F4(lVal1) = 0
         lVal2 = lVal2 + 2
         Get #iVal2, lVal2, Cnt13A(lVal1)
         If Cnt13A(lVal1) > 3000 Then Cnt13A(lVal1) = 3000
         If Cnt13A(lVal1) < 0 Then Cnt13A(lVal1) = 0
         lVal2 = lVal2 + 2
         Get #iVal2, lVal2, giG1320(lVal1)
         lVal2 = lVal2 + 2
         If giG1320(lVal1) > 12 Or giG1320(lVal1) < 0 Then
            giG1320(lVal1) = 0
            giG12F4(lVal1) = 0
            giG12DE(lVal1) = 0
            Cnt13A(lVal1) = 0
         End If
         If giG1320(lVal1) > 0 Then giG1D6E = lVal1
      Next lVal1
      For lVal1 = 1 To 50
         Get #iVal2, lVal2, giG137A(lVal1)
         If giG137A(lVal1) > 10000 Then giG137A(lVal1) = 10000
         If giG137A(lVal1) < 0 Then giG137A(lVal1) = 0
         lVal2 = lVal2 + 2
         Get #iVal2, lVal2, giG1390(lVal1)
         If giG1390(lVal1) > 10000 Then giG1390(lVal1) = 10000
         If giG1390(lVal1) < 0 Then giG1390(lVal1) = 0
         lVal2 = lVal2 + 2
         Get #iVal2, lVal2, giG13A6(lVal1)
         If giG13A6(lVal1) > 3000 Then giG13A6(lVal1) = 3000
         If giG13A6(lVal1) < 0 Then giG13A6(lVal1) = 0
         lVal2 = lVal2 + 2
         Get #iVal2, lVal2, giG13BC(lVal1)
         lVal2 = lVal2 + 2
         Get #iVal2, lVal2, giG13D2(lVal1)
         lVal2 = lVal2 + 2
         Get #iVal2, lVal2, giG13E8(lVal1)
         lVal2 = lVal2 + 2
         If giG13D2(lVal1) > 30 Or giG13D2(lVal1) < 0 Or giG13BC(lVal1) < 0 Or giG13BC(lVal1) > 3000 Then
            giG13D2(lVal1) = 0
            giG13A6(lVal1) = 0
            giG137A(lVal1) = 0
            giG1390(lVal1) = 0
            giG13E8(lVal1) = 0
         End If
         fVal1 = giG13D2(lVal1) * giG13D2(lVal1)
         fVal2 = giG13E8(lVal1)
         fVal2 = fVal2 * .017453
         giG13FE(lVal1) = Sin(fVal2) * fVal1
         giG1414(lVal1) = Cos(fVal2) * fVal1
         If giG13A6(lVal1) > 0 And giG13BC(lVal1) > 0 Then giG1D6C = lVal1
      Next lVal1
      For lVal1 = 1 To 50
         Get #iVal2, lVal2, giG142A(lVal1)
         If giG142A(lVal1) > 10000 Then giG142A(lVal1) = 10000
         If giG142A(lVal1) < 0 Then giG142A(lVal1) = 0
         lVal2 = lVal2 + 2
         Get #iVal2, lVal2, giG1440(lVal1)
         If giG1440(lVal1) > 10000 Then giG1440(lVal1) = 10000
         If giG1440(lVal1) < 0 Then giG1440(lVal1) = 0
         If giG142A(lVal1) > 0 And giG1440(lVal1) > 0 Then giG1D74 = lVal1
         lVal2 = lVal2 + 2
      Next lVal1
      For lVal1 = 1 To 100
         Get #iVal2, lVal2, Objs(lVal1)
         If Objs(lVal1).X > 10000 Then Objs(lVal1).X = 10000
         If Objs(lVal1).X < 0 Then Objs(lVal1).X = 0
         If Objs(lVal1).Y > 10000 Then Objs(lVal1).Y = 10000
         If Objs(lVal1).Y < 0 Then Objs(lVal1).Y = 0
         lVal2 = lVal2 + 78
         If Objs(lVal1).Warp > 54 Then Objs(lVal1).Warp = 54
         If Objs(lVal1).Warp < -54 Then Objs(lVal1).Warp = -54
         fVal1 = Objs(lVal1).Warp * Objs(lVal1).Warp
         fVal2 = Objs(lVal1).Heading
         fVal2 = fVal2 * .017453
         giGa1020(lVal1) = Sin(fVal2) * fVal1
         giGa1036(lVal1) = Cos(fVal2) * fVal1
         If Objs(lVal1).ObjTyp > 0 Then ObjN = lVal1
      Next lVal1
      sTex5$ = "----"
      Get #iVal2, 12703, sTex5$
      If sTex5$ = "1120" Then
         Get #iVal2, 12723, lVal8
         If lVal8 > 0 And lVal8 < 451 Then
            lVal2 = 12761
            For lVal1 = 1 To lVal8
               giGa11DE = giGa11DE + 1
               Get #iVal2, lVal2, guGaF50(giGa11DE)
               lVal2 = lVal2 + 34
               For iVal15 = 1 To 20
                  Mid$(guGaF50(giGa11DE).Nm, iVal15, 1) = Chr$(Asc(Mid$(guGaF50(giGa11DE).Nm, iVal15, 1)) Xor ((155 - iVal15) And &HFF))
               Next iVal15
               iVal15 = giGa11DE
               If guGaF50(iVal15).Race < 1 Or guGaF50(iVal15).Race > 12 Then guGaF50(iVal15).Race = 0
               If guGaF50(iVal15).Warp > 9 Or guGaF50(iVal15).Warp < -9 Then guGaF50(iVal15).Warp = 0
               If guGaF50(iVal15).XPosn > 5000 Or guGaF50(iVal15).XPosn < -5000 Then guGaF50(iVal15).XPosn = 0
               If guGaF50(iVal15).YPosn > 5000 Or guGaF50(iVal15).YPosn < -5000 Then guGaF50(iVal15).YPosn = 0
               If guGaF50(iVal15).Heading > 360 Then guGaF50(iVal15).Heading = 0
               If guGaF50(iVal15).ID > 500 Then guGaF50(iVal15).ID = 0
               If guGaF50(iVal15).ID < 0 Then guGaF50(iVal15).ID = 0
               fVal1 = guGaF50(iVal15).Warp * guGaF50(iVal15).Warp
               iVal11 = guGaF50(iVal15).Hull
               If iVal11 = 44 Or iVal11 = 45 Or iVal11 = 46 Then iVal12 = iVal12 * 2
               fVal2 = guGaF50(iVal15).Heading
               If fVal2 >= 0 Then
                  fVal2 = fVal2 * .017453
                  giG134E(guGaF50(iVal15).ID) = Sin(fVal2) * fVal1
                  giG1364(guGaF50(iVal15).ID) = Cos(fVal2) * fVal1
               End If
               If guGaF50(iVal15).ID > 0 And iVal11 > 0 And iVal11 < 255 Then
                  iVal8 = Asc(Mid$(gqG1B72, guGaF50(iVal15).ID, 1))
                  If iVal8 = 0 Then
                     Mid$(gqG1B72, guGaF50(iVal15).ID, 1) = Chr$(guGaF50(iVal15).Hull)
                  End If
                  If iVal8 <> guGaF50(iVal15).Hull Then
                     XGetNotePl guGaF50(iVal15).ID
                     Mid$(gqG1B72, guGaF50(iVal15).ID, 1) = Chr$(guGaF50(iVal15).Hull)
                  End If
               End If
            Next lVal1
         End If
      End If
   Close #iVal2
   sTex6$ = "SKORE" + LTrim$(Str$(gi10EA)) + ".DAT"
   iVal16 = FreeFile
   lVal9 = 97
   Open gs11F6 + sTex6$ For Binary As #iVal16
      If LOF(iVal16) > 300 Then
         sTex5$ = "-----"
         Get #iVal16, lVal9, sTex5$
         Debug.Print "Yam Test = "; sTex5$
         lVal9 = lVal9 + 5
         If sTex5$ = "yAmsz" Then
            Get #iVal16, lVal9, iVal17
            lVal9 = lVal9 + 2
            Get #iVal16, lVal9, giG1D76
            lVal9 = lVal9 + 2
            If iVal17 > 100 Then
               For lVal1 = 101 To iVal17
                  Get #iVal16, lVal9, Objs(lVal1)
                  If Objs(lVal1).X > 10000 Then Objs(lVal1).X = 10000
                  If Objs(lVal1).X < 0 Then Objs(lVal1).X = 0
                  If Objs(lVal1).Y > 10000 Then Objs(lVal1).Y = 10000
                  If Objs(lVal1).Y < 0 Then Objs(lVal1).Y = 0
                  lVal9 = lVal9 + 78
                  If Objs(lVal1).Warp > 54 Then Objs(lVal1).Warp = 54
                  If Objs(lVal1).Warp < -54 Then Objs(lVal1).Warp = -54
                  fVal1 = Objs(lVal1).Warp * Objs(lVal1).Warp
                  fVal2 = Objs(lVal1).Heading
                  fVal2 = fVal2 * .017453
                  giGa1020(lVal1) = Sin(fVal2) * fVal1
                  giGa1036(lVal1) = Cos(fVal2) * fVal1
                  If Objs(lVal1).ObjTyp > 0 Then ObjN = lVal1
               Next lVal1
            End If
         Else
            giG1D76 = 0
         End If
      Else
         giG1D76 = 0
      End If
      Debug.Print "LoadRace Lastufo "; ObjN; " rstversion "; giG1D76
   Close #iVal16
   If giG16DE = False Then
      frmShip.VSElastic1.BackColor = &H404040&
      frmPlanet.VSElastic1.BackColor = &H404040&
      frmSbase.VSElastic1.BackColor = &H404040&
      frmShip.Shape2.Visible = False
      frmSbase.Shape2.Visible = False
      frmPlanet.Shape2.Visible = False
   Else
      frmShip.VSElastic1.BackColor = 0
      frmPlanet.VSElastic1.BackColor = 0
      frmSbase.VSElastic1.BackColor = 0
      frmShip.Shape2.Visible = True
      frmSbase.Shape2.Visible = True
      frmPlanet.Shape2.Visible = True
   End If
   sTex3$ = gsGa11F2 + "VPWORK" + Trim(Str(giG14FA)) + "\RN.DAT"
   Debug.Print sTex3$
   If Len(Dir$(sTex3$)) > 0 Then
      iVal3 = FreeFile
      Open sTex3$ For Binary As #iVal3
         Get #iVal3, 1, giG1B00
      Close #iVal3
   Else
      giG1B00 = True
   End If
   giG1B14(12) = 12
   PutShipRec
   Debug.Print "Last New pingw(1) ="; glGa1248(1)
   frmRace.SetFocus
End Sub

' Sub ReadSnookr - Read Snookr
Sub ReadSnookr ()
    Dim qBuf1 As String * 18
   iVal1 = 0
   iVal2 = FreeFile
   Open gsGa11F2 + "SNOOKER.DAT" For Binary As iVal2
      For iVal3 = 1 To 40
         iVal4 = (iVal3 - 1) * 18 + 3
         Get #iVal2, iVal4, qBuf1
         If qBuf1 = gqG14E8 Then
            iVal1 = iVal3
            Exit For
         End If
      Next iVal3
      If iVal1 = 0 Then
         sText1$ = "Stale or Damaged game data. Unable to load."
         ListErrM sText1$
      Else
         For iVal3 = 1 To 11
            iVal4 = ((iVal3 - 1) * 4) + 723 + (iVal1 - 1) * 44
            Get #iVal2, iVal4, glG1562(iVal3)
         Next iVal3
      End If
   Close #iVal2
End Sub

' Sub ReadTask - Read Task
Sub ReadTask (pArgI01 As Integer)
    Dim lVal1 As Long
    Dim lVal3 As Long


   lVal1 = 46
   lVal2& = pArgI01%
   lVal3 = (lVal2& - 1) * lVal1 + 3
   sText1$ = "TASK" + LTrim$(Str(gi10EA)) + ".DAT"
   iVal2 = FreeFile
   Open gs11F6 + sText1$ For Binary As #iVal2
      Get #iVal2, lVal3, guFDA
   Close #iVal2
End Sub

' Sub SfxP - Sfx P
Sub SfxP (pArgI01 As Integer)


   If pArgI01 > 0 And giG14E2 = True Then
      If giG1484(pArgI01) = 1 Then
         sText1$ = gqG149C(pArgI01)
         frmRace.MCI.Notify = False
         frmRace.MCI.Shareable = False
         frmRace.MCI.Wait = True
         frmRace.MCI.DeviceType = "Sequencer"
         frmRace.MCI.FileName = sText1$
         frmRace.MCI.Command = "Open"
         If frmRace.MCI.CanPlay = True Then
            frmRace.MCI.Command = "Play"
         End If
      End If
   End If
   If pArgI01 = 0 Then frmRace.MCI.Command = "Close"
End Sub

' Function ShpMs - Shp Ms
Function ShpMs$ (pArgI01 As Integer)
   Select Case pArgI01
      Case 1
         sText1$ = "EXPLORATION"
         If gi1B5A(gi10EA) <> gi10EA Then
            sText1$ = "Special"
         End If
      Case 2
         sText1$ = "MINE SWEEP"
      Case 3
         sText1$ = "LAY MINES"
      Case 4
         sText1$ = "KILL!!!"
      Case 5
         sText1$ = "SENSOR SWEEP"
      Case 6
         sText1$ = "COLONIZE"
      Case 7
         sText1$ = "TOW"
         If guDA4.Tow > 0 Then sText1$ = "TOWING Ship" + Str(guDA4.Tow)
      Case 8
         sText1$ = "INTERCEPT"
         If guDA4.Intercp > 0 Then sText1$ = "INTERCEPT Ship" + Str(guDA4.Intercp)
      Case 9
         Select Case gi1B5A(gi10EA)
            Case 1
               sText1$ = "SUPER REFIT"
            Case 2
               sText1$ = "Hssssss!"
            Case 3
               sText1$ = "SUPER SPY"
            Case 4
               sText1$ = "PILLAGE PLANET!"
            Case 5
               sText1$ = "ROB SHIP"
            Case 6
               sText1$ = "REPAIR SELF"
            Case 7
               sText1$ = "LAY WEB MINES"
            Case 8
               sText1$ = "DARK SENSE"
            Case 9
               sText1$ = "BUILD FIGHTERS"
            Case 10
               sText1$ = "REBEL GROUND ATTACK"
            Case 11
               sText1$ = "BUILD FIGHTERS"
         End Select
      Case 10
         If IsCloak(guDA4.Hull) Then
            sText1$ = "CLOAK!"
         Else
            sText1$ = "nul"
         End If
      Case 11
         sText1$ = "BEAM UP Fuel"
      Case 12
         sText1$ = "BEAM UP Duranium"
      Case 13
         sText1$ = "BEAM UP Tritanium"
      Case 14
         sText1$ = "BEAM UP Molybd."
      Case 15
         sText1$ = "BEAM UP Supplies"
      Case 20 To 1000
         sText1$ = "M.I.T: " + Trim$(Str$(guDA4.Mission)) + "." + Trim$(Str$(guDA4.Intercp)) + "." + Trim$(Str$(guDA4.Tow))
   End Select
   ShpMs = sText1$
End Function

' Function ShpOrd - Shp Ord
Function ShpOrd$ (pArgI01 As Integer)
   Select Case pArgI01
      Case 0
         sText1$ = "No Change to Mission"
      Case 1
         sText1$ = "EXPLORATION"
         If gi1B5A(gi10EA) <> gi10EA Then
            sText1$ = "Special"
         End If
      Case 2
         sText1$ = "MINE SWEEP"
      Case 3
         sText1$ = "LAY MINES"
      Case 4
         sText1$ = "KILL!!!"
      Case 5
         sText1$ = "SENSOR SWEEP"
      Case 6
         sText1$ = "COLONIZE"
      Case 7
         sText1$ = "Try to TOW"
      Case 8
         sText1$ = "Try to INTERCEPT"
      Case 9
         Select Case gi1B5A(gi10EA)
            Case 1
               sText1$ = "SUPER REFIT"
            Case 2
               sText1$ = "Hssssss!"
            Case 3
               sText1$ = "SUPER SPY"
            Case 4
               sText1$ = "PILLAGE PLANET!"
            Case 5
               sText1$ = "ROB SHIP"
            Case 6
               sText1$ = "REPAIR SELF"
            Case 7
               sText1$ = "LAY WEB MINES"
            Case 8
               sText1$ = "DARK SENSE"
            Case 9
               sText1$ = "BUILD FIGHTERS"
            Case 10
               sText1$ = "REBEL GROUND ATTACK"
            Case 11
               sText1$ = "BUILD FIGHTERS"
         End Select
      Case 10
         If IsCloak(guDA4.Hull) Then
            sText1$ = "CLOAK!"
         Else
            sText1$ = "No Mission"
         End If
      Case 11
         sText1$ = "BEAM UP Fuel"
      Case 12
         sText1$ = "BEAM UP Duranium"
      Case 13
         sText1$ = "BEAM UP Tritanium"
      Case 14
         sText1$ = "BEAM UP Molybdenum"
      Case 15
         sText1$ = "BEAM UP Supplies"
      Case 20 To 1000
         sText1$ = "M.I.T: " + Trim$(Str$(guDA4.Mission)) + "." + Trim$(Str$(guDA4.Intercp)) + "." + Trim$(Str$(guDA4.Tow))
   End Select
   ShpOrd = sText1$
End Function

' Function ShpStr - Shp Str
Function ShpStr$ (pArgI01 As Integer)
   sText1$ = ShpMs(pArgI01)
   Select Case pArgI01
      Case 7
         sText1$ = "TOW"
         If guGaE12.Tow > 0 Then sText1$ = "TOWING Ship" + Str(guGaE12.Tow)
      Case 8
         sText1$ = "INTERCEPT"
         If guGaE12.Intercp > 0 Then sText1$ = "INTERCEPT Ship" + Str(guGaE12.Intercp)
      Case 10
         If IsCloak(guGaE12.Hull) Then
            sText1$ = "CLOAK!"
         Else
            sText1$ = "nul"
         End If
      Case 20 To 1000
         sText1$ = "M.I.T: " + Trim$(Str$(guGaE12.Mission)) + "." + Trim$(Str$(guGaE12.Intercp)) + "." + Trim$(Str$(guGaE12.Tow))
   End Select
   ShpStr$ = sText1$
End Function

' Sub SubMiniMp - Sub Mini Mp
Sub SubMiniMp (pArgF1 As Single, pArgF2 As Single, pArgI4 As Integer, pArgI5 As Integer, pArgI01 As Integer)



















   If pArgI01 = 1 Then
      iVal2 = frmPlanet.PicMap.ScaleWidth / 2
      iVal3 = frmPlanet.PicMap.ScaleHeight / 2
   Else
      iVal2 = frmSbase.picmap.ScaleWidth / 2
      iVal3 = frmSbase.picmap.ScaleHeight / 2
   End If
   If pArgI4 > 0 Then
      giGa11E0 = 1
      glGa1128 = pArgF1 - iVal2
      glGa112C = iVal3 - pArgF2
   End If
   If pArgI5 > 0 Then
      giGa11E0 = 2
      glGa1128 = pArgF1 - iVal2
      glGa112C = iVal3 - pArgF2
   End If
   If pArgI01 = 1 Then
      If Stat(1) = 1 Then DrawPlanM
      If Stat(6) = 1 Then XShowBas
   Else
      If Stat(6) = 1 Then XShowBas
      If Stat(1) = 1 Then DrawPlanM
   End If
   pArgF1 = giGa104C(giGa111A) + glGa1128
   pArgF2 = giGa1062(giGa111A) + glGa112C
   pArgI01 = 0
   For iVal6 = 1 To giG1D70
      If giGa1092(iVal6) = pArgF1 And giGa10A8(iVal6) = pArgF2 And giGa10BE(iVal6) > 0 Then
         If giGa10BE(iVal6) = gi10EA Then
            pArgI01 = 1
            Exit For
         Else
            iVal7 = 0
            For iVal8 = 1 To giGa11DE
               If guGaF50(iVal8).ID = iVal6 Then
                  iVal7 = 1
                  Exit For
               End If
            Next iVal8
            If iVal7 = 1 Then
               pArgI01 = 1
               Exit For
            End If
         End If
      End If
   Next iVal6
   If Stat(1) = 1 Then
      If pArgI01 = 0 Then
         frmPlanet.cmdV.Enabled = False
      Else
         frmPlanet.cmdV.Enabled = True
      End If
   End If
   If Stat(6) = 1 Then
      If pArgI01 = 0 Then
         frmSbase.cmdV.Enabled = False
      Else
         frmSbase.cmdV.Enabled = True
      End If
   End If
End Sub

' Function TestPass - Test Pass
Function TestPass% ()
















   TestPass = 0
   If gi10EA < 1 Or gi10EA > 11 Then Exit Function
    Dim qBuf1 As String * 10
    Dim qBuf2 As String * 10
    Dim qBuf3 As String * 10
    Dim qBuf4 As String * 10
    Dim lVal1 As Long
    Dim lVal3 As Long
   iVal1 = 107
   iVal2 = FreeFile
   Open gs11F6 + "GEN" + LTrim$(Str(gi10EA)) + ".DAT" For Binary As #iVal2
      Get #iVal2, iVal1, iVal3
      iVal1 = iVal1 + 2
      Get #iVal2, iVal1, qBuf1
      iVal1 = iVal1 + 10
      Get #iVal2, iVal1, qBuf2
   Close #iVal2
   For iVal4 = 1 To 10
      Mid$(qBuf3, iVal4, 1) = Chr$(Asc(Mid$(qBuf2, iVal4, 1)) + iVal4)
   Next iVal4
   For iVal4 = 1 To 10
      iVal5 = Asc(Mid$(qBuf1, iVal4, 1))
      If iVal5 > 31 Then
         iVal5 = Asc(Mid$(qBuf1, iVal4, 1)) - Asc(Mid$(qBuf2, 11 - iVal4, 1)) + 32
         Mid$(qBuf1, iVal4, 1) = Chr$(iVal5)
      End If
   Next iVal4
   If iVal3 <> gi10EA Then Exit Function
   sText1$ = ""
   For iVal6 = 1 To 10
      iVal7 = Asc(Mid$(qBuf1, iVal6, 1))
      If iVal7 > 31 Then sText1$ = sText1$ + Chr$(iVal7)
   Next iVal6
   iVal8 = 0
   sTex2$ = "SHIP" + LTrim$(Str(gi10EA)) + ".DAT"
   Open gs11F6 + sTex2$ For Binary As #iVal2
      Get #iVal2, 1, iVal9
      lVal1 = 107
      lVal2& = iVal9
      lVal3 = lVal2& * lVal1 + 3
      Get #iVal2, lVal3, qBuf4
   Close #iVal2
   If qBuf4 <> qBuf3 Then iVal8 = 1
   sTex2$ = "SHIP" + LTrim$(Str(gi10EA)) + ".DIS"
   Open gs11F6 + sTex2$ For Binary As #iVal2
      Get #iVal2, 1, iVal9
      lVal1 = 107
      lVal2& = iVal9
      lVal3 = lVal2& * lVal1 + 3
      Get #iVal2, lVal3, qBuf4
   Close #iVal2
   If qBuf4 <> qBuf2 Then iVal8 = 2
   sTex2$ = "TARGET" + LTrim$(Str(gi10EA)) + ".DAT"
   lVal1 = 34
   Open gs11F6 + sTex2$ For Binary As #iVal2
      Get #iVal2, 1, iVal9
      lVal2& = iVal9
      lVal3 = lVal2& * lVal1 + 3
      Get #iVal2, lVal3, qBuf4
   Close #iVal2
   If qBuf4 <> qBuf3 Then iVal8 = 3
   sTex2$ = "PDATA" + LTrim$(Str(gi10EA)) + ".DAT"
   Open gs11F6 + sTex2$ For Binary As #iVal2
      Get #iVal2, 1, iVal9
      lVal1 = 85
      lVal2& = iVal9
      lVal3 = lVal2& * lVal1 + 3
      Get #iVal2, lVal3, qBuf4
   Close #iVal2
   If qBuf4 <> qBuf3 Then iVal8 = 4
   sTex2$ = "PDATA" + LTrim$(Str(gi10EA)) + ".DIS"
   Open gs11F6 + sTex2$ For Binary As #iVal2
      Get #iVal2, 1, iVal9
      lVal1 = 85
      lVal2& = iVal9
      lVal3 = lVal2& * lVal1 + 3
      Get #iVal2, lVal3, qBuf4
   Close #iVal2
   If qBuf4 <> qBuf2 Then iVal8 = 5
   sTex2$ = "BDATA" + LTrim$(Str(gi10EA)) + ".DAT"
   Open gs11F6 + sTex2$ For Binary As #iVal2
      lVal1 = 156
      Get #iVal2, 1, iVal9
      lVal2& = iVal9
      lVal3 = lVal2& * lVal1 + 3
      Get #iVal2, lVal3, qBuf4
   Close #iVal2
   If qBuf4 <> qBuf3 Then iVal8 = 6
   sTex2$ = "BDATA" + LTrim$(Str(gi10EA)) + ".DIS"
   Open gs11F6 + sTex2$ For Binary As #iVal2
      lVal1 = 156
      Get #iVal2, 1, iVal9
      lVal2& = iVal9
      lVal3 = lVal2& * lVal1 + 3
      Get #iVal2, lVal3, qBuf4
   Close #iVal2
   If qBuf4 <> qBuf2 Then iVal8 = 7
   sTex2$ = "SHIPXY" + LTrim$(Str(gi10EA)) + ".DAT"
   Open gs11F6 + sTex2$ For Binary As #iVal2
      Get #iVal2, 4001, qBuf4
   Close #iVal2
   If qBuf4 <> qBuf3 Then iVal8 = 8
   sTex2$ = "VCR" + LTrim$(Str(gi10EA)) + ".DAT"
   Open gs11F6 + sTex2$ For Binary As #iVal2
      lVal1 = 100
      Get #iVal2, 1, iVal9
      lVal2& = iVal9
      lVal3 = lVal2& * lVal1 + 3
      Get #iVal2, lVal3, qBuf4
   Close #iVal2
   If qBuf4 <> qBuf3 Then iVal8 = 8
   If iVal8 > 0 Then
      sTex3$ = "ERROR! : Confused Bovine error number " + Str(iVal8) + Chr(13)
      sTex3$ = sTex3$ + "         Catch the Cows!"
      ListErrM sTex3$
   End If
   If UCase(sText1$) = "NOPASSWORD" Then
      TestPass = 1
      Exit Function
   End If
   Sig 10
   gsGa11FA = sText1$
   frmRetina.Move Screen.Width \ 2 - 2000, Screen.Height \ 2 - 2000
   frmRetina.Show 1
   If Ans = 666 Then
      TestPass = 1
      Sig 11
   End If
   Ans = 0
End Function

' Function WrapCoordVal - Wrap Coord Val
Function WrapCoordVal% (pArgI2 As Integer)
   iVal1 = 1
   iVal3 = pArgI2 Mod 95
   Select Case iVal3
      Case 0
         iVal1 = 1
      Case 1
         iVal1 = 39
      Case 2
         iVal1 = 40
      Case 3
         iVal1 = 41
      Case 4
         iVal1 = 42
      Case 5
         iVal1 = 2
      Case 6
         iVal1 = 3
      Case 7
         iVal1 = 4
      Case 8
         iVal1 = 24
      Case 9
         iVal1 = 25
      Case 10
         iVal1 = 26
      Case 11
         iVal1 = 27
      Case 12
         iVal1 = 43
      Case 12 To 62
         iVal1 = 153 + iVal3 - 11
      Case 63 To 112
         iVal1 = 212 + iVal3 - 62
   End Select
   WrapCoordVal = iVal1
End Function

' Sub CallShipFm - Call Ship Fm
Sub CallShipFm ()
   Tone 2
   Ans = -999
   frmShip.Show
   frmShip.SetFocus
   DoEvents
   Ans = 0
   Stat(5) = 1
   WShowShip
   WDrawSh
   ShowOrbitLs
   If Stat(10) = 1 Then
      Ans = Obj
      frmWayPoint.cmdUpdateScroll.Value = True
   End If
End Sub

' Function CargoRoom - Cargo Room
Function CargoRoom% ()
   iVal1 = guGaE80.Cargo
   iVal1 = iVal1 - guDA4.Col - guDA4.Trit - guDA4.Dura - guDA4.Moly - guDA4.Supp
   iVal1 = iVal1 - guDA4.Tube
   CargoRoom = iVal1
End Function

' Sub DumpInit - Dump Init
Sub DumpInit ()
    Static mVarI96(11) As Integer
    Dim qBuf1 As String * 1
    Dim sTex2 As String
    Dim lVal2 As Long
    Dim lVal1 As Long
    Dim lVal3 As Long








   iVal1 = FreeFile
   Open gs11F6 + "INIT.TMP" For Binary As #iVal1
      For lVal1 = 1 To 11
         lVal2 = lVal1 * 2 - 1
         Get #iVal1, lVal2, mVarI96(lVal1)
      Next lVal1
   Close #iVal1
   glGa11D4 = 667
   For iVal2 = 1 To 11
      DoEvents
      If mVarI96(iVal2) = 1 Then
         glGa11D4 = 667
         sText1$ = "SHIP" + LTrim$(Str(iVal2)) + ".DAT"
         GoSub L_d30
         sText1$ = "SHIP" + LTrim$(Str(iVal2)) + ".DIS"
         GoSub L_d30
         iVal1 = FreeFile
         Open gs11F6 + "FIZZ.BIN" For Binary As #iVal1
            lVal2 = (iVal2 - 1) * 12 + 1
            Put #iVal1, lVal2, glGa11D4
         Close #iVal1
         glGa11D4 = 1667
         sText1$ = "PDATA" + LTrim$(Str(iVal2)) + ".DAT"
         GoSub L_d30
         sText1$ = "PDATA" + LTrim$(Str(iVal2)) + ".DIS"
         GoSub L_d30
         Open gs11F6 + "FIZZ.BIN" For Binary As #iVal1
            lVal2 = (iVal2 - 1) * 12 + 5
            Put #iVal1, lVal2, glGa11D4
         Close #iVal1
         glGa11D4 = 1262
         sText1$ = "BDATA" + LTrim$(Str(iVal2)) + ".DAT"
         GoSub L_d30
         sText1$ = "BDATA" + LTrim$(Str(iVal2)) + ".DIS"
         GoSub L_d30
         Open gs11F6 + "FIZZ.BIN" For Binary As #iVal1
            lVal2 = (iVal2 - 1) * 12 + 9
            Put #iVal1, lVal2, glGa11D4
         Close #iVal1
      End If
   Next iVal2
   glGa11D4 = 668
   iVal1 = FreeFile
   Open gs11F6 + "FIZZ.BIN" For Binary As #iVal1
      For lVal1 = 1 To 25
         DoEvents
         lVal2 = (lVal1 * 4) + 133
         iVal3 = Asc(Mid$(gqG1610, lVal1, 1))
         iVal3 = iVal3 * lVal1 * 13
         glGa11D4 = glGa11D4 + iVal3
         Put #iVal1, lVal2, iVal3
      Next lVal1
      For lVal1 = 1 To 25
         lVal2 = (lVal1 * 4) + 233
         iVal3 = Asc(Mid$(gqG15F4, lVal1, 1))
         iVal3 = iVal3 * lVal1 * 13
         glGa11D4 = glGa11D4 + iVal3
         Put #iVal1, lVal2, iVal3
      Next lVal1
      Put #iVal1, 337, glGa11D4
   Close #iVal1
Exit Sub

L_d30:
   iVal1 = FreeFile
   Open gs11F6 + sText1$ For Binary As #iVal1
      lVal3 = LOF(iVal1)
      lVal1 = 1
      While lVal1 < lVal3
         DoEvents
         If lVal1 + 1000 <= lVal3 Then
            sTex2 = String$(1000, 0)
            Get #iVal1, lVal1, sTex2
            For iVal4 = 1 To 1000
               glGa11D4 = glGa11D4 + Asc(Mid$(sTex2, iVal4, 1))
            Next iVal4
            lVal1 = lVal1 + 1000
         Else
            iVal4 = lVal3 - lVal1
            sTex2 = String$(iVal4, 0)
            Get #iVal1, lVal1, sTex2
            For iVal5 = 1 To iVal4
                glGa11D4 = glGa11D4 + Asc(Mid$(sTex2, iVal5, 1))
            Next iVal5
            lVal1 = lVal1 + iVal4
         End If
      Wend
      Get #iVal1, lVal1, qBuf1
      glGa11D4 = glGa11D4 + Asc(qBuf1)
   Close #iVal1
Return
End Sub

' Sub EchoXfersC - Echo Xfers C
Sub EchoXfersC ()
   If guDA4.XferNe > 0 Then iVal1 = 1
   If guDA4.XferDu > 0 Then iVal1 = 1
   If guDA4.XferTr > 0 Then iVal1 = 1
   If guDA4.XferMo > 0 Then iVal1 = 1
   If guDA4.XferCo > 0 Then iVal1 = 1
   If guDA4.XferSu > 0 Then iVal1 = 1
   If guDA4.UNe > 0 Then iVal1 = 2
   If guDA4.UDu > 0 Then iVal1 = 2
   If guDA4.UTr > 0 Then iVal1 = 2
   If guDA4.UMo > 0 Then iVal1 = 2
   If guDA4.UClan > 0 Then iVal1 = 2
   If guDA4.USu > 0 Then iVal1 = 2
   If Ans <> -13 Then
      If iVal1 = 1 Then
         MsgTxt = "From ship ID# " + Str(giGa1118) + " The transfer to ship ID " + Str(guDA4.TransShipID) + " has been canceled by these new transport orders"
         frmWarning.Show 1
      End If
      If iVal1 = 2 Then
         MsgTxt = "From ship ID# " + Str(giGa1118) + " The transfer to planet ID " + Str(guDA4.UnloadID) + " has been canceled by these new transport orders"
         frmWarning.Show 1
      End If
   End If
   guDA4.Neut = guDA4.Neut + guDA4.XferNe + guDA4.UNe
   guDA4.XferNe = 0
   guDA4.UNe = 0
   guDA4.Dura = guDA4.Dura + guDA4.XferDu + guDA4.UDu
   guDA4.XferDu = 0
   guDA4.UDu = 0
   guDA4.Trit = guDA4.Trit + guDA4.XferTr + guDA4.UTr
   guDA4.XferTr = 0
   guDA4.UTr = 0
   guDA4.Moly = guDA4.Moly + guDA4.XferMo + guDA4.UMo
   guDA4.XferMo = 0
   guDA4.UMo = 0
   guDA4.Col = guDA4.Col + guDA4.XferCo + guDA4.UClan
   guDA4.XferCo = 0
   guDA4.UClan = 0
   guDA4.Supp = guDA4.Supp + guDA4.XferSu + guDA4.USu
   guDA4.XferSu = 0
   guDA4.USu = 0
   guDA4.UnloadID = 0
   guDA4.TransShipID = 0
End Sub

' Function IsCloak - Is Cloak
Function IsCloak% (pArgI01 As Integer)
   Select Case pArgI01
      Case 21, 22, 25, 26, 27, 28, 29, 47, 31, 32, 33, 45
         IsCloak = 1
      Case 38, 36, 43, 46, 44, 45
         IsCloak = 1
      Case Else
         IsCloak = 0
   End Select
End Function

' Sub IsNewDat - Is New Dat
Sub IsNewDat (pArgS01 As String, pArgS2 As String, pArgI01 As Integer)
















   pArgI01 = 0
   If pArgS01$ = pArgS2$ Then pArgI01 = 3
   If pArgI01 = 0 Then
      iVal2 = Val(Mid$(pArgS01$, 7, 4))
      iVal3 = Val(Mid$(pArgS2$, 7, 4))
      If iVal2 > iVal3 Then pArgI01 = 1
      If iVal3 > iVal2 Then pArgI01 = 2
   End If
   If pArgI01 = 0 Then
      iVal2 = Val(Mid$(pArgS01$, 1, 2))
      iVal3 = Val(Mid$(pArgS2$, 1, 2))
      If iVal2 > iVal3 Then pArgI01 = 1
      If iVal3 > iVal2 Then pArgI01 = 2
   End If
   If pArgI01 = 0 Then
      iVal2 = Val(Mid$(pArgS01$, 4, 2))
      iVal3 = Val(Mid$(pArgS2$, 4, 2))
      If iVal2 > iVal3 Then pArgI01 = 1
      If iVal3 > iVal2 Then pArgI01 = 2
   End If
   If pArgI01 = 0 Then
      iVal2 = Val(Mid$(pArgS01$, 11, 2))
      iVal3 = Val(Mid$(pArgS2$, 11, 2))
      If iVal2 > iVal3 Then pArgI01 = 1
      If iVal3 > iVal2 Then pArgI01 = 2
   End If
   If pArgI01 = 0 Then
      iVal2 = Val(Mid$(pArgS01$, 14, 2))
      iVal3 = Val(Mid$(pArgS2$, 14, 2))
      If iVal2 > iVal3 Then pArgI01 = 1
      If iVal3 > iVal2 Then pArgI01 = 2
   End If
   If pArgI01 = 0 Then
      iVal2 = Val(Mid$(pArgS01$, 17, 2))
      iVal3 = Val(Mid$(pArgS2$, 17, 2))
      If iVal2 > iVal3 Then pArgI01 = 1
      If iVal3 > iVal2 Then pArgI01 = 2
   End If
End Sub

' Sub KillOldData - Kill Old Data
Sub KillOldData (pArgS2 As String, pArgI2 As Integer)


   sText1$ = "BDATA"
   GoSub L_19a6
   sText1$ = "PDATA"
   GoSub L_19a6
   sText1$ = "VCR"
   GoSub L_19a6
   sText1$ = "SHIP"
   GoSub L_19a6
   sText1$ = "GEN"
   GoSub L_19a6
   sText1$ = "MDATA"
   GoSub L_19a6
   sText1$ = "TARGET"
   GoSub L_19a6
   sText1$ = "SHIPXY"
   GoSub L_19a6
   sText1$ = "MESS"
   GoSub L_19a6
   iVal1 = FreeFile
   Open pArgS2$ + "INIT.TMP" For Binary As #iVal1
      iVal3 = pArgI2 * 2 - 1
      iVal4 = 0
      Put #iVal1, iVal3, iVal4
   Close #iVal1
   Exit Sub

L_19a6:
   sTex3$ = pArgS2$ + sText1$ + Trim$(Str(pArgI2)) + ".dat"
   If Len(Dir$(sTex3$)) > 0 Then
      Kill sTex3$
   End If
Return
End Sub

' Sub LoadReg - Load Reg
Sub LoadReg ()
    Dim u122 As String * 1
    Dim lVal2 As Long
    Dim lVal3 As Long
    Dim lVal1 As Long

   lVal1 = 668
   iVal1 = FreeFile
   Open gs11F6 + "FIZZ.BIN" For Binary As #iVal1
      For iVal2 = 1 To 25
         lVal2 = (iVal2 * 4) + 133
         lVal3 = Asc(Mid$(gqG1610, iVal2, 1))
         lVal3 = lVal3 * iVal2 * 13
         lVal1 = lVal1 + lVal3
         Put #iVal1, lVal2, lVal3
      Next iVal2
      For iVal2 = 1 To 25
         lVal2 = (iVal2 * 4) + 233
         lVal3 = Asc(Mid$(gqG15F4, iVal2, 1))
         lVal3 = lVal3 * iVal2 * 13
         lVal1 = lVal1 + lVal3
         Put #iVal1, lVal2, lVal3
      Next iVal2
      Put #iVal1, 337, lVal1
   Close #iVal1
End Sub

' Function MapClimate - Map Climate
Function MapClimate$ ()
   Select Case Plan1.Climate
      Case Is < 16
         sText1$ = "( Desert World )"
      Case Is < 36
         sText1$ = "( Tropical World )"
      Case Is < 61
         sText1$ = "( Temperate - warm )"
      Case Is < 86
         sText1$ = "( Temperate - cool )"
      Case Else
         sText1$ = "( Arctic World )"
   End Select
   MapClimate = sText1$
End Function

' Sub MapWorkSlotR - Map Work Slot R
Sub MapWorkSlotR (pArgI2 As Integer, pArgS2 As String, pArgI01 As Integer, pArgI3 As Integer)




   pArgI01 = 0
   sText1$ = gsGa11F2 + "VPWORK" + Trim(Str(pArgI2%)) + "\GEN" + Trim(Str(pArgI3%)) + ".DAT"
   If Len(Dir$(sText1$)) > 0 Then
      pArgS2$ = String$(18, 32)
      iVal4 = FreeFile
      Open sText1$ For Binary As #iVal4
         Get #iVal4, 1, pArgS2$
         Get #iVal4, 154, pArgI01%
      Close #iVal4
   End If
End Sub

' Function NativeRace - Native Race
Function NativeRace$ (pArgI01 As Integer)
   Select Case pArgI01
      Case 0
         sText1$ = "None"
      Case 1
         sText1$ = "Humanoid"
      Case 2
         sText1$ = "Bovinoid"
      Case 3
         sText1$ = "Reptilian"
      Case 4
         sText1$ = "Avian"
      Case 5
         sText1$ = "Amorphous"
      Case 6
         sText1$ = "Insectoid"
      Case 7
         sText1$ = "Amphibian"
      Case 8
         sText1$ = "Ghipsoldal"
      Case 9
         sText1$ = "Siliconoid"
   End Select
   NativeRace = sText1$
End Function

' Function NtvGov - Ntv Gov
Function NtvGov$ (pArgI01 As Integer)
   Select Case pArgI01%
      Case 0
         sText1$ = "None"
      Case 1
         sText1$ = "Anarchy"
      Case 2
         sText1$ = "Pre-Tribal"
      Case 3
         sText1$ = "Early-Tribal"
      Case 4
         sText1$ = "Tribal"
      Case 5
         sText1$ = "Feudal"
      Case 6
         sText1$ = "Monarchy"
      Case 7
         sText1$ = "Representative"
      Case 8
         sText1$ = "Participatory"
      Case 9
         sText1$ = "Unity"
   End Select
   NtvGov = sText1$
End Function

' Sub OpenGenStamp - Open Gen Stamp
Sub OpenGenStamp (pArgS2 As String, pArgS01 As String, pArgI01 As Integer, pArgI4 As Integer)






   On Error GoTo L_2a04
L_28fc:
   pArgI01 = 0
   pArgS01$ = "XXX"
   If Len(Dir$(pArgS2$)) > 0 Then
      pArgS01$ = String$(18, 32)
    Dim lVal1 As Long
      iVal2 = 25
      iVal3 = FreeFile
      Open pArgS2$ For Binary As #iVal3
         Get #iVal3, iVal2, lVal1
         Get #iVal3, lVal1, pArgS01$
         lVal1 = lVal1 + 106
         Get #iVal3, lVal1, pArgI4%
         lVal1 = lVal1 + 34
         Get #iVal3, lVal1, pArgI01%
         lVal1 = lVal1 + 2
      Close #iVal3
   End If
   Exit Sub

L_2a04:
   iVal5 = iVal5 + 1
   DoEvents
   If iVal5 > 5000 Then
      ListErrM "File Access (Locking) Error"
      End
   End If
   Close #iVal3
Resume L_28fc
End Sub

' Sub OutQuit - Out Quit
Sub OutQuit ()
   PopForms
   frmBye.Show
   DumpInit
   StoreInitTmp
   Unload frmShip
   Unload frmSbase
   Unload frmRacePick
   Unload frmRace
   Unload frmMain
   If frmBye.Tag = "X" Then
      End
   End If
   frmBye.Tag = "Done"
   If frmBye.Tag = "X" Then
      End
   End If
End Sub

' Function PaySt - Pay St
Function PaySt$ (pArgI01 As Integer)
   Select Case pArgI01%
      Case Is < 20
         sText1$ = " fighting!"
      Case Is < 40
         sText1$ = " rioting!"
      Case Is < 50
         sText1$ = " very angry"
      Case Is < 70
         sText1$ = " unhappy"
      Case Is < 90
         sText1$ = " calm "
      Case Is < 101
         sText1$ = " happy"
   End Select
   PaySt = sText1$
End Function

' Function PayTintIdx - Pay Tint Idx
Function PayTintIdx% (pArgI01 As Integer)
   Select Case pArgI01%
      Case Is < 20
         iVal2 = 12
      Case Is < 40
         iVal2 = 12
      Case Is < 50
         iVal2 = 12
      Case Is < 70
         iVal2 = 14
      Case Is < 90
         iVal2 = 10
      Case Is < 101
         iVal2 = 10
   End Select
   PayTintIdx = iVal2
End Function

' Sub QPlayWave - QPlay Wave
Sub QPlayWave (pArgI01 As Integer)




   giGa11D8 = 10
    Dim lVal1 As Long
    Dim lVal3 As Long
   lVal1 = 156
   lVal2& = pArgI01
   lVal3 = (lVal2& - 1) * lVal1 + 3
   Get giG128A(5), lVal3, guGaD06
   If giGa11D8 > 10 Then
      End
   End If
End Sub

' Sub ReadData - Read Data
Sub ReadData ()
    Dim sText1 As String
    Dim lVal1 As Long































   App.HelpFile = gsGa11F2 + "vplhelp.hlp"
   ReadSounds
   lVal1 = 0
   iVal1 = FreeFile
   sText1 = String$(598, 32)
   Open gsGa11F2 + "ENGSPEC.DAT" For Binary As #iVal1
      Get #iVal1, 1, sText1
   Close #iVal1
   For iVal2 = 1 To 598
      lVal1 = lVal1 + Asc(Mid$(sText1, iVal2, 1))
   Next iVal2
   sText1 = String$(360, 32)
   Open gsGa11F2 + "BEAMSPEC.DAT" For Binary As #iVal1
      Get #iVal1, 1, sText1
   Close #iVal1
   For iVal2 = 1 To 360
      lVal1 = lVal1 + Asc(Mid$(sText1, iVal2, 1))
   Next iVal2
   sText1 = String$(6300, 32)
   Open gsGa11F2 + "HULLSPEC.DAT" For Binary As #iVal1
      Get #iVal1, 1, sText1
   Close #iVal1
   For iVal2 = 1 To 6300
      lVal1 = lVal1 + Asc(Mid$(sText1, iVal2, 1))
   Next iVal2
   sText1 = String$(470, 32)
   Open gsGa11F2 + "TORPSPEC.DAT" For Binary As #iVal1
      Get #iVal1, 1, sText1
   Close #iVal1
   For iVal2 = 1 To 470
      lVal1 = lVal1 + Asc(Mid$(sText1, iVal2, 1))
   Next iVal2
   sText1 = ""
   If lVal1 <> 338817 Then
      sTex2$ = "ERROR: Main data files have been tampered with." + Chr(13)
      sTex2$ = sTex2$ + "       Program terminated to avoid a security breach."
      ListErrM sTex2$
   End If
   sTex3$ = gs11F6
   gs11F6 = gsGa11F2
   ReadTorp 1, 0
   ReadBeam 1, 0
   XLoadHul 1, 0
   XLoadEn 1, 0
   gs11F6 = sTex3$
   sTex4$ = Tribe(1, 0)
End Sub

' Sub BindStarmap - Bind Starmap
Sub BindStarmap ()
   If Stat(7) = 1 Then
      Sig 4
      DoEvents
      frmChart.Show
      frmChartPan.Show
      frmChartPan.SetFocus
      gi1D92 = 1
   Else
      Sig 4
      DoEvents
      Stat(7) = 1
      frmChartPan.Show
      frmChart.Show
      gi1D92 = 1
   End If
End Sub

' Sub BindWorldFrm - Bind World Frm
Sub BindWorldFrm ()
   Sig 2
   iVal1 = 0
   For iVal2 = 1 To 500
      If giGa1102(iVal2) > 0 And giGa1078(iVal2) = gi10EA Then iVal1 = iVal2
   Next iVal2
   If iVal1 > 0 Then
      If Stat(1) = 1 Then
         frmPlanet.SetFocus
      Else
         Ans = -999
         frmPlanet.Show
         frmPlanet.SetFocus
         Ans = 0
         DoEvents
         LoadPlanFrm
         DrawPlanM
         FindOrbitP
         frmPlanet.vsbPlanet.Value = giGa111A
         Stat(1) = 1
      End If
   End If
End Sub

' Function BaseMs - Base Ms
Function BaseMs$ (pArgI01 As Integer)
   Select Case pArgI01
      Case 0
         sText1$ = "None"
      Case 1
         sText1$ = "Refuel"
      Case 2
         sText1$ = "Max Defense!"
      Case 3
         sText1$ = "Load Torps Onto Ships"
      Case 4
         sText1$ = "Unload All Freighters"
      Case 5
         sText1$ = "Repair Base"
      Case 6
         sText1$ = "Force a surrender"
   End Select
   BaseMs = sText1$
End Function

' Sub BindBuildSurvy - Bind Build Survy
Sub BindBuildSurvy (pArgS01 As String, pArgI01 As Integer)



If giG1B06 Then Exit Sub
    Static mVarS02C As String
    Static mVarS30 As String
    Static mVarI034 As Integer
    Static mVarI036 As Integer
   If pArgI01 = 2 And mVarI034 = 0 Then Exit Sub
   If pArgI01 = 3 Then
      mVarS02C = ""
      Exit Sub
   End If
   If mVarS02C = pArgS01$ Then
      frmBuild.imgPlanet.Visible = True
      frmBuild.imgPlanet.Refresh
      Exit Sub
   End If
   If pArgI01 = 1 Then
      mVarI034 = 1
      mVarI036 = 0
      frmBuild.imgPlanet.Visible = False
      mVarS30 = pArgS01$
   Else
      mVarI036 = mVarI036 + 1
      If mVarI036 > 2 Then
         mVarI034 = 0
         mVarI036 = 0
         frmBuild.imgPlanet = LoadPicture(mVarS30)
         mVarS02C = mVarS30
         frmBuild.imgPlanet.Visible = True
         If Stat(9) = 1 Then
            frmSurvey.imgPlanet = frmBuild.imgPlanet
            frmSurvey.imgPlanet.Visible = True
         End If
      End If
   End If
End Sub

' Sub BindSbaseF - Bind Sbase F
Sub BindSbaseF ()

   Sig 2
   If giGa111A > 0 Then
      If giGa1146(giGa111A) > 0 Then
         gsG1B02 = " Blue 43"
         WarnBase giGa1146(giGa111A)
      End If
   End If
   iVal1 = 0
   For iVal2 = 1 To 500
      If giGa1102(iVal2) > 0 And giGa1078(iVal2) = gi10EA And giGa1146(iVal2) > 0 Then iVal1 = iVal2
   Next iVal2
   If iVal1 > 0 Then
      If Stat(6) <> 1 Then
         Stat(6) = 1
         Ans = -999
         frmSbase.Show
         frmSbase.SetFocus
         Ans = 0
         DoEvents
         XBaseShowF
         XStarOrbt
         XShowBas
      Else
         frmSbase.SetFocus
      End If
   End If
End Sub

' Sub ClearAllData - Clear All Data
Sub ClearAllData (pArgI01 As Integer, pArgS01 As String)
   pArgI01% = 1
   If Len(Dir$(gs11F6 + pArgS01$)) < 1 Then pArgI01% = 0
End Sub

' Sub ItemShipWt - Item Ship Wt
Sub ItemShipWt (pArgI6 As Integer, pArgI7 As Integer, pArgI9 As Integer, pArgI8 As Integer, pArgI01 As Integer, pArgI2 As Integer)










   pArgI01 = 0
   pArgI2 = 0
   iVal3 = 0
   iVal4 = 0
   For iVal5 = 1 To giG1D70
      If giGa1092(iVal5) = pArgI6 Then
         If giGa10A8(iVal5) = pArgI7 Then
            If (pArgI8 = 1) Or (pArgI8 = 0 And iVal5 <> giGa1118) Then
               If pArgI9 = 1 Then
                  If giGa10BE(iVal5) = gi10EA Then
                     iVal3 = iVal3 + 1
                     iVal4 = iVal5
                  End If
               Else
                  iVal3 = iVal3 + 1
                  iVal4 = iVal5
               End If
            End If
         End If
      End If
   Next iVal5
   pArgI01 = iVal3
   pArgI2 = iVal4
End Sub

' Sub ListErrM - List Err M
Sub ListErrM (pArgS01 As String)
   frmErr.lblErr.Caption = pArgS01$
   frmErr.Show 1
End Sub

' Sub LoadLocaleC - Load Locale C
Sub LoadLocaleC ()
   MsgTxt = "Finnish Windows ERROR:  " + gsG1B02 + Chr$(13)
   MsgTxt = MsgTxt + "Please Report error to Cocomax@aol.com"
   frmWarning.Show
End Sub

' Sub LoadToolbar - Load Toolbar
Sub LoadToolbar ()













   frmRace.lblName.Caption = Tribe(gi10EA, 1)
   Select Case gi1B5A(gi10EA)
      Case 1
         iVal1 = 21
         iVal2 = 22
      Case 2
         iVal1 = 48
         iVal2 = 44
      Case 3
         iVal1 = 52
         iVal2 = 53
      Case 4
         iVal1 = 71
         iVal2 = 70
      Case 5
         iVal1 = 83
         iVal2 = 75
      Case 6
         iVal1 = 93
         iVal2 = 91
      Case 7
         iVal1 = 94
         iVal2 = 95
      Case 8
         iVal1 = 115
         iVal2 = 116
      Case 9
         iVal1 = 126
         iVal2 = 127
      Case 10
         iVal1 = 138
         iVal2 = 139
      Case 11
         iVal1 = 151
         iVal2 = 150
   End Select
  sText1$ = gsGa11F2 + "bmp\vpl" + LTrim$(Str(iVal2)) + ".bmp"
  If giG1B06 = False Then frmRace.imgLeader.Picture = LoadPicture(sText1$)
  sText1$ = gsGa11F2 + "bmp\vpl" + LTrim$(Str(iVal1)) + ".bmp"
  If giG1B06 = False Then frmRace.imgSim.Picture = LoadPicture(sText1$)
  For iVal3 = 1 To giG1D70
      If giGa10EC(iVal3) > 0 Then iVal4 = 1
  Next iVal3
  If iVal4 = 1 Then
     frmRace.cmdShip.Enabled = True
     frmbutbar.cmdShip.Enabled = True
  Else
     frmRace.cmdShip.Enabled = False
     frmbutbar.cmdShip.Enabled = False
  End If
  iVal4 = 0
  For iVal3 = 1 To 500
     If giGa1102(iVal3) > 0 And giGa1078(iVal3) = gi10EA Then iVal4 = 1
  Next iVal3
  If iVal4 = 1 Then
     frmRace.cmdPlanet.Enabled = True
     frmbutbar.cmdPlanet.Enabled = True
  Else
     frmRace.cmdPlanet.Enabled = False
     frmbutbar.cmdPlanet.Enabled = False
  End If
  If iVal4 = 1 Then
     For iVal3 = 1 To giG1D72
        If giGa1146(iVal3) > 0 Then iVal4 = -1
     Next iVal3
  End If
  If iVal4 = -1 Then
     frmRace.cmdBase.Enabled = True
     frmbutbar.cmdSbase.Enabled = True
  Else
     frmRace.cmdBase.Enabled = False
     frmbutbar.cmdSbase.Enabled = False
  End If
  sTex2$ = "VCR" + LTrim$(Str(gi10EA)) + ".DAT"
  iVal5 = FreeFile
  Open gs11F6 + sTex2$ For Binary As #iVal5
     Get #iVal5, 1, iVal6
  Close #iVal5
  If iVal6 > 0 Then
     frmRace.lblVCR.Visible = True
     sTex2$ = Str(iVal6) + " Visual Combat Recordings "
     If iVal6 = 1 Then sTex2$ = " 1 Visual Combat Recording "
     frmRace.lblVCR.Caption = sTex2$
  Else
     frmRace.lblVCR.Visible = False
  End If
  sTex2$ = "MDATA" + LTrim$(Str(gi10EA)) + ".DAT"
  iVal5 = FreeFile
  Open gs11F6 + sTex2$ For Binary As #iVal5
     Get #iVal5, 1, iVal6
  Close #iVal5
  If iVal6 > 0 Then
     frmRace.lblMess.Visible = True
     sTex2$ = Str(iVal6) + " messages for you "
     If iVal6 = 1 Then sTex2$ = " 1 message for you "
     frmRace.lblMess.Caption = sTex2$
     frmRace.cmdRead.Enabled = True
  Else
     frmRace.lblMess.Visible = False
     frmRace.cmdRead.Enabled = False
  End If
  frmRace.lblRegName = gqG162C
  frmRace.lblRegAddress = gqG1660
End Sub

' Sub PopForms - Pop Forms
Sub PopForms ()




























   For iVal1 = 1 To 500
      giG134E(iVal1) = 0
      giG1364(iVal1) = 0
   Next iVal1
   If giGa111A > 0 Then
      If giGa1102(giGa111A) > 0 Then
         XLoadBaseD giGa1102(giGa111A)
         UpdPlanData2 giGa111A
      End If
   End If
   If Stat(1) <> 0 Then frmPlanet.Hide
   If giGa1118 > 0 Then
      If giGa10EC(giGa1118) > 0 Then
         ErrGhost giGa10EC(giGa1118)
         UpdSbaseDat2 giGa1118
      End If
   End If
   If Stat(3) <> 0 Then Unload frmNote
   If Stat(4) <> 0 Then Unload frmPTrans
   If Stat(5) <> 0 Then frmShip.Hide
   If Stat(6) <> 0 Then frmSbase.Hide
   If giGa111A > 0 Then
      If giGa1146(giGa111A) > 0 Then
         gsG1B02 = " Blue 44"
         WarnBase giGa1146(giGa111A)
      End If
   End If
   Unload frmColor
   Unload frmOptionMap
   Unload frmFleet
   If Stat(7) <> 0 Then
      Unload frmChart
      Unload frmChartPan
   End If
   If Stat(8) <> 0 Then Unload frmVScan
   If Stat(9) <> 0 Then Unload frmSurvey
   If Stat(10) <> 0 Then Unload frmWayPoint
   If Stat(11) <> 0 Then Unload frmTask
   If Stat(12) <> 0 Then Unload frmMDetect
   If Stat(13) <> 0 Then Unload frmNoteS
   If Stat(14) <> 0 Then Unload frmMakeShip
   If Stat(15) <> 0 Then Unload frmFind
   If Stat(16) <> 0 Then Unload frmReadMess
   If Stat(17) <> 0 Then Unload frmSendMess
   If Stat(18) <> 0 Then Unload frmVCR
   If Stat(19) <> 0 Then Unload frmScore
   If Stat(20) <> 0 Then Unload frmSIM
   Unload frmOptions
   Unload frmAuto
   For iVal1 = 1 To 20
      Stat(iVal1) = 0
   Next iVal1
   giGa1118 = 0
   giGa111A = 0
End Sub

' Sub PrefDumpData - Pref Dump Data
Sub PrefDumpData (pArgI01 As Integer)
    Dim lVal1 As Long
    Dim lVal3 As Long


   lVal1 = 8
   lVal2& = pArgI01%
   lVal3 = (lVal2& - 1) * lVal1 + 3
   Get giG128A(2), lVal3, guGaF68
End Sub

' Sub PrefReadData - Pref Read Data
Sub PrefReadData (pArgI01 As Integer)
    Dim lVal1 As Long
    Dim lVal3 As Long


   lVal1 = 48
   lVal2& = pArgI01%
   lVal3 = (lVal2& - 1) * lVal1 + 3 + 4010
   Get giG128A(2), lVal3, guF72
End Sub

' Sub PrepRace - Prep Race
Sub PrepRace (pArgI01 As Integer)
    Dim lVal1 As Long
    Dim lVal3 As Long






   giGa11D8 = 10
   lVal1 = 156
   lVal2& = pArgI01
   lVal3 = (lVal2& - 1) * lVal1 + 3
   Get giG128A(5), lVal3, Base1
   If giGa11D8 > 10 Then
      End
   End If
End Sub

' Sub ReadBeam - Read Beam
Sub ReadBeam (pArgI01 As Integer, pArgI2 As Integer)
   If pArgI01 < 1 Or pArgI01 > 10 Then Exit Sub
   If pArgI2 = 0 Then
      iVal3 = 36
      sText1$ = gs11F6 + "BEAMSPEC.DAT"
      If Len(Dir$(sText1$)) = 0 Then sText1$ = gsGa11F2 + "BEAMSPEC.DAT"
      iVal4 = FreeFile
      Open sText1$ For Binary As #iVal4
         For iVal5 = 1 To 10
            iVal6 = (iVal5 - 1) * iVal3 + 1
            Get #iVal4, iVal6, gu11BE(iVal5)
         Next iVal5
      Close #iVal4
   Else
      guGaEBE = gu11BE(pArgI01)
   End If
End Sub

' Sub ReadShipDt - Read Ship Dt
Sub ReadShipDt (pArgI01 As Integer)
    Dim lVal1 As Long
    Dim lVal3 As Long
   lVal1 = 85
   lVal2& = pArgI01
   lVal3 = (lVal2& - 1) * lVal1 + 3
   Get giG128A(4), lVal3, Plan1
   If Plan1.ID <> giGa111A Then
      Beep
      ListErrM "PROGRAM ERROR: Planet DATA Load Error!"
   End If
End Sub

' Sub ReadShipMod - Read Ship Mod
Sub ReadShipMod (pArgI01 As Integer)
    Dim lVal1 As Long
    Dim lVal3 As Long
   lVal1 = 85
   lVal2& = pArgI01
   lVal3 = (lVal2& - 1) * lVal1 + 3
   Get giG128A(4), lVal3, guGaC10
End Sub

' Sub ReadShipPos - Read Ship Pos
Sub ReadShipPos (pArgI01 As Integer)
    Dim lVal1 As Long
    Dim lVal3 As Long
   lVal1 = 85
   lVal2& = pArgI01
   lVal3 = (lVal2& - 1) * lVal1 + 3
   Get giG128A(4), lVal3, Plan1
End Sub

' Sub ReadSurf - Read Surf
Sub ReadSurf (pArgI01 As Integer)
    Dim lVal2 As Long
    Dim lVal3 As Long
   lVal1& = pArgI01
   lVal2 = 107
   lVal3 = (lVal1& - 1) * lVal2 + 3
   Get giG128A(1), lVal3, guDA4
End Sub

' Sub ReadTorp - Read Torp
Sub ReadTorp (pArgI01 As Integer, pArgI2 As Integer)
   If pArgI01 < 1 Or pArgI01 > 10 Then Exit Sub
   If pArgI2% = 0 Then
      iVal3 = 38
      sText1$ = gs11F6 + "TORPSPEC.DAT"
      If Len(Dir$(sText1$)) = 0 Then sText1$ = gsGa11F2 + "TORPSPEC.DAT"
      iVal4 = FreeFile
      Open sText1$ For Binary As #iVal4
         For iVal5 = 1 To 10
            iVal6 = (iVal5 - 1) * iVal3 + 1
            Get #iVal4, iVal6, gu118E(iVal5)
         Next iVal5
      Close #iVal4
   Else
      guGaEE4 = gu118E(pArgI01)
   End If
End Sub

' Sub ReadUnitRec - Read Unit Rec
Sub ReadUnitRec (pArgI01 As Integer)
    Dim lVal2 As Long
    Dim lVal3 As Long
   lVal1& = pArgI01
   lVal2 = 107
   lVal3 = (lVal1& - 1) * lVal2 + 3
   Get giG128A(1), lVal3, guGaE12
End Sub

