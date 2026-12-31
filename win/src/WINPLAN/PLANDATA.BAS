' --------------------------------------------------------------------------
' PLANDATA.BAS - Planet and starbase record I/O, orbit lists, and display helpers
' --------------------------------------------------------------------------
DefInt A-Z
' Sub LoadPlanFrm - Load Plan Frm
Sub LoadPlanFrm ()







   If giGa111A = 0 Then giGa111A = giG1B08
   If giGa111A < 1 Or giGa111A > 500 Then giGa111A = 0
   If giGa111A > 0 Then
      If giGa1078(giGa111A) <> gi10EA Then giGa111A = 0
   End If
   If giGa111A = 0 Then
      For iValue1 = 1 To 500
         If giGa1102(iValue1) > 0 And giGa1078(iValue1) = gi10EA Then giGa111A = iValue1
      Next iValue1
   End If
   If giGa111A = 0 Then
      ListErrM "ERROR LOADING PLANET DATA!"
      End
   End If
   ReadShipDt giGa1102(giGa111A)
   PrefDumpData giGa111A
   If giGa1146(giGa111A) > 0 Then
      PrepRace giGa1146(giGa111A)
   End If
   giG1B08 = giGa111A
    Dim lValue1 As Long
   lValue1 = Plan1.Clan
   If lValue1 <= 200 Then
      iValue2 = lValue1
   Else
      iValue2 = 200 + Sqr(lValue1 - 200)
   End If
   iValue3 = iValue2
   If lValue1 <= 100 Then
      iValue2 = lValue1
   Else
      iValue2 = 100 + Sqr(lValue1 - 100)
   End If
   iValue4 = iValue2
   If lValue1 <= 50 Then
      iValue2 = lValue1
   Else
      iValue2 = 50 + Sqr(lValue1 - 50)
   End If
   iValue5 = iValue2
   frmPlanet.lblName.Caption = SClip(giGa111A)
   frmPlanet.lblName.Refresh
   frmPlanet.Gauge1.Value = 100 - Plan1.Climate
   frmPlanet.lblTemp.Caption = 100 - Plan1.Climate
   frmPlanet.lblID.Caption = "# " + Str(giGa111A)
   If Plan1.Mines < iValue3 Then
      frmPlanet.lblMines.ForeColor = QBColor(14)
   Else
      frmPlanet.lblMines.ForeColor = QBColor(10)
   End If
   frmPlanet.lblMines.Caption = Str(Plan1.Mines)
   If Plan1.Factories < iValue4 Then
      frmPlanet.lblFactories.ForeColor = QBColor(14)
   Else
      frmPlanet.lblFactories.ForeColor = QBColor(10)
   End If
   frmPlanet.lblFactories.Caption = Str(Plan1.Factories)
   If Plan1.Def < iValue5 Then
      frmPlanet.lblDefense.ForeColor = QBColor(14)
   Else
      frmPlanet.lblDefense.ForeColor = QBColor(10)
   End If
   frmPlanet.lblDefense.Caption = Str(Plan1.Def)
   frmPlanet.lblEleN.Caption = ZFmt(Str(Plan1.Neut))
   frmPlanet.lblEleT.Caption = ZFmt(Str(Plan1.Trit))
   frmPlanet.lblEleM.Caption = ZFmt(Str(Plan1.Moly))
   frmPlanet.lblEleD.Caption = ZFmt(Str(Plan1.Dura))
   frmPlanet.lblEleS.Caption = ZFmt(Str(Plan1.Supp))
   If Plan1.Native > 0 Then
      frmPlanet.lblNRace.Caption = NativeRace(Plan1.NatRace)
      frmPlanet.lblNGov.Caption = NtvGov(Plan1.Gov)
      frmPlanet.lblNPop.Caption = ZFmt(Str(Plan1.Native) + "00")
      frmPlanet.lblNTaxRate.Caption = Str(Plan1.NTax) + " %"
      If giG1D7A = 0 Then
         frmPlanet.lblNHappy.Caption = PaySt(Plan1.HappinessN)
      Else
         frmPlanet.lblNHappy.Caption = Str$(Plan1.HappinessN) + " Points"
      End If
      frmPlanet.lblNHappy.ForeColor = QBColor(PayTintIdx(Plan1.HappinessN))
   Else
      frmPlanet.lblNRace.Caption = ""
      frmPlanet.lblNGov.Caption = ""
      frmPlanet.lblNPop.Caption = ""
      frmPlanet.lblNTaxRate.Caption = ""
      frmPlanet.lblNHappy.Caption = ""
   End If
   frmPlanet.lblPop.Caption = ZFmt(Str(Plan1.Clan) + "00")
   frmPlanet.lblTaxRate = Str(Plan1.CTax) + " %"
   If giG1D7A = 0 Then
      frmPlanet.lblHappy.Caption = PaySt(Plan1.HappinessC)
   Else
      frmPlanet.lblHappy.Caption = Str$(Plan1.HappinessC) + " Points"
   End If
   frmPlanet.lblHappy.ForeColor = QBColor(PayTintIdx(Plan1.HappinessC))
   frmPlanet.lblFcode.Caption = " " + Plan1.FCode
   frmPlanet.lblMoney.Caption = ZFmt(Str(Plan1.Money)) + " MC"
   If giGa1146(giGa111A) > 0 Then
      frmPlanet.cmdBase.Enabled = True
      frmPlanet.cmdBase.Visible = True
      frmPlanet.cmdSBase.Visible = False
   Else
      frmPlanet.cmdBase.Enabled = False
      frmPlanet.cmdBase.Visible = False
      frmPlanet.cmdSBase.Visible = True
   End If
   If glG1D7C(giGa111A) > 0 Then
      frmPlanet.cmdUNDOSELL.Visible = True
   Else
      frmPlanet.cmdUNDOSELL.Visible = False
   End If
   sText1$ = gsGa11F2 + "bmp\vpl" + LTrim$(Str(WrapCoordVal(giGa111A))) + ".BMP"
   RefreshPlanFm sText1$, 1
   If Plan1.Native = 0 Then
      frmPlanet.spnNTR.Enabled = False
   Else
      frmPlanet.spnNTR.Enabled = True
   End If
   TaxMoodP
   If Stat(3) = 1 Then
      frmNote.cmdSave = True
      frmNote.cmdLoadP = True
   End If
   If Stat(9) = 1 Then frmSurvey.cmdRefresh = True
   iValue6 = 0
   For iValue1 = 1 To giG1D70
      If giGa1092(iValue1) = giGa104C(giGa111A) Then
         If giGa10A8(iValue1) = giGa1062(giGa111A) Then
            If giGa10BE(iValue1) = gi10EA Then
               iValue6 = 1
            End If
         End If
      End If
      If iValue6 = 1 Then Exit For
   Next iValue1
   If iValue6 = 1 Then
      frmPlanet.cmdT.Enabled = True
      frmPlanet.cmdS.Visible = True
   Else
      frmPlanet.cmdT.Enabled = False
      frmPlanet.cmdS.Visible = False
   End If
   If Plan1.BuildBase = 1 Then
      frmPlanet.cmdSBase.Enabled = False
      frmPlanet.cmdSBase.Caption = "Building Starbase"
   Else
      If giGa1146(giGa111A) > 0 Then
         frmPlanet.cmdSBase.Visible = False
      Else
         frmPlanet.cmdSBase.Visible = True
         frmPlanet.cmdSBase.Enabled = True
         frmPlanet.cmdSBase.Caption = "B&uild Starbase"
      End If
   End If
   SubMiniMp 100, 100, 0, 0, 1
   lValue2& = giGa111A
   TraceObj 1, lValue2&, iValue6
   If iValue6 = 1 Then
      frmPlanet.ledNOTE.Visible = True
   Else
      frmPlanet.ledNOTE.Visible = False
   End If
End Sub

' Function SClip - SClip
Function SClip$ (pArgI01 As Integer)
    Dim qBuf01 As String * 20
   iValue2 = (pArgI01 - 1) * 20 + 1
   Get giG128A(8), iValue2, qBuf01
   sText1$ = RTrim$(qBuf01)
   SClip = sText1$
End Function

' Sub TestScr - Test Scr
Sub TestScr ()
    Dim lValue1 As Long
    Dim lValue2 As Long
    Dim iValu10 As Integer
    Dim qBuf01 As String * 1
    Dim qBuf02 As String * 1
    Dim lValue3 As Long
    Dim lValue4 As Long





   giG1578 = 0
   For iValue1 = 1 To 11
      sText1$ = gs11F6 + "GEN" + LTrim$(Str$(iValue1)) + ".DAT"
      If Len(Dir$(sText1$)) > 0 Then
         iValue2 = FreeFile
         Open sText1$ For Binary As #iValue2
            Get #iValue2, 154, iValue3
            If iValue3 > giG1578 Then giG1578 = iValue3
         Close #iValue2
      End If
   Next iValue1
   iValue3 = giG1578
   While iValue3 > 311
      iValue3 = iValue3 - 311
   Wend
   iValue4 = 179
   iValue5 = 3711
   iValue2 = FreeFile
   Open gsGa11F2 + "SCRAM21.OLE" For Binary As #iValue2
      iValue6 = (iValue3 - 1) * 4 + iValue4
      iValue7 = (iValue3 - 1) * 4 + iValue5
      Get #iValue2, iValue6, lValue1
      Get #iValue2, iValue7, lValue2
      Get #iValue2, 4033, gqG1584
      Get #iValue2, 4017, gqG15BC
      Get #iValue2, 2138, gqG15A0
      Get #iValue2, 2163, gqG15D8
   Close #iValue2
   glG157A = lValue1 And &H7FFFFFFF&
   glG157E = lValue2 And &H7FFFFFFF&
   Randomize Timer
   iValue8 = 0
   iValue2 = FreeFile
   Open gsGa11F2 + "SCRAM21.OLE" For Binary As #iValue2
      For iValue1 = 1 To 20
         iValu9 = 310 * Rnd + 1
         iValue6 = (iValu9 - 1) * 3 + 2379
         Get #iValue2, iValue6, iValu10
         Get #iValue2, iValue6 + 2, qBuf01
         Get #iValue2, iValu10, qBuf02
         If qBuf01 <> qBuf02 Then iValue8 = 1
      Next iValue1
   Close #iValue2
   If iValue8 = 1 Then
      ListErrM "Fatal Program Error: Reg.Key Failed!"
   End If
   iValue2 = FreeFile
   Open gsGa11F2 + "REG.KEY" For Binary As #iValue2
      iValue4 = 505
      iValue5 = 451
      iValu11 = 657
      For iValue1 = 1 To 25
         Get #iValue2, iValue4 + iValue1, qBuf01
         iValu12 = Asc(qBuf01)
         Get #iValue2, iValu11 + iValue1, qBuf01
         iValu13 = Asc(qBuf01)
         qBuf01 = Chr$((iValu12 Xor iValu13) And &HFF)
         Mid$(gqG1610, iValue1, 1) = qBuf01
      Next iValue1
      For iValue1 = 1 To 25
         Get #iValue2, iValue5 + iValue1, qBuf01
         iValu12 = Asc(qBuf01)
         Get #iValue2, iValu11 + iValue1 + 25, qBuf01
         iValu13 = Asc(qBuf01)
         qBuf01 = Chr$((iValu12 Xor iValu13) And &HFF)
         Mid$(gqG15F4, iValue1, 1) = qBuf01
      Next iValue1
      lValue3 = 0
      For iValue1 = 213 To 1150
         Get #iValue2, iValue1, qBuf01
         lValue3 = lValue3 + Asc(qBuf01)
      Next iValue1
      Get #iValue2, 205, lValue4
      If lValue4 <> lValue3 Then
         ListErrM "Fatal Error: Mem Malloc:x Error"
      End If
      Get #iValue2, 151, lValue3
      If lValue3 <> 13 Then
         ListErrM "Illegal Reg.Key Error"
      End If
      sText2$ = String(50, 32)
      sText3$ = String(50, 32)
      Get #iValue2, 1, sText2$
      Get #iValue2, 51, sText3$
      Get #iValue2, 173, lValue4
      lValue3 = 6667
      For iValue1 = 1 To 50
         iValu14 = Asc(Mid$(sText2$, iValue1, 1))
         lValue3 = lValue3 + iValu14
         iValu14 = iValu14 - 13
         If iValu14 < 0 Then iValu14 = iValu14 + 256
         Mid$(sText2$, iValue1, 1) = Chr$(iValu14)
      Next iValue1
      For iValue1 = 1 To 50
         iValu14 = Asc(Mid$(sText3$, iValue1, 1))
         lValue3 = lValue3 + iValu14
         iValu14 = iValu14 - 13
         If iValu14 < 0 Then iValu14 = iValu14 + 256
         Mid$(sText3$, iValue1, 1) = Chr$(iValu14)
      Next iValue1
      If lValue3 <> lValue4 Then
         ListErrM "Game Start Data Corrupt!"
      End If
      gqG162C = sText2$
      gqG1660 = sText3$
   Close #iValue2
End Sub

' Function Tribe - Tribe
Function Tribe$ (pArgI05 As Integer, pArgI01 As Integer)
   If pArgI01 = 0 Then
      If Len(Dir$(gs11F6 + "race.nm")) > 0 Then
    Static mVarQ01BC(11) As String * 30
    Static mVarQ01D4(11) As String * 20
    Static mVarQ01EC(11) As String * 12
         iValue2 = FreeFile
         Open gs11F6 + "RACE.NM" For Binary As #iValue2
            For iValue3 = 1 To 11
               iValue4 = (iValue3 - 1) * 30 + 1
               Get #iValue2, iValue4, mVarQ01BC(iValue3)
               iValue4 = (iValue3 - 1) * 20 + 331
               Get #iValue2, iValue4, mVarQ01D4(iValue3)
               iValue4 = (iValue3 - 1) * 12 + 551
               Get #iValue2, iValue4, mVarQ01EC(iValue3)
            Next iValue3
         Close #iValue2
      Else
         iValue2 = FreeFile
         Open gsGa11F2 + "RACE.NM" For Binary As #iValue2
            For iValue3 = 1 To 11
               iValue4 = (iValue3 - 1) * 30 + 1
               Get #iValue2, iValue4, mVarQ01BC(iValue3)
               iValue4 = (iValue3 - 1) * 20 + 331
               Get #iValue2, iValue4, mVarQ01D4(iValue3)
               iValue4 = (iValue3 - 1) * 12 + 551
               Get #iValue2, iValue4, mVarQ01EC(iValue3)
            Next iValue3
         Close #iValue2
      End If
   Else
      If pArgI05 < 1 Or pArgI05 > 11 Then
         Tribe$ = "Unknown"
         Exit Function
      End If
      Select Case pArgI01
         Case 1
            Tribe = Trim(mVarQ01BC(pArgI05))
         Case 2
            Tribe = Trim(mVarQ01D4(pArgI05))
         Case 3
            Tribe = Trim(mVarQ01EC(pArgI05))
      End Select
   End If
End Function

' Sub DrawPlanM - Draw Plan M
Sub DrawPlanM ()
    Dim lValue3 As Long
    Dim lValue4 As Long
    Dim lValue6 As Long
    Dim lValue5 As Long
    Dim lValu7 As Long
    Dim lValu8 As Long
    Dim lValue1 As Long
    Dim lValue2 As Long























   iValue1 = frmPlanet.PicMap.ScaleWidth / 2
   iValue2 = frmPlanet.PicMap.ScaleHeight / 2
   If giGa11E0 = 1 Then
      giGa11E0 = 0
      lValue1 = giGa104C(giGa111A)
      lValue1 = lValue1 + glGa1128
      lValue2 = giGa1062(giGa111A)
      lValue2 = lValue2 + glGa112C
      iValue3 = 1000
      iValue4 = 0
      For iValue5 = 1 To 500
         lValue3 = giGa104C(iValue5) - lValue1
         lValue4 = giGa1062(iValue5) - lValue2
         lValue5 = giGa104C(iValue5)
         lValue5 = lValue5 - giGa104C(giGa111A)
         lValue6 = giGa1062(iValue5)
         lValue6 = lValue6 - giGa1062(giGa111A)
         If Abs(lValue5) < iValue1 And Abs(lValue6) < iValue2 Then
            iValue6 = Sqr(lValue3 ^ 2 + lValue4 ^ 2)
            If iValue6 < iValue3 Then
               iValue3 = iValue6
               iValue4 = iValue5
            End If
         End If
      Next iValue5
      If iValue4 > 0 Then
         glGa1128 = giGa104C(iValue4) - giGa104C(giGa111A)
         glGa112C = giGa1062(iValue4) - giGa1062(giGa111A)
      End If
   End If
   If giGa11E0 = 2 Then
      giGa11E0 = 0
      lValue1 = giGa104C(giGa111A) + glGa1128
      lValue2 = giGa1062(giGa111A) + glGa112C
      iValue3 = 1000
      iValue4 = 0
      For iValue5 = 1 To giG1D70
         lValue3 = giGa1092(iValue5) - lValue1
         lValue4 = giGa10A8(iValue5) - lValue2
         lValue5 = giGa104C(giGa111A)
         lValue5 = lValue5 - giGa1092(iValue5)
         lValue6 = giGa1062(giGa111A)
         lValue6 = lValue6 - giGa10A8(iValue5)
         If Abs(lValue5) < iValue1 And Abs(lValue6) < iValue2 Then
            iValue7 = 0
            For iValue8 = 1 To 500
               If giGa1092(iValue5) = giGa104C(iValue8) Then
                  If giGa10A8(iValue5) = giGa1062(iValue8) Then iValue7 = 1
               End If
            Next iValue8
            If giGa10BE(iValue5) = gi10EA Or iValue7 = 0 Then
               iValue6 = Sqr(lValue3 ^ 2 + lValue4 ^ 2)
               If iValue6 < iValue3 Then
                  iValue3 = iValue6
                  iValue4 = iValue5
               End If
            End If
         End If
      Next iValue5
      If iValue4 > 0 Then
         glGa1128 = giGa1092(iValue4) - giGa104C(giGa111A)
         glGa112C = giGa10A8(iValue4) - giGa1062(giGa111A)
      End If
   End If
   lValue1 = iValue1 * 2
   lValue2 = iValue2 * 2
   frmPlanet.PicMap.Line (0, 0)-(lValue1, lValue2), 0, BF
   frmPlanet.PicMap.Line (iValue1, iValue2)-(iValue1 + glGa1128, iValue2 - glGa112C), QBColor(10)
   frmPlanet.PicMap.Circle (iValue1 + glGa1128, iValue2 - glGa112C), 4, QBColor(10)
   frmPlanet.PicMap.Circle (iValue1, iValue2), 4, QBColor(9)
   iValue4 = 0
   For iValue5 = 1 To 500
      lValu7 = giGa104C(iValue5)
      lValu7 = lValu7 - giGa104C(giGa111A)
      lValu8 = giGa1062(iValue5)
      lValu8 = lValu8 - giGa1062(giGa111A)
      If Abs(lValu7) < iValue1 And Abs(lValu8) < iValue2 Then
         If giG1B42(iValue5) > 0 Then
            frmPlanet.PicMap.FillStyle = 0
            frmPlanet.PicMap.FillColor = QBColor(giG1B42(iValue5))
            frmPlanet.PicMap.Circle (iValue1 + lValu7, iValue2 - lValu8), 4, QBColor(giG1B42(iValue5))
            frmPlanet.PicMap.FillStyle = 1
         End If
         frmPlanet.PicMap.PSet (iValue1 - 1 + lValu7, iValue2 - lValu8), QBColor(15)
         frmPlanet.PicMap.PSet (iValue1 + lValu7, iValue2 - lValu8), QBColor(15)
         If giGa1078(iValue5) = gi10EA Then frmPlanet.PicMap.Circle (iValue1 + lValu7, iValue2 - lValu8), 4, QBColor(9)
         If giGa1146(iValue5) > 0 Then frmPlanet.PicMap.Circle (iValue1 + lValu7, iValue2 - lValu8), 6, QBColor(11)
         If glGa1128 = lValu7 And glGa112C = lValu8 And iValue4 = 0 Then
            FindOrbitP
            iValue4 = -1
            frmPlanet.PicMap.Circle (iValue1 + glGa1128, iValue2 - glGa112C), 4, QBColor(14)
            If giGa1078(iValue5) = gi10EA And iValue5 <> giGa111A Then
               giGa11EE = iValue5
               frmPlanet.cmdX.Enabled = True
            Else
               giGa11EE = 0
               frmPlanet.cmdX.Enabled = False
            End If
         End If
      End If
   Next iValue5
   For iValue5 = 1 To giG1D70
      lValu7 = giGa1092(iValue5)
      lValu7 = lValu7 - giGa104C(giGa111A)
      lValu8 = giGa10A8(iValue5)
      lValu8 = lValu8 - giGa1062(giGa111A)
      If Abs(lValu7) < iValue1 And Abs(lValu8) < iValue2 Then
         If giGa10BE(iValue5) < 12 Then
             iValu9 = giG1B14(giGa10BE(iValue5))
         Else
             iValu9 = 12
         End If
         If giGa1130(iValue5) <> 1 Then
            If giGa10BE(iValue5) = gi10EA Then
               If giGa1130(iValue5) = 2 Then
                  frmPlanet.PicMap.Circle (iValue1 + lValu7, iValue2 - lValu8), 5, QBColor(iValu9)
               Else
                  frmPlanet.PicMap.PSet (iValue1 + lValu7, iValue2 - lValu8), QBColor(iValu9)
                  frmPlanet.PicMap.PSet (iValue1 + lValu7, iValue2 - lValu8 + 1), QBColor(iValu9)
               End If
            Else
               frmPlanet.PicMap.PSet (iValue1 - 1 + lValu7, iValue2 - lValu8), QBColor(iValu9)
               frmPlanet.PicMap.PSet (iValue1 + lValu7, iValue2 - lValu8), QBColor(iValu9)
            End If
         Else
            If giGa1130(iValue5) = 1 Then
               frmPlanet.PicMap.Circle (iValue1 + lValu7, iValue2 - lValu8), 7, QBColor(iValu9)
            End If
         End If
         If lValu7 = glGa1128 And lValu8 = glGa112C And iValue4 = 0 Then
            FindOrbitP
            iValue4 = -1
            frmPlanet.PicMap.Circle (iValue1 + glGa1128, iValue2 - glGa112C), 4, QBColor(14)
         End If
      End If
   Next iValue5
   For iValue5 = 1 To ObjN
      If Objs(iValue5).ObjTyp > 0 Then
         lValu7 = Objs(iValue5).X - giGa104C(giGa111A)
         lValu8 = Objs(iValue5).Y - giGa1062(giGa111A)
         If Abs(lValu7) < iValue1 And Abs(lValu8) < iValue2 Then
            iValue8 = 7
            iValu9 = Objs(iValue5).ObjTyp
            If iValu9 > 15 Or iValu9 < 0 Then iValu9 = 15
            frmPlanet.PicMap.Line (iValue1 + lValu7 - iValue8, iValue2 - lValu8)-(iValue1 + lValu7 + iValue8, iValue2 - lValu8), QBColor(iValu9)
            frmPlanet.PicMap.Line (iValue1 + lValu7, iValue2 - lValu8 - iValue8)-(iValue1 + lValu7, iValue2 - lValu8 + iValue8), QBColor(iValu9)
            frmPlanet.PicMap.Line (iValue1 + lValu7 - iValue8, iValue2 - lValu8 + iValue8)-(iValue1 + lValu7 + iValue8, iValue2 - lValu8 - iValue8), QBColor(iValu9)
            frmPlanet.PicMap.Line (iValue1 + lValu7 + iValue8, iValue2 - lValu8 + iValue8)-(iValue1 + lValu7 - iValue8, iValue2 - lValu8 - iValue8), QBColor(iValu9)
            frmPlanet.PicMap.Line (iValue1 + lValu7 + iValue8, iValue2 - lValu8 + iValue8)-(iValue1 + lValu7 - iValue8, iValue2 - lValu8 - iValue8), QBColor(iValu9), B
         End If
      End If
   Next iValue5
End Sub

' Sub FindOrbitP - Find Orbit P
Sub FindOrbitP ()
    Dim lValue1 As Long
    Dim lValue2 As Long
    Dim lValue3 As Long

   sText1$ = "Deep Space"
   For iValue1 = 1 To 500
      lValue1 = giGa104C(iValue1)
      lValue1 = lValue1 - giGa104C(giGa111A)
      lValue2 = giGa1062(iValue1)
      lValue2 = lValue2 - giGa1062(giGa111A)
      If lValue1 = glGa1128 And lValue2 = glGa112C Then
         sText1$ = SClip(iValue1)
         iValue2 = -1
      End If
   Next iValue1
   If iValue2 = 0 Then
      For iValue1 = 1 To giGa11DE
         lValue1 = guGaF50(iValue1).XPosn - giGa104C(giGa111A)
         If lValue1 = glGa1128 Then
            lValue2 = guGaF50(iValue1).YPosn - giGa1062(giGa111A)
            If lValue2 = glGa112C Then
               sText1$ = guGaF50(iValue1).Nm
               iValue2 = -1
            End If
         End If
      Next iValue1
      If iValue2 = 0 Then
         For iValue1 = 1 To giG1D70
            lValue1 = giGa1092(iValue1)
            lValue1 = lValue1 - giGa104C(giGa111A)
            lValue2 = giGa10A8(iValue1)
            lValue2 = lValue2 - giGa1062(giGa111A)
            If lValue1 = glGa1128 And lValue2 = glGa112C And giGa10BE(iValue1) > 0 Then
               sText1$ = "A " + Tribe(giGa10BE(iValue1), 3) + " ship"
               iValue2 = -1
               If giGa10BE(iValue1) = gi10EA And giGa10EC(iValue1) > 0 Then
                  ReadUnitRec giGa10EC(iValue1)
                  sText1$ = LTrim$(RTrim$(guGaE12.Nm))
               End If
            End If
         Next iValue1
      End If
   End If
   sText1$ = LTrim$(RTrim$(sText1$))
   frmPlanet.lblScan = sText1$
   lValue1 = glGa1128
   lValue2 = glGa112C
   lValue3 = (Sqr((lValue1) ^ 2 + (lValue2) ^ 2)) * 100
   iValue3 = lValue3 \ 100
   sText2$ = LTrim$((Str(lValue3 \ 100)))
   sText3$ = "0" + LTrim$(Str(lValue3 - (lValue3 \ 100) * 100))
   sText4$ = Right$(sText3$, 2)
   sText1$ = sText2$ + "." + sText4$ + " Light Years"
   frmPlanet.lblDist = sText1$
End Sub

' Sub RefreshPlanFm - Refresh Plan Fm
Sub RefreshPlanFm (pArgS01 As String, pArgI01 As Integer)



If giG1B06 Then Exit Sub
    Static mVarS0F4 As String
    Static mVarS0F8 As String
    Static mVarI0FC As Integer
   If pArgI01 = 2 And mVarI0FC = 0 Then Exit Sub
   If pArgI01 = 3 Then
      mVarS0F4 = ""
      mVarI0FC = 0
      Exit Sub
   End If
   If mVarS0F4 = pArgS01$ And pArgI01 = 1 Then
      frmPlanet.imgPlanet.Visible = True
      frmPlanet.imgPlanet.Refresh
      Exit Sub
   End If
   If pArgI01 = 1 Then
      mVarI0FC = 1
      If mVarS0F4 <> pArgS01$ Then frmPlanet.imgPlanet.Visible = False
      mVarS0F8 = pArgS01$
   Else
      mVarI0FC = mVarI0FC + 1
      If mVarI0FC > 3 Then
         mVarI0FC = 0
         If mVarS0F8 <> mVarS0F4 Then
            frmPlanet.imgPlanet.Width = frmPlanet.panPlanet.Width
            frmPlanet.imgPlanet.Height = frmPlanet.panPlanet.Height
            frmPlanet.imgPlanet = LoadPicture(mVarS0F8)
            mVarS0F4 = mVarS0F8
         End If
         frmPlanet.imgPlanet.Visible = True
         If Stat(9) = 1 Then
            frmSurvey.imgPlanet = frmPlanet.imgPlanet
            frmSurvey.imgPlanet.Visible = True
         End If
      End If
   End If
End Sub

' Sub SetPlanDat - Set Plan Dat
Sub SetPlanDat (pArgI01 As Integer)

   Select Case pArgI01%
      Case 1
    Dim lValue1 As Long
    Dim lValue3 As Long
    Dim lValue5 As Long
    Dim lValue2 As Long
    Dim lValue4 As Long
         lValue1 = 107
      Case 2
         lValue1 = 85
      Case 3
         lValue1 = 156
   End Select
   Select Case pArgI01%
      Case 1
         Put giG128A(6), 1, guDA4
      Case 2
         Put giG128A(6), 1, Plan1
      Case 3
         Put giG128A(6), 1, Base1
   End Select
   sText1$ = String$(lValue1, 32)
   Get giG128A(6), 1, sText1$
   lValue2 = 0
   For iValue2 = 1 To lValue1
      lValue3 = Asc(Mid$(sText1$, iValue2, 1))
      lValue2 = lValue2 + lValue3
   Next iValue2
   Select Case pArgI01%
      Case 1
         lValue4 = guDA4.ID
         lValue5 = lValue4 * 4 - 3
      Case 2
         lValue4 = Plan1.ID
         lValue5 = lValue4 * 4 + 1997
      Case 3
         lValue4 = Base1.ID
         lValue5 = lValue4 * 4 + 3997
   End Select
   Put giG128A(7), lValue5, lValue2
End Sub

' Sub StoreInitTmp - Store Init Tmp
Sub StoreInitTmp ()
    Dim qBuf01 As String * 1
    Static mVarI012C(11) As Integer
    Dim sText3 As String
    Dim lValue2 As Long
    Dim lValue1 As Long
    Dim lValue3 As Long







   iValue1 = FreeFile
   Open gs11F6 + "INIT.TMP" For Binary As #iValue1
      For lValue1 = 1 To 11
         DoEvents
         lValue2 = lValue1 * 2 - 1
         Get #iValue1, lValue2, mVarI012C(lValue1)
      Next lValue1
   Close #iValue1
   For iValue2 = 1 To 11
      If mVarI012C(iValue2) = 1 Then
         DoEvents
         sText1$ = "SHIP" + LTrim$(Str(iValue2))
         GoSub L_2590
         sText1$ = "GEN" + LTrim$(Str(iValue2)) + ".DAT"
         iValue3 = FreeFile
         Open gs11F6 + sText1$ For Binary As #iValue3
            Put #iValue3, 130, glGa11D4
         Close #iValue3
         sText1$ = "PDATA" + LTrim$(Str(iValue2))
         GoSub L_2590
         sText1$ = "GEN" + LTrim$(Str(iValue2)) + ".DAT"
         Open gs11F6 + sText1$ For Binary As #iValue3
            Put #iValue3, 134, glGa11D4
         Close #iValue3
         sText1$ = "BDATA" + LTrim$(Str(iValue2))
         GoSub L_2590
         sText1$ = "GEN" + LTrim$(Str(iValue2)) + ".DAT"
         Open gs11F6 + sText1$ For Binary As #iValue3
            Put #iValue3, 138, glGa11D4
         Close #iValue3
      End If
   Next iValue2
Exit Sub

L_2590:
   glGa11D4 = 0
   sText2$ = sText1$ + ".DIS"
   iValue3 = FreeFile
   Open gs11F6 + sText2$ For Binary As #iValue3
      lValue3 = LOF(iValue3)
      lValue1 = 1
      While lValue1 < lValue3
         DoEvents
         If lValue1 + 1000 <= lValue3 Then
            sText3 = String$(1000, 0)
            Get #iValue3, lValue1, sText3
            For iValue4 = 1 To 1000
               glGa11D4 = glGa11D4 + Asc(Mid$(sText3, iValue4, 1))
            Next iValue4
            lValue1 = lValue1 + 1000
         Else
            iValue4 = lValue3 - lValue1
            sText3 = String$(iValue4, 0)
            Get #iValue3, lValue1, sText3
            For iValue5 = 1 To iValue4
               glGa11D4 = glGa11D4 + Asc(Mid$(sText3, iValue5, 1))
            Next iValue5
            lValue1 = lValue1 + iValue4
         End If
      Wend
      Get #iValue3, lValue1, qBuf01
      glGa11D4 = glGa11D4 + Asc(qBuf01)
   Close #iValue3
   sText2$ = sText1$ + ".DAT"
   Open gs11F6 + sText2$ For Binary As #iValue3
      lValue3 = LOF(iValue3)
      lValue1 = 1
      While lValue1 < lValue3
         DoEvents
         If lValue1 + 1000 <= lValue3 Then
            sText3 = String$(1000, 0)
            Get #iValue3, lValue1, sText3
            For iValue4 = 1 To 1000
               glGa11D4 = glGa11D4 + Asc(Mid$(sText3, iValue4, 1))
            Next iValue4
            lValue1 = lValue1 + 1000
         Else
            iValue4 = lValue3 - lValue1
            Get #iValue3, lValue1, sText3
            For iValue5 = 1 To iValue4
               glGa11D4 = glGa11D4 + Asc(Mid$(sText3, iValue5, 1))
            Next iValue5
            lValue1 = lValue1 + iValue4
         End If
      Wend
      Get #iValue3, lValue1, qBuf01
      glGa11D4 = glGa11D4 + Asc(qBuf01)
   Close #iValue3
Return
End Sub

' Sub UpdPlanData2 - Upd Plan Data2
Sub UpdPlanData2 (pArgI01 As Integer)
    Dim lValue1 As Long
    Dim lValue3 As Long
   lValue1 = 8
   lValue2& = pArgI01%
   lValue3 = (lValue2& - 1) * lValue1 + 3
   Put giG128A(2), lValue3, guGaF68
End Sub

' Sub UpdSbaseDat2 - Upd Sbase Dat2
Sub UpdSbaseDat2 (pArgI01 As Integer)
    Dim lValue1 As Long
    Dim lValue3 As Long


   lValue1 = 48
   lValue2& = pArgI01%
   lValue3 = (lValue2& - 1) * lValue1 + 3 + 4010
   Put giG128A(2), lValue3, guF72
End Sub

' Sub WarnBase - Warn Base
Sub WarnBase (pArgI01 As Integer)
   If Base1.ID <> giGa111A Then
    Dim lValue1 As Long
    Dim lValue3 As Long
      MsgTxt = "PROGRAM ERROR: Starbase ghosting." + Str(Base1.ID) + " : " + Str(giGa111A) + gsG1B02
      frmWarning.Show
      Exit Sub
   End If
   lValue1 = 156
   lValue2& = pArgI01%
   lValue3 = (lValue2& - 1) * lValue1 + 3
   Put giG128A(5), lValue3, Base1
   If Base1.ID > 0 Then SetPlanDat 3
End Sub

' Sub XLoadBaseD - XLoad Base D
Sub XLoadBaseD (pArgI01 As Integer)
    Dim lValue1 As Long
    Dim lValue3 As Long


   If giGa11D8 > 2 * 5 Then
      ListErrM "Out of far heap space at A441:CEFF"
      End
   End If
   If Plan1.ID <> giGa111A Then
      ListErrM "PROGRAM ERROR: Planet ghosting."
   End If
   lValue1 = 85
   lValue2& = pArgI01
   lValue3 = (lValue2& - 1) * lValue1 + 3
   Put giG128A(4), lValue3, Plan1
   If Plan1.ID > 0 Then SetPlanDat 2
End Sub

