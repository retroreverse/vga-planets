' --------------------------------------------------------------------------
' MAKETURN.BAS - Turn file (.TRN) diff generation, encryption, and checksums
' --------------------------------------------------------------------------
DefInt A-Z
Dim mVarU008 As PlanData
Dim mVarU0060 As BaseData
Dim mVarU00FE As ShipData
Dim mVarS0016A As String
Dim mVarS00016E As String
Dim mVarS00172 As String
Dim mVarS000176 As String
Dim mVarI00017A As Integer
' Sub CryptTurnDat - Crypt Turn Dat
Sub CryptTurnDat (pArgI0001 As Integer)





   Select Case pArgI0001%
      Case 1
    Dim lValue01 As Long
    Dim lValue03 As Long
    Dim lValue04 As Long
    Dim lValue02 As Long
    Dim lValue07 As Long
    Dim lValue05 As Long
    Dim lValue06 As Long
         lValue01 = 107
      Case 2
         lValue01 = 85
      Case 3
         lValue01 = 156
   End Select
   iValue02 = FreeFile
   Open mVarS000176 + "TEMP.DAT" For Binary As #iValue02
      Select Case pArgI0001%
         Case 1
            Put #iValue02, 1, guDA4
         Case 2
            Put #iValue02, 1, Plan1
         Case 3
            Put #iValue02, 1, Base1
      End Select
      sText001$ = String$(lValue01, 32)
      Get #iValue02, 1, sText001$
   Close #iValue02
   lValue02 = 0
   For lValue03 = 1 To lValue01
      lValue04 = Asc(Mid$(sText001$, lValue03, 1))
      lValue02 = lValue02 + lValue04
   Next lValue03
   Select Case pArgI0001%
      Case 1
         lValue05 = guDA4.ID
         lValue06 = lValue05 * 4 - 3
      Case 2
         lValue05 = Plan1.ID
         lValue06 = lValue05 * 4 + 1997
      Case 3
         lValue05 = Base1.ID
         lValue06 = lValue05 * 4 + 3997
   End Select
   iValue02 = FreeFile
   Open mVarS00016E For Binary As #iValue02
      Get #iValue02, lValue06, lValue07
   Close #iValue02
   If lValue05 = 500 Then Exit Sub
   If lValue07 <> lValue02 Then
      SayTrn "ERROR! : FATAL DATA ERROR!"
      SayTrn "ERROR! : DATA ENCRIPT ERROR!"
      SayTrn "ERROR! : NUMBER " + Str(pArgI0001%)
      Close mVarI00017A
      ListErrM "ERROR!: DATA ENCRIPT ERROR!"
   End If
End Sub

' Sub DiffAllShips - Diff All Ships
Sub DiffAllShips (pArgI0001 As Integer)
   pArgI0001 = 0
   sText001$ = "SHIP" + LTrim$(Str$(gi10EA)) + ".DAT"
   If Len(Dir$(mVarS000176 + sText001$)) = 0 Then
      pArgI0001 = 1
   End If
   sText001$ = "SHIP" + LTrim$(Str$(gi10EA)) + ".DIS"
   If Len(Dir$(mVarS000176 + sText001$)) = 0 Then
      pArgI0001 = 1
   End If
End Sub

' Sub DiffOneShp - Diff One Shp
Sub DiffOneShp (pArgI0002 As Integer)
    Dim qBuf0001 As String * 1
    Dim lValue01 As Long
    Dim lValue02 As Long
    Dim lValue03 As Long
    Dim lValue04 As Long





   lValue01 = gi10EA
   lValue02 = 667
   sText001$ = "SHIP" + LTrim$(Str$(lValue01)) + ".DAT"
   GoSub L_77a
   sText001$ = "SHIP" + LTrim$(Str$(lValue01)) + ".DIS"
   GoSub L_77a
   iValue01 = FreeFile
   Open mVarS000176 + "FIZZ.BIN" For Binary As #iValue01
      lValue03 = (lValue01 - 1) * 12 + 1
      Get #iValue01, lValue03, lValue04
   Close #iValue01
   If lValue04 <> lValue02 Then
      pArgI0002% = 0
      Exit Sub
   End If
   lValue02 = 1667
   sText001$ = "PDATA" + LTrim$(Str$(lValue01)) + ".DAT"
   GoSub L_77a
   sText001$ = "PDATA" + LTrim$(Str$(lValue01)) + ".DIS"
   GoSub L_77a
   iValue01 = FreeFile
   Open mVarS000176 + "FIZZ.BIN" For Binary As #iValue01
      lValue03 = (lValue01 - 1) * 12 + 5
      Get #iValue01, lValue03, lValue04
   Close #iValue01
   If lValue04 <> lValue02 Then
      pArgI0002% = 0
      Exit Sub
   End If
   lValue02 = 1262
   sText001$ = "BDATA" + LTrim$(Str$(lValue01)) + ".DAT"
   GoSub L_77a
   sText001$ = "BDATA" + LTrim$(Str$(lValue01)) + ".DIS"
   GoSub L_77a
   iValue01 = FreeFile
   Open mVarS000176 + "FIZZ.BIN" For Binary As #iValue01
      lValue03 = (lValue01 - 1) * 12 + 9
      Get #iValue01, lValue03, lValue04
   Close #iValue01
   If lValue02 <> lValue04 Then
      pArgI0002% = 0
      Exit Sub
   End If
   pArgI0002% = 1
   Exit Sub

L_77a:
   iValue01 = FreeFile
   Open mVarS000176 + sText001$ For Binary As #iValue01
      iValue03 = LOF(iValue01)
      For iValue04 = 1 To iValue03
         Get #iValue01, iValue04, qBuf0001
         lValue02 = lValue02 + Asc(qBuf0001)
      Next iValue04
   Close #iValue01
Return
End Sub

' Sub DropTempLockF - Drop Temp Lock F
Sub DropTempLockF ()
   iValue01 = FreeFile
   Open mVarS000176 + "TEMPLOCK.DAT" For Binary As #iValue01
      sText001$ = String$(40, 0)
      Put #iValue01, 1, sText001$
   Close #iValue01
End Sub

' Sub EmitPlanDiff - Emit Plan Diff
Sub EmitPlanDiff ()
    Dim lValue01 As Long





































   iValue01 = Base1.ID
   sText001$ = "TEMP" + LTrim$(Str$(gi10EA)) + ".TRN"
   iValue02 = FreeFile
   Open mVarS000176 + sText001$ For Binary As #iValue02
   sText001$ = "FAT" + LTrim$(Str$(gi10EA)) + ".TRN"
   iValue03 = FreeFile
   Open mVarS000176 + sText001$ For Binary As #iValue03
      If Base1.Defense <> mVarU0060.Defense Then
         GoT 40, iValue01, iValue02, iValue03
         Put #iValue02, glGa111C, Base1.Defense
         glGa111C = glGa111C + 2
      End If
      If Base1.ETech <> mVarU0060.ETech Then
         GoT 41, iValue01, iValue02, iValue03
         Put #iValue02, glGa111C, Base1.ETech
         glGa111C = glGa111C + 2
      End If
      If Base1.HTech <> mVarU0060.HTech Then
         GoT 42, iValue01, iValue02, iValue03
         Put #iValue02, glGa111C, Base1.HTech
         glGa111C = glGa111C + 2
      End If
      If Base1.BTech <> mVarU0060.BTech Then
         GoT 43, iValue01, iValue02, iValue03
         Put #iValue02, glGa111C, Base1.BTech
         glGa111C = glGa111C + 2
      End If
      iValue04 = 0
      For iValue5 = 1 To 9
         If Base1.Engine(iValue5) <> mVarU0060.Engine(iValue5) Then iValue04 = 1
      Next iValue5
      If iValue04 = 1 Then
         GoT 44, iValue01, iValue02, iValue03
         For iValue5 = 1 To 9
            Put #iValue02, glGa111C, Base1.Engine(iValue5)
            glGa111C = glGa111C + 2
         Next iValue5
      End If
      iValue04 = 0
      For iValue5 = 1 To 20
         If Base1.HullNo(iValue5) <> mVarU0060.HullNo(iValue5) Then iValue04 = 1
      Next iValue5
      If iValue04 = 1 Then
         GoT 45, iValue01, iValue02, iValue03
         For iValue5 = 1 To 20
            Put #iValue02, glGa111C, Base1.HullNo(iValue5)
            glGa111C = glGa111C + 2
         Next iValue5
      End If
      iValue04 = 0
      For iValue5 = 1 To 10
         If Base1.BeamSt(iValue5) <> mVarU0060.BeamSt(iValue5) Then iValue04 = 1
      Next iValue5
      If iValue04 = 1 Then
         GoT 46, iValue01, iValue02, iValue03
         For iValue5 = 1 To 10
            Put #iValue02, glGa111C, Base1.BeamSt(iValue5)
            glGa111C = glGa111C + 2
         Next iValue5
      End If
      iValue04 = 0
      For iValue5 = 1 To 10
         If Base1.TubeSt(iValue5) <> mVarU0060.TubeSt(iValue5) Then iValue04 = 1
      Next iValue5
      If iValue04 = 1 Then
         GoT 47, iValue01, iValue02, iValue03
         For iValue5 = 1 To 10
            Put #iValue02, glGa111C, Base1.TubeSt(iValue5)
            glGa111C = glGa111C + 2
         Next iValue5
      End If
      iValue04 = 0
      For iValue5 = 1 To 10
         If Base1.TorpStored(iValue5) <> mVarU0060.TorpStored(iValue5) Then iValue04 = 1
      Next iValue5
      If iValue04 = 1 Then
         GoT 48, iValue01, iValue02, iValue03
         For iValue5 = 1 To 10
            Put #iValue02, glGa111C, Base1.TorpStored(iValue5)
            glGa111C = glGa111C + 2
         Next iValue5
      End If
      If Base1.Fightr <> mVarU0060.Fightr Then
         GoT 49, iValue01, iValue02, iValue03
         Put #iValue02, glGa111C, Base1.Fightr
         glGa111C = glGa111C + 2
      End If
      If Base1.RecycleShpID <> mVarU0060.RecycleShpID Then
         GoT 50, iValue01, iValue02, iValue03
         Put #iValue02, glGa111C, Base1.RecycleShpID
         glGa111C = glGa111C + 2
      End If
      If Base1.RecycleOperation <> mVarU0060.RecycleOperation Then
         GoT 51, iValue01, iValue02, iValue03
         Put #iValue02, glGa111C, Base1.RecycleOperation
         glGa111C = glGa111C + 2
      End If
      If Base1.Mission <> mVarU0060.Mission Then
         GoT 52, iValue01, iValue02, iValue03
         Put #iValue02, glGa111C, Base1.Mission
         glGa111C = glGa111C + 2
      End If
         GoT 53, iValue01, iValue02, iValue03
         Put #iValue02, glGa111C, Base1.BuildHull
         glGa111C = glGa111C + 2
         Put #iValue02, glGa111C, Base1.BuildEngn
         glGa111C = glGa111C + 2
         Put #iValue02, glGa111C, Base1.BuildBeam
         glGa111C = glGa111C + 2
         Put #iValue02, glGa111C, Base1.BuildBeamN
         glGa111C = glGa111C + 2
         Put #iValue02, glGa111C, Base1.BuildTube
         glGa111C = glGa111C + 2
         Put #iValue02, glGa111C, Base1.BuildTubeN
         glGa111C = glGa111C + 2
         Put #iValue02, glGa111C, Base1.BuildFight
         glGa111C = glGa111C + 2
      If Base1.TTech <> mVarU0060.TTech Then
         GoT 54, iValue01, iValue02, iValue03
         Put #iValue02, glGa111C, Base1.TTech
         glGa111C = glGa111C + 2
      End If
      lValue01 = (glGa1120 - 5) \ 4
      Put #iValue03, 1, lValue01
   Close #iValue03
   Close #iValue02
End Sub

' Sub EmitSbasDiff - Emit Sbas Diff
Sub EmitSbasDiff ()
    Dim qBuf0001 As String * 1
    Dim lValue01 As Long





   sText001$ = "TEMP" + LTrim$(Str$(gi10EA)) + ".TRN"
   iValue01 = FreeFile
   Open mVarS000176 + sText001$ For Binary As #iValue01
   sText001$ = "FAT" + LTrim$(Str$(gi10EA)) + ".TRN"
   iValue02 = FreeFile
   Open mVarS000176 + sText001$ For Binary As #iValue02
      iValue03 = FreeFile
      Open mVarS000176 + "GEN" + LTrim$(Str$(gi10EA)) + ".DAT" For Binary As #iValue03
         Get #iValue03, 142, iValue04
         If iValue04 = 13 Then
            For iValue5 = 1 To 10
               Get #iValue03, 143 + iValue5, qBuf0001
               sText02$ = sText02$ + qBuf0001
            Next iValue5
            GoT 61, 0, iValue01, iValue02
            Put #iValue01, glGa111C, sText02$
            glGa111C = glGa111C + 10
            SayTrn "NEW PASSWORD"
         End If
      Close #iValue03
      lValue01 = (glGa1120 - 5) \ 4
      Put #iValue02, 1, lValue01
   Close #iValue02
   Close #iValue01
End Sub

' Sub EmitTurnAllRec - Emit Turn All Rec
Sub EmitTurnAllRec ()
    Dim lValue01 As Long































   sText001$ = "TEMP" + LTrim$(Str$(gi10EA)) + ".TRN"
   iValue01 = FreeFile
   Open mVarS000176 + sText001$ For Binary As #iValue01
   sText001$ = "FAT" + LTrim$(Str$(gi10EA)) + ".TRN"
   iValue02 = FreeFile
   Open mVarS000176 + sText001$ For Binary As #iValue02
      iValue03 = Plan1.ID
      If Plan1.FCode <> mVarU008.FCode Then
         GoT 21, iValue03, iValue01, iValue02
         Put #iValue01, glGa111C, Plan1.FCode
         glGa111C = glGa111C + 3
      End If
      If Plan1.Mines <> mVarU008.Mines Then
         GoT 22, iValue03, iValue01, iValue02
         Put #iValue01, glGa111C, Plan1.Mines
         glGa111C = glGa111C + 2
      End If
      If Plan1.Factories <> mVarU008.Factories Then
         GoT 23, iValue03, iValue01, iValue02
         Put #iValue01, glGa111C, Plan1.Factories
         glGa111C = glGa111C + 2
      End If
      If Plan1.Def <> mVarU008.Def Then
         GoT 24, iValue03, iValue01, iValue02
         Put #iValue01, glGa111C, Plan1.Def
         glGa111C = glGa111C + 2
      End If
      If Plan1.Neut <> mVarU008.Neut Then
         GoT 25, iValue03, iValue01, iValue02
         Put #iValue01, glGa111C, Plan1.Neut
         glGa111C = glGa111C + 4
      End If
      If Plan1.Trit <> mVarU008.Trit Then
         GoT 26, iValue03, iValue01, iValue02
         Put #iValue01, glGa111C, Plan1.Trit
         glGa111C = glGa111C + 4
      End If
      If Plan1.Dura <> mVarU008.Dura Then
         GoT 27, iValue03, iValue01, iValue02
         Put #iValue01, glGa111C, Plan1.Dura
         glGa111C = glGa111C + 4
      End If
      If Plan1.Moly <> mVarU008.Moly Then
         GoT 28, iValue03, iValue01, iValue02
         Put #iValue01, glGa111C, Plan1.Moly
         glGa111C = glGa111C + 4
      End If
      If Plan1.Clan <> mVarU008.Clan Then
         GoT 29, iValue03, iValue01, iValue02
         Put #iValue01, glGa111C, Plan1.Clan
         glGa111C = glGa111C + 4
      End If
      If Plan1.Supp <> mVarU008.Supp Then
         GoT 30, iValue03, iValue01, iValue02
         Put #iValue01, glGa111C, Plan1.Supp
         glGa111C = glGa111C + 4
      End If
      If Plan1.Money <> mVarU008.Money Then
         GoT 31, iValue03, iValue01, iValue02
         Put #iValue01, glGa111C, Plan1.Money
         glGa111C = glGa111C + 4
      End If
      If Plan1.CTax <> mVarU008.CTax Then
         GoT 32, iValue03, iValue01, iValue02
         Put #iValue01, glGa111C, Plan1.CTax
         glGa111C = glGa111C + 2
      End If
      If Plan1.NTax <> mVarU008.NTax Then
         GoT 33, iValue03, iValue01, iValue02
         Put #iValue01, glGa111C, Plan1.NTax
         glGa111C = glGa111C + 2
      End If
      If Plan1.BuildBase > 0 Then
         GoT 34, iValue03, iValue01, iValue02
      End If
      lValue01 = (glGa1120 - 5) \ 4
      Put #iValue02, 1, lValue01
   Close #iValue02
   Close #iValue01
End Sub

' Sub EmitTurnHead - Emit Turn Head
Sub EmitTurnHead ()
    Dim lValue01 As Long







































   sText001$ = "TEMP" + LTrim$(Str$(gi10EA)) + ".TRN"
   iValue01 = FreeFile
   Open mVarS000176 + sText001$ For Binary As #iValue01
   sText001$ = "FAT" + LTrim$(Str$(gi10EA)) + ".TRN"
   iValue02 = FreeFile
   Open mVarS000176 + sText001$ For Binary As #iValue02
      iValue03 = guDA4.ID
      If guDA4.FCode <> mVarU00FE.FCode Then
         GoT 1, iValue03, iValue01, iValue02
         Put #iValue01, glGa111C, guDA4.FCode
         glGa111C = glGa111C + 3
      End If
      If guDA4.Warp <> mVarU00FE.Warp Then
         GoT 2, iValue03, iValue01, iValue02
         Put #iValue01, glGa111C, guDA4.Warp
         glGa111C = glGa111C + 2
      End If
      If guDA4.XDis <> mVarU00FE.XDis Or guDA4.YDis <> mVarU00FE.YDis Then
         GoT 3, iValue03, iValue01, iValue02
         Put #iValue01, glGa111C, guDA4.XDis
         glGa111C = glGa111C + 2
         Put #iValue01, glGa111C, guDA4.YDis
         glGa111C = glGa111C + 2
      End If
      If guDA4.Mission <> mVarU00FE.Mission Then
         GoT 4, iValue03, iValue01, iValue02
         Put #iValue01, glGa111C, guDA4.Mission
         glGa111C = glGa111C + 2
      End If
      If guDA4.Enemy <> mVarU00FE.Enemy Then
         GoT 5, iValue03, iValue01, iValue02
         Put #iValue01, glGa111C, guDA4.Enemy
         glGa111C = glGa111C + 2
      End If
      If guDA4.Tow <> mVarU00FE.Tow Then
         GoT 6, iValue03, iValue01, iValue02
         Put #iValue01, glGa111C, guDA4.Tow
         glGa111C = glGa111C + 2
      End If
      If guDA4.Nm <> mVarU00FE.Nm Then
         GoT 7, iValue03, iValue01, iValue02
         Put #iValue01, glGa111C, guDA4.Nm
         glGa111C = glGa111C + 20
      End If
      iValue04 = 0
      If (guDA4.UNe <> mVarU00FE.UNe) Or (guDA4.UTr <> mVarU00FE.UTr) Then iValue04 = 1
      If (guDA4.UDu <> mVarU00FE.UDu) Or (guDA4.UMo <> mVarU00FE.UMo) Then iValue04 = 1
      If (guDA4.UClan <> mVarU00FE.UClan) Or (guDA4.USu <> mVarU00FE.USu) Then iValue04 = 1
      If iValue04 = 1 Then
         GoT 8, iValue03, iValue01, iValue02
         Put #iValue01, glGa111C, guDA4.UNe
         glGa111C = glGa111C + 2
         Put #iValue01, glGa111C, guDA4.UTr
         glGa111C = glGa111C + 2
         Put #iValue01, glGa111C, guDA4.UDu
         glGa111C = glGa111C + 2
         Put #iValue01, glGa111C, guDA4.UMo
         glGa111C = glGa111C + 2
         Put #iValue01, glGa111C, guDA4.UClan
         glGa111C = glGa111C + 2
         Put #iValue01, glGa111C, guDA4.USu
         glGa111C = glGa111C + 2
         Put #iValue01, glGa111C, guDA4.UnloadID
         glGa111C = glGa111C + 2
      End If
      iValue04 = 0
      If (guDA4.XferNe <> mVarU00FE.XferNe) Or (guDA4.XferTr <> mVarU00FE.XferTr) Then iValue04 = 1
      If (guDA4.XferDu <> mVarU00FE.XferDu) Or (guDA4.XferMo <> mVarU00FE.XferMo) Then iValue04 = 1
      If (guDA4.XferCo <> mVarU00FE.XferCo) Or (guDA4.XferSu <> mVarU00FE.XferSu) Then iValue04 = 1
      If iValue04 = 1 Then
         GoT 9, iValue03, iValue01, iValue02
         Put #iValue01, glGa111C, guDA4.XferNe
         glGa111C = glGa111C + 2
         Put #iValue01, glGa111C, guDA4.XferTr
         glGa111C = glGa111C + 2
         Put #iValue01, glGa111C, guDA4.XferDu
         glGa111C = glGa111C + 2
         Put #iValue01, glGa111C, guDA4.XferMo
         glGa111C = glGa111C + 2
         Put #iValue01, glGa111C, guDA4.XferCo
         glGa111C = glGa111C + 2
         Put #iValue01, glGa111C, guDA4.XferSu
         glGa111C = glGa111C + 2
         Put #iValue01, glGa111C, guDA4.TransShipID
         glGa111C = glGa111C + 2
      End If
      If guDA4.Intercp <> mVarU00FE.Intercp Then
         GoT 10, iValue03, iValue01, iValue02
         Put #iValue01, glGa111C, guDA4.Intercp
         glGa111C = glGa111C + 2
      End If
      If guDA4.Neut <> mVarU00FE.Neut Then
         GoT 11, iValue03, iValue01, iValue02
         Put #iValue01, glGa111C, guDA4.Neut
         glGa111C = glGa111C + 2
      End If
      If guDA4.Trit <> mVarU00FE.Trit Then
         GoT 12, iValue03, iValue01, iValue02
         Put #iValue01, glGa111C, guDA4.Trit
         glGa111C = glGa111C + 2
      End If
      If guDA4.Dura <> mVarU00FE.Dura Then
         GoT 13, iValue03, iValue01, iValue02
         Put #iValue01, glGa111C, guDA4.Dura
         glGa111C = glGa111C + 2
      End If
      If guDA4.Moly <> mVarU00FE.Moly Then
         GoT 14, iValue03, iValue01, iValue02
         Put #iValue01, glGa111C, guDA4.Moly
         glGa111C = glGa111C + 2
      End If
      If guDA4.Supp <> mVarU00FE.Supp Then
         GoT 15, iValue03, iValue01, iValue02
         Put #iValue01, glGa111C, guDA4.Supp
         glGa111C = glGa111C + 2
      End If
      If guDA4.Col <> mVarU00FE.Col Then
         GoT 16, iValue03, iValue01, iValue02
         Put #iValue01, glGa111C, guDA4.Col
         glGa111C = glGa111C + 2
      End If
      If guDA4.Tube <> mVarU00FE.Tube Then
         GoT 17, iValue03, iValue01, iValue02
         Put #iValue01, glGa111C, guDA4.Tube
         glGa111C = glGa111C + 2
      End If
      If guDA4.Cash <> mVarU00FE.Cash Then
         GoT 18, iValue03, iValue01, iValue02
         Put #iValue01, glGa111C, guDA4.Cash
         glGa111C = glGa111C + 2
      End If
      lValue01 = (glGa1120 - 5) \ 4
      Put #iValue02, 1, lValue01
   Close #iValue02
   Close #iValue01
End Sub

' Sub MakeTn - Make Tn
Sub MakeTn ()








   SayTrn "Compiling turn file: " + mVarS0016A
    Dim lValue01 As Long
    Dim lValue06 As Long
    Dim lValue02 As Long
    Dim lValue07 As Long
    Dim lValue03 As Long
    Dim qBuf004 As String * 1
    Dim qBuf003 As String * 100
    Dim qBuf002 As String * 1000
    Dim qBuf0001 As String * 18
    Dim lValue05 As Long
    Dim lValue04 As Long
   sText001$ = "GEN" + LTrim$(Str$(gi10EA)) + ".DAT"
   iValue01 = FreeFile
   Open mVarS000176 + sText001$ For Binary As #iValue01
      Get #iValue01, 1, qBuf0001
      Get #iValue01, 156, iValue02
   Close #iValue01
   iValue01 = FreeFile
   Open mVarS0016A For Output As #iValue01
   Close #iValue01
   iValue01 = FreeFile
   Open mVarS0016A For Binary As #iValue01
      sText02$ = "FAT" + LTrim$(Str$(gi10EA)) + ".TRN"
      iValue03 = FreeFile
      Open mVarS000176 + sText02$ For Binary As #iValue03
         Put #iValue01, 1, gi10EA
         Get #iValue03, 1, lValue01
         Put #iValue01, 3, lValue01
         Put #iValue01, 7, qBuf0001
         Put #iValue01, 27, iValue02
         If lValue01 > 0 Then
            SayTrn "NC = " + Str(lValue01)
            lValue02 = (lValue01 - 1) * 4 + 33
            For lValue03 = 1 To lValue01
               DoEvents
               lValue04 = (lValue03 - 1) * 4 + 5
               lValue05 = lValue04 + 25
               Get #iValue03, lValue04, lValue06
               lValue06 = lValue06 + lValue02
               Put #iValue01, lValue05, lValue06
            Next lValue03
         End If
      Close #iValue03
      If lValue01 > 0 Then
         sText02$ = "TEMP" + LTrim$(Str$(gi10EA)) + ".TRN"
         iValue03 = FreeFile
         Open mVarS000176 + sText02$ For Binary As #iValue03
            lValue07 = LOF(iValue03)
            For lValue03 = 1 To lValue07
               DoEvents
               While lValue07 - lValue03 > 1000
                  Get #iValue03, lValue03, qBuf002
                  lValue05 = lValue03 + lValue02
                  Put #iValue01, lValue05, qBuf002
                  lValue03 = lValue03 + 1000
               Wend
               While lValue07 - lValue03 > 100
                  Get #iValue03, lValue03, qBuf003
                  lValue05 = lValue03 + lValue02
                  Put #iValue01, lValue05, qBuf003
                  lValue03 = lValue03 + 100
               Wend
               Get #iValue03, lValue03, qBuf004
               lValue05 = lValue03 + lValue02
               Put #iValue01, lValue05, qBuf004
            Next lValue03
         Close #iValue03
      End If
   Close #iValue01
   sText02$ = "FAT" + LTrim$(Str$(gi10EA)) + ".TRN"
   If Len(Dir$(mVarS000176 + sText02$)) > 0 Then Kill mVarS000176 + sText02$
   sText02$ = "TEMP" + LTrim$(Str$(gi10EA)) + ".TRN"
   If Len(Dir$(mVarS000176 + sText02$)) > 0 Then Kill mVarS000176 + sText02$
   SignTurn
End Sub

' Sub PackTurn - Pack Turn
Sub PackTurn ()



   glGa111C = 1
   glGa1120 = 5
   SayTrn " "
   SayTrn "Player " + Str$(gi10EA)
   SayTrn " data files have been found..."
    Dim lValue01 As Long
    Dim lValue02 As Long
    Dim lValue03 As Long
   sText001$ = "SHIP" + LTrim$(Str(gi10EA)) + ".DAT"
   iValue01 = FreeFile
   Open mVarS000176 + sText001$ For Binary As #iValue01
      Get #iValue01, 1, iValue02
   Close #iValue01
   SayTrn Str(iValue02) + " ships"
   If iValue02 > 0 Then
      For lValue01 = 1 To iValue02
         DoEvents
         lValue02 = 107
         lValue03 = (lValue01 - 1) * lValue02 + 3
         sText001$ = "SHIP" + LTrim$(Str$(gi10EA)) + ".DAT"
         iValue01 = FreeFile
         Open mVarS000176 + sText001$ For Binary As #iValue01
            Get #iValue01, lValue03, guDA4
         Close #iValue01
         CryptTurnDat 1
         sText001$ = "SHIP" + LTrim$(Str$(gi10EA)) + ".DIS"
         iValue01 = FreeFile
         Open mVarS000176 + sText001$ For Binary As #iValue01
            Get #iValue01, lValue03, mVarU00FE
         Close #iValue01
         EmitTurnHead
      Next lValue01
   End If
   sText001$ = "PDATA" + LTrim$(Str$(gi10EA)) + ".DAT"
   iValue01 = FreeFile
   Open mVarS000176 + sText001$ For Binary As #iValue01
      Get #iValue01, 1, iValue03
   Close #iValue01
   SayTrn Str(iValue03) + " planets"
   If iValue03 > 0 Then
      For lValue01 = 1 To iValue03
         DoEvents
         lValue02 = 85
         lValue03 = (lValue01 - 1) * lValue02 + 3
         sText001$ = "PDATA" + Trim(Str(gi10EA)) + ".DAT"
         iValue01 = FreeFile
         Open mVarS000176 + sText001$ For Binary As #iValue01
            Get #iValue01, lValue03, Plan1
         Close #iValue01
         If Plan1.Race = gi10EA Then
            CryptTurnDat 2
            sText001$ = "PDATA" + Trim(Str(gi10EA)) + ".DIS"
            iValue01 = FreeFile
            Open mVarS000176 + sText001$ For Binary As #iValue01
               Get #iValue01, lValue03, mVarU008
            Close #iValue01
            EmitTurnAllRec
         End If
      Next lValue01
   End If
   sText001$ = "BDATA" + LTrim$(Str$(gi10EA)) + ".DAT"
   iValue01 = FreeFile
   Open mVarS000176 + sText001$ For Binary As #iValue01
      Get #iValue01, 1, iValue04
   Close #iValue01
   SayTrn Str(iValue04) + " bases"
   If iValue04 > 0 Then
      For lValue01 = 1 To iValue04
         DoEvents
         lValue02 = 156
         lValue03 = (lValue01 - 1) * lValue02 + 3
         sText001$ = "BDATA" + LTrim$(Str$(gi10EA)) + ".DAT"
         iValue01 = FreeFile
         Open mVarS000176 + sText001$ For Binary As #iValue01
            Get #iValue01, lValue03, Base1
         Close #iValue01
         CryptTurnDat 3
         sText001$ = "BDATA" + LTrim$(Str$(gi10EA)) + ".DIS"
         iValue01 = FreeFile
         Open mVarS000176 + sText001$ For Binary As #iValue01
            Get #iValue01, lValue03, mVarU0060
         Close #iValue01
         EmitPlanDiff
      Next lValue01
   End If
   EmitSbasDiff
   SendMessDat
   MakeTn
End Sub

' Sub PutTrnFl - Put Trn Fl
Sub PutTrnFl (pArgS001 As String, pArgS002 As String, pArgI0001 As Integer)








   iValue02 = pArgI0001
   mVarS000176 = pArgS001$
   mVarS00172 = pArgS002$
   mVarS0016A = Trim(pArgS002$) + "PLAYER" + Trim(Str(pArgI0001%)) + ".TRN"
   mVarS00016E = Trim(pArgS001$) + "CONTRL" + Trim(Str(pArgI0001%)) + ".DAT"
   sText03$ = mVarS000176 + "MT" + Trim(Str(pArgI0001)) + ".TXT"
   If Len(Dir(sText03$)) > 0 Then
      Kill (sText03$)
   End If
   mVarI00017A = FreeFile
   Open sText03$ For Binary As mVarI00017A
   SayTrn " VGA Planets 3.5 for Windows"
   SayTrn " Turn File Maker Version 3.50 "
   SayTrn " Copyright 1995, All rights reserved."
   SayTrn " By Tim Wisseman"
   If Len(Dir$(mVarS00016E)) > 0 Then
      SayTrn "Reading data files in:"
      SayTrn "   " + mVarS000176
      SayTrn "For Race Number: " + Str$(pArgI0001%)
      SayTrn "( " + Tribe(pArgI0001, 1) + " )"
      SayTrn " Game: " + guGaA74.Password
   Else
      SayTrn "Error:  V3.5 Data files not found!"
      Close mVarI00017A
      Exit Sub
   End If
   DiffAllShips iValue03
   iValue04 = 0
   If iValue03 = 0 Then
      iValue04 = 1
      PackTurn
      SetCmdB
      SayTrn mVarS0016A
      SayTrn "TRN file has been complied"
   End If
   SayTrn "  "
   SayTrn "  "
   Close mVarI00017A
End Sub

' Sub SendMessDat - Send Mess Dat
Sub SendMessDat ()
    Dim lValue04 As Long
    Dim lValue03 As Long
    Dim qBuf0001 As String * 1
    Dim lValue02 As Long
    Dim lValue01 As Long












   sText001$ = "MESS35" + LTrim$(Str$(gi10EA)) + ".DAT"
   iValue01 = FreeFile
   Open mVarS000176 + sText001$ For Binary As #iValue01
      Get #iValue01, 1, iValue02
   Close #iValue01
   If iValue02 > 0 Then
      For lValue01 = 1 To iValue02
         DoEvents
         sText001$ = "TEMP" + LTrim$(Str$(gi10EA)) + ".TRN"
         iValue03 = FreeFile
         Open mVarS000176 + sText001$ For Binary As #iValue03
         sText001$ = "FAT" + LTrim$(Str$(gi10EA)) + ".TRN"
         iValue04 = FreeFile
         Open mVarS000176 + sText001$ For Binary As #iValue04
         sText001$ = "MESS35" + LTrim$(Str$(gi10EA)) + ".DAT"
         iValue01 = FreeFile
         Open mVarS000176 + sText001$ For Binary As #iValue01
            lValue02 = 21 + (lValue01 - 1) * 616
            Get #iValue01, lValue02, qBuf0001
            If qBuf0001 = "1" Then
               sText02$ = String$(12, 32)
               Get #iValue01, lValue02 + 1, sText02$
               Get #iValue01, lValue02 + 13, iValue5
               sText03$ = String$(600, 32)
               Get #iValue01, lValue02 + 15, sText03$
               SumTurnC sText03$, 39
               For iValue6 = 1 To 12
                  DoEvents
                  If Mid$(sText02$, iValue6, 1) = "1" Then
                     lValue03 = lValue03 + Len(sText03$)
                     iValue7 = 60
                     Put #iValue03, glGa111C, iValue7
                     Put #iValue04, glGa1120, glGa111C
                     glGa1120 = glGa1120 + 4
                     glGa111C = glGa111C + 2
                     Put #iValue03, glGa111C, iValue5
                     glGa111C = glGa111C + 2
                     Put #iValue03, glGa111C, gi10EA
                     glGa111C = glGa111C + 2
                     Put #iValue03, glGa111C, iValue6
                     glGa111C = glGa111C + 2
                     Put #iValue03, glGa111C, sText03$
                     glGa111C = glGa111C + Len(sText03$)
                     SayTrn "Sending Message To: " + Tribe(iValue6, 3)
                  End If
               Next iValue6
            End If
            lValue04 = (glGa1120 - 5) \ 4
            Put #iValue04, 1, lValue04
         Close #iValue01
         Close #iValue04
         Close #iValue03
      Next lValue01
   End If
End Sub

' Sub GoT - Go T
Sub GoT (pArgI0002 As Integer, pArgI004 As Integer, pArgI0001 As Integer, pArgI003 As Integer)
      Put #pArgI0001, glGa111C, pArgI0002
      Put #pArgI003, glGa1120, glGa111C
      glGa1120 = glGa1120 + 4
      glGa111C = glGa111C + 2
      Put #pArgI0001, glGa111C, pArgI004
      glGa111C = glGa111C + 2
End Sub

' Sub SayTrn - Say Trn
Sub SayTrn (pArgS001 As String)
    Static mVarQ00250(12) As String * 60
    Static mVarI00266 As Integer
   mVarI00266 = mVarI00266 + 1
   If mVarI00266 > 12 Then
      For iValue01 = 1 To 11
         mVarQ00250(iValue01) = mVarQ00250(iValue01 + 1)
      Next iValue01
      mVarI00266 = 12
   End If
   If Len(pArgS001$) > 60 Then pArgS001$ = Left$(pArgS001$, 50)
   mVarQ00250(mVarI00266) = pArgS001$
   sText02$ = ""
   For iValue01 = 1 To 12
      sText02$ = sText02$ + mVarQ00250(iValue01) + Chr$(13) + Chr$(10)
   Next iValue01
   frmMakeTurn.txtMaketurn.Text = sText02$
   frmMakeTurn.Refresh
   sText02$ = ""
   pArgS001$ = pArgS001$ + Chr$(13) + Chr$(10)
   Put #mVarI00017A, , pArgS001$
End Sub

' Sub SetCmdB - Set Cmd B
Sub SetCmdB ()
    Dim u290 As Long
    Dim lValue02 As Long
    Dim lValue01 As Long
    Dim lValue03 As Long
   iValue01 = FreeFile
   Open mVarS0016A For Binary As #iValue01
      lValue01 = LOF(iValue01) - 43
      iValue02 = FreeFile
      For lValue02 = 1 To 11
         lValue03 = lValue02 * 4 - 3
         Put #iValue01, lValue01, glG1562(lValue02)
         lValue01 = lValue01 + 4
      Next lValue02
   Close #iValue01
End Sub

' Sub SignTurn - Sign Turn
Sub SignTurn ()
    Dim qBuf002 As String * 1
    Dim qBuf004 As String * 100
    Dim qBuf003 As String * 1000
    Dim qBuf0001 As String * 18
    Dim lValue01 As Long
    Dim lValue04 As Long
    Dim lValue02 As Long
    Dim lValue03 As Long
    Dim lValue05 As Long
    Dim lValue06 As Long
    Dim lValue07 As Long
    Dim lValue8 As Long













   sText001$ = "GEN" + LTrim$(Str$(gi10EA)) + ".DAT"
   iValue01 = FreeFile
   Open mVarS000176 + sText001$ For Binary As #iValue01
      Get #iValue01, 1, qBuf0001
   Close #iValue01
   lValue01 = 13
   For lValue02 = 1 To Len(qBuf0001)
      lValue01 = lValue01 + Asc(Mid$(qBuf0001, lValue02, 1)) * 3
   Next lValue02
   iValue01 = FreeFile
   Open mVarS0016A For Binary As #iValue01
      lValue03 = LOF(iValue01)
      lValue04 = lValue03 + 1
      sText02$ = "VER3.500"
      Put #iValue01, lValue04, sText02$
      lValue04 = lValue04 + 8
      Put #iValue01, lValue04, glG157A
      lValue04 = lValue04 + 4
      Put #iValue01, lValue04, glG157E
      lValue04 = lValue04 + 4
      Put #iValue01, lValue04, gqG1584
      lValue04 = lValue04 + 25
      Put #iValue01, lValue04, gqG15A0
      lValue04 = lValue04 + 25
      Put #iValue01, lValue04, gqG15BC
      lValue04 = lValue04 + 25
      Put #iValue01, lValue04, gqG15D8
      lValue04 = lValue04 + 25
      Put #iValue01, lValue04, gqG162C
      lValue04 = lValue04 + 50
      Put #iValue01, lValue04, gqG1660
      lValue04 = lValue04 + 50
      For lValue02 = 1 To 100
         iValue02 = Rnd * 100 + 64
         qBuf002 = Chr$(iValue02)
         Put #iValue01, lValue04, qBuf002
         lValue04 = lValue04 + 1
      Next lValue02
   Close #iValue01
   iValue01 = FreeFile
   Open mVarS0016A For Binary As #iValue01
      lValue03 = LOF(iValue01)
      For lValue05 = 1 To lValue03
         While lValue03 - lValue05 > 1000
            Get #iValue01, lValue05, qBuf003
            For lValue02 = 1 To 1000
               lValue01 = lValue01 + Asc(Mid$(qBuf003, lValue02, 1))
            Next lValue02
            lValue05 = lValue05 + 1000
         Wend
         While lValue03 - lValue05 > 100
            Get #iValue01, lValue05, qBuf004
            For lValue02 = 1 To 100
               lValue01 = lValue01 + Asc(Mid$(qBuf004, lValue02, 1))
            Next lValue02
            lValue05 = lValue05 + 100
         Wend
         Get #iValue01, lValue05, qBuf002
         lValue01 = lValue01 + Asc(qBuf002)
      Next lValue05
      lValue06 = lValue03 + 1
      Put #iValue01, lValue06, lValue01
      iValue03 = FreeFile
      Open mVarS000176 + "FIZZ.BIN" For Binary As #iValue03
         For lValue02 = 1 To 25
            lValue07 = (lValue02 * 4) + 133
            Get #iValue03, lValue07, lValue8
            lValue06 = (lValue02 * 4) + 5 + lValue03
            Put #iValue01, lValue06, lValue8
         Next lValue02
         For lValue02 = 1 To 25
            lValue07 = (lValue02 * 4) + 233
            Get #iValue03, lValue07, lValue8
            lValue06 = (lValue02 * 4) + 105 + lValue03
            Put #iValue01, lValue06, lValue8
         Next lValue02
         Get #iValue03, 337, lValue8
         lValue06 = 209 + lValue03
         Put #iValue01, lValue06, lValue8
         lValue06 = 213 + lValue03
         sText03$ = String$(44, 0)
         Put #iValue01, lValue06, sText03$
      Close #iValue03
   Close #iValue01
   iValue01 = FreeFile
   Open mVarS000176 + "TEMPLOCK.DAT" For Binary As #iValue01
      lValue06 = gi10EA * 4 - 3
      Put #iValue01, lValue06, lValue01
   Close #iValue01
End Sub

' Sub SumTurnC - Sum Turn C
Sub SumTurnC (pArgS001 As String, pArgI005 As Integer)






















    For iValue01 = 1 To Len(pArgS001$)
       iValue02 = Asc(Mid$(pArgS001$, iValue01, 1)) - 13
       If iValue02 < 0 Then iValue02 = 0
       Mid$(pArgS001$, iValue01, 1) = Chr$(iValue02)
    Next iValue01
    Dim lValue01 As Long
    Dim lValue02 As Long
    lValue01 = Len(pArgS001$)
    lValue02 = 1
    iValue03 = 1
    sText02$ = ""
    pArgS001$ = LTrim(pArgS001$)
    lValue02 = 1
    For iValue04 = 1 To lValue01
       sText03$ = Mid$(pArgS001$, iValue04, 1)
       If sText03$ <> Chr$(13) And sText03$ <> Chr$(10) Then sText04$ = sText04$ + sText03$
       lValue02 = lValue02 + 1
       If sText03$ = " " Or sText03$ = Chr$(13) Then
          If lValue02 >= pArgI005 Or sText03$ = Chr$(13) Then
             If sText03$ = Chr$(13) Then
                sText02$ = sText02$ + sText04$ + Chr$(13)
             Else
                sText02$ = sText02$ + Chr$(13) + sText04$
             End If
             lValue02 = 1
             sText04$ = ""
          Else
             sText02$ = sText02$ + sText04$
             sText04$ = ""
          End If
       Else
       End If
    Next iValue04
    pArgS001$ = sText02$ + sText04$
    pArgS001$ = Left$(pArgS001$ + String$(600, 32), 600)
    For iValue01 = 1 To Len(pArgS001$)
       iValue02 = Asc(Mid$(pArgS001$, iValue01, 1)) + 13
       If iValue02 > 255 Then iValue02 = 255
       Mid$(pArgS001$, iValue01, 1) = Chr$(iValue02)
    Next iValue01
End Sub

