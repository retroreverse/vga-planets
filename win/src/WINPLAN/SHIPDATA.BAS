' --------------------------------------------------------------------------
' SHIPDATA.BAS - Starship record I/O, fuel calculation, waypoints, and display helpers
' --------------------------------------------------------------------------
DefInt A-Z
' Sub XKeepTsk - XKeep Tsk
Sub XKeepTsk (pArgI001 As Integer)
    Dim lValue1 As Long
    Dim lValue3 As Long


   lValue1 = 46
   lValue2& = pArgI001%
   lValue3 = (lValue2& - 1) * lValue1 + 3
   sText01$ = "TASK" + LTrim$(Str(gi10EA)) + ".DAT"
   iValue2 = FreeFile
   Open gs11F6 + sText01$ For Binary As #iValue2
      Put #iValue2, lValue3, guFDA
   Close #iValue2
End Sub

' Sub XShowBas - XShow Bas
Sub XShowBas ()
    Dim lValue3 As Long
    Dim lValue4 As Long
    Dim lValue6 As Long
    Dim lValue5 As Long
    Dim lValue7 As Long
    Dim lValue8 As Long
    Dim lValue1 As Long
    Dim lValue2 As Long

















   iValue1 = frmSbase.picmap.ScaleWidth / 2
   iValue2 = frmSbase.picmap.ScaleHeight / 2
   If giGa11E0 = 1 Then
      giGa11E0 = 0
      lValue1 = giGa104C(giGa111A)
      lValue1 = lValue1 + glGa1128
      lValue2 = giGa1062(giGa111A)
      lValue2 = lValue2 + glGa112C
      iValue3 = 1000
      iValue4 = 0
      For iValue5 = 1 To 500
         lValue3 = giGa104C(iValue5)
         lValue3 = lValue3 - lValue1
         lValue4 = giGa1062(iValue5)
         lValue4 = lValue4 - lValue2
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
   frmSbase.picmap.Cls
   frmSbase.picmap.Line (iValue1, iValue2)-(iValue1 + glGa1128, iValue2 - glGa112C), QBColor(10)
   frmSbase.picmap.Circle (iValue1 + glGa1128, iValue2 - glGa112C), 4, QBColor(10)
   frmSbase.picmap.Circle (iValue1, iValue2), 4, QBColor(9)
   iValue4 = 0
   For iValue5 = 1 To 500
      lValue7 = giGa104C(iValue5)
      lValue7 = lValue7 - giGa104C(giGa111A)
      lValue8 = giGa1062(iValue5)
      lValue8 = lValue8 - giGa1062(giGa111A)
      If Abs(lValue7) < iValue1 And Abs(lValue8) < iValue2 Then
         If giG1B42(iValue5) > 0 Then
            frmSbase.picmap.FillStyle = 0
            frmSbase.picmap.FillColor = QBColor(giG1B42(iValue5))
            frmSbase.picmap.Circle (iValue1 + lValue7, iValue2 - lValue8), 4, QBColor(giG1B42(iValue5))
            frmSbase.picmap.FillStyle = 1
         End If
         frmSbase.picmap.PSet (iValue1 - 1 + lValue7, iValue2 - lValue8), QBColor(15)
         frmSbase.picmap.PSet (iValue1 + lValue7, iValue2 - lValue8), QBColor(15)
         If giGa1078(iValue5) = gi10EA Then frmSbase.picmap.Circle (iValue1 + lValue7, iValue2 - lValue8), 4, QBColor(9)
         If giGa1146(iValue5) > 0 Then frmSbase.picmap.Circle (iValue1 + lValue7, iValue2 - lValue8), 6, QBColor(11)
         If glGa1128 = lValue7 And glGa112C = lValue8 And iValue4 = 0 Then
            XStarOrbt
            iValue4 = -1
            frmSbase.picmap.Circle (iValue1 + glGa1128, iValue2 - glGa112C), 4, QBColor(14)
            If giGa1078(iValue5) = gi10EA And iValue5 <> giGa111A And giGa1146(iValue5) > 0 Then
               giGa11EE = iValue5
               frmSbase.cmdX.Enabled = True
            Else
               frmSbase.cmdX.Enabled = False
            End If
         End If
      End If
   Next iValue5
   For iValue5 = 1 To giG1D70
      lValue7 = giGa1092(iValue5)
      lValue7 = lValue7 - giGa104C(giGa111A)
      lValue8 = giGa10A8(iValue5)
      lValue8 = lValue8 - giGa1062(giGa111A)
      If Abs(lValue7) < iValue1 And Abs(lValue8) < iValue2 Then
         If giGa10BE(iValue5) < 12 Then
            iValue9 = giG1B14(giGa10BE(iValue5))
         Else
            iValue9 = 12
         End If
         If giGa1130(iValue5) <> 1 Then
            If giGa10BE(iValue5) = gi10EA Then
               If giGa1130(iValue5) = 2 Then
                  frmSbase.picmap.Circle (iValue1 + lValue7, iValue2 - lValue8), 5, QBColor(iValue9)
               Else
                  frmSbase.picmap.PSet (iValue1 + lValue7, iValue2 - lValue8), QBColor(iValue9)
                  frmSbase.picmap.PSet (iValue1 + lValue7, iValue2 - lValue8), QBColor(iValue9)
               End If
            Else
               frmSbase.picmap.PSet (iValue1 - 1 + lValue7, iValue2 - lValue8), QBColor(iValue9)
               frmSbase.picmap.PSet (iValue1 + lValue7, iValue2 - lValue8), QBColor(iValue9)
            End If
         Else
            If giGa1130(iValue5) = 1 Then
               frmSbase.picmap.Circle (iValue1 + lValue7, iValue2 - lValue8), 7, QBColor(iValue9)
            End If
         End If
         If lValue7 = glGa1128 And lValue8 = glGa112C And iValue4 = 0 Then
            XStarOrbt
            iValue4 = -1
            frmSbase.picmap.Circle (iValue1 + glGa1128, iValue2 - glGa112C), 4, QBColor(14)
         End If
      End If
   Next iValue5
   For iValue5 = 1 To ObjN
      If Objs(iValue5).ObjTyp > 0 Then
         lValue7 = Objs(iValue5).X - giGa104C(giGa111A)
         lValue8 = Objs(iValue5).Y - giGa1062(giGa111A)
         If Abs(lValue7) < iValue1 And Abs(lValue8) < iValue2 Then
            iValue8 = 7
            iValue9 = Objs(iValue5).ObjTyp
            If iValue9 > 15 Or iValue9 < 0 Then iValue9 = 15
            frmSbase.picmap.Line (iValue1 + lValue7 - iValue8, iValue2 - lValue8)-(iValue1 + lValue7 + iValue8, iValue2 - lValue8), QBColor(iValue9)
            frmSbase.picmap.Line (iValue1 + lValue7, iValue2 - lValue8 - iValue8)-(iValue1 + lValue7, iValue2 - lValue8 + iValue8), QBColor(iValue9)
            frmSbase.picmap.Line (iValue1 + lValue7 - iValue8, iValue2 - lValue8 + iValue8)-(iValue1 + lValue7 + iValue8, iValue2 - lValue8 - iValue8), QBColor(iValue9)
            frmSbase.picmap.Line (iValue1 + lValue7 + iValue8, iValue2 - lValue8 + iValue8)-(iValue1 + lValue7 - iValue8, iValue2 - lValue8 - iValue8), QBColor(iValue9)
            frmSbase.picmap.Line (iValue1 + lValue7 + iValue8, iValue2 - lValue8 + iValue8)-(iValue1 + lValue7 - iValue8, iValue2 - lValue8 - iValue8), QBColor(iValue9), B
         End If
      End If
   Next iValue5
End Sub

' Sub XStarOrbt - XStar Orbt
Sub XStarOrbt ()
    Dim lValue1 As Long
    Dim lValue2 As Long
    Dim lValue3 As Long

   sText01$ = "Deep Space"
   For iValue1 = 1 To 500
      lValue1 = giGa104C(iValue1)
      lValue1 = lValue1 - giGa104C(giGa111A)
      lValue2 = giGa1062(iValue1)
      lValue2 = lValue2 - giGa1062(giGa111A)
      If lValue1 = glGa1128 And lValue2 = glGa112C Then
         sText01$ = SClip(iValue1)
         iValue2 = -1
      End If
   Next iValue1
   If iValue2 = 0 Then
      For iValue1 = 1 To giGa11DE
         lValue1 = guGaF50(iValue1).XPosn
         lValue1 = lValue1 - giGa104C(giGa111A)
         lValue2 = guGaF50(iValue1).YPosn
         lValue2 = lValue2 - giGa1062(giGa111A)
         If lValue1 = glGa1128 And lValue2 = glGa112C Then
            sText01$ = guGaF50(iValue1).Nm
            iValue2 = -1
         End If
      Next iValue1
      If iValue2 = 0 Then
         For iValue1 = 1 To giG1D70
            lValue1 = giGa1092(iValue1)
            lValue1 = lValue1 - giGa104C(giGa111A)
            lValue2 = giGa10A8(iValue1)
            lValue2 = lValue2 - giGa1062(giGa111A)
            If lValue1 = glGa1128 And lValue2 = glGa112C And giGa10BE(iValue1) > 0 Then
               sText01$ = "A " + Tribe(giGa10BE(iValue1), 3) + " ship"
               iValue2 = -1
               If giGa10BE(iValue1) = gi10EA And giGa10EC(iValue1) > 0 Then
                  ReadUnitRec giGa10EC(iValue1)
                  sText01$ = LTrim$(RTrim$(guGaE12.Nm))
               End If
            End If
         Next iValue1
      End If
   End If
   sText01$ = LTrim$(RTrim$(sText01$))
   frmSbase.lblScan = sText01$
   lValue1 = glGa1128
   lValue2 = glGa112C
   lValue3 = (Sqr((lValue1) ^ 2 + (lValue2) ^ 2)) * 100
   iValue3 = lValue3 \ 100
   sText02$ = LTrim$(Str(lValue3 \ 100))
   sText03$ = "0" + LTrim$(Str(lValue3 - (lValue3 \ 100) * 100))
   sText04$ = Right$(sText03$, 2)
   sText01$ = sText02$ + "." + sText04$ + " Light Years"
   frmSbase.lblDistance = sText01$
End Sub

' Sub XBaseShowF - XBase Show F
Sub XBaseShowF ()
    Dim lValue1 As Long













   lValue1 = 0
   iValue1 = giGa111A
   iValue2 = 0
   While lValue1 < 510 And iValue2 = 0
      If iValue1 > 500 Then iValue1 = 1
      lValue1 = lValue1 + 1
      If giGa1146(iValue1) > 0 And giGa1102(iValue1) > 0 And giGa1078(iValue1) = gi10EA Then iValue2 = iValue1
      iValue1 = iValue1 + 1
   Wend
   If giGa111A > 0 Then
      XLoadBaseD giGa1102(giGa111A)
      UpdPlanData2 giGa111A
   End If
   If giGa1146(giGa111A) > 0 Then
      gsG1B02 = " Blue 2"
      WarnBase giGa1146(giGa111A)
   End If
   If iValue2 = 0 Then
      Stat(6) = -1
      frmSbase.Hide
      If Stat(14) <> 0 Then
         Unload frmMakeShip
         Stat(14) = 0
      End If
   End If
   If iValue2 > 0 Then
      giGa111A = iValue2
      ReadShipDt giGa1102(giGa111A)
      PrefDumpData giGa111A
      PrepRace giGa1146(giGa111A)
      LoadPlanFrm
   End If
   If giGa111A = 0 Then
      ListErrM "ERROR LOADING PLANET DATA!"
      End
   End If
   frmSbase.lblPlanet.Caption = SClip(giGa111A)
   frmSbase.lblPlanet.Refresh
   frmSbase.lblID.Caption = "# " + Str(giGa111A)
   frmSbase.lblDefense.Caption = Str(Base1.Defense)
   frmSbase.lblDamage.Caption = Str(Base1.Damage)
   frmSbase.lblFighters.Caption = Str(Base1.Fightr)
   frmSbase.lblHtech.Caption = Str(Base1.HTech)
   frmSbase.lblEtech.Caption = Str(Base1.ETech)
   frmSbase.lblWtech.Caption = Str(Base1.BTech)
   frmSbase.lblTtech.Caption = Str(Base1.TTech)
   frmSbase.lblFcode.Caption = " " + Plan1.FCode
   sText01$ = ""
   If Base1.RecycleOperation = 1 Then sText01$ = "Fix/Crew"
   If Base1.RecycleOperation = 2 Then sText01$ = "Recycle"
   frmSbase.lblFixRecycle.Caption = sText01$
   sText01$ = ""
   If Base1.RecycleShpID > 0 Then
      If giGa10EC(Base1.RecycleShpID) > 0 Then
         ReadUnitRec giGa10EC(Base1.RecycleShpID)
         sText01$ = guGaE12.Nm
      End If
   End If
   frmSbase.lblShipname.Caption = sText01$
   frmSbase.lblSBmission = BaseMs(Base1.Mission)
   lValue1 = Plan1.Money
   If Base1.HTech >= giGa11D8 Or lValue1 < Base1.HTech * 100 Then
      frmSbase.cmdH.Enabled = False
   Else
      frmSbase.cmdH.Enabled = True
   End If
   If Base1.BTech >= giGa11D8 Or lValue1 < Base1.BTech * 100 Then
      frmSbase.cmdW.Enabled = False
   Else
      frmSbase.cmdW.Enabled = True
   End If
   If Base1.TTech >= giGa11D8 Or lValue1 < Base1.TTech * 100 Then
      frmSbase.cmdT.Enabled = False
   Else
      frmSbase.cmdT.Enabled = True
   End If
   If Base1.ETech >= giGa11D8 Or lValue1 < Base1.ETech * 100 Then
      frmSbase.cmdE.Enabled = False
   Else
      frmSbase.cmdE.Enabled = True
   End If
   XStarOrbt
   frmSbase.lblMoney.Caption = "MC: " + ZFmt(Str(Plan1.Money))
   frmSbase.lblEleS.Caption = "Sup: " + ZFmt(Str(Plan1.Supp))
   iValue2 = 0
   iValue3 = 0
   iValue4 = giGa104C(giGa111A)
   iValue5 = giGa1062(giGa111A)
   For iValue1 = 1 To giG1D70
      If giGa1092(iValue1) = iValue4 Then
         If giGa10A8(iValue1) = iValue5 Then
            If giGa10BE(iValue1) > 0 Then
               If giGa10BE(iValue1) = gi10EA Then
                  iValue2 = 1
                  If iValue3 = 0 Then
                     If giGa10EC(iValue1) > 0 Then
                        ReadUnitRec giGa10EC(iValue1)
                        If guGaE12.Bays > 0 Or guGaE12.TorpNo > 0 Then
                           iValue3 = 1
                        End If
                     End If
                  End If
               End If
            End If
         End If
      End If
   Next iValue1
   If iValue2 = 1 Then
      frmSbase.cmdShip.Visible = True
      frmSbase.cmdShip.Enabled = True
      frmSbase.cmdFix.Enabled = True
      frmSbase.cmdRecycle.Enabled = True
   Else
      frmSbase.cmdShip.Enabled = False
      frmSbase.cmdShip.Visible = False
      frmSbase.cmdFix.Enabled = False
      frmSbase.cmdRecycle.Enabled = False
   End If
   If iValue3 = 1 Then
      frmSbase.cmdLoadTorp.Enabled = True
   Else
      frmSbase.cmdLoadTorp.Enabled = False
   End If
   iValue2 = 0
   iValue3 = 0
   iValue4 = giGa104C(giGa111A) + glGa1128
   iValue5 = giGa1062(giGa111A) + glGa112C
   For iValue1 = 1 To giG1D70
      If iValue4 = giGa1092(iValue1) Then
         If iValue5 = giGa10A8(iValue1) Then
            If giGa10BE(iValue1) > 0 Then
               iValue2 = 1
            End If
         End If
      End If
   Next iValue1
   For iValue1 = 1 To 500
      If iValue4 = giGa104C(iValue1) Then
         If iValue5 = giGa1062(iValue1) Then
            If giGa1078(iValue1) = gi10EA And giGa1146(iValue1) > 0 Then
               iValue3 = 1
            End If
         End If
      End If
   Next iValue1
   If iValue2 = 1 Then
      frmSbase.cmdV.Enabled = True
   Else
      frmSbase.cmdV.Enabled = False
   End If
   If iValue3 = 1 Then
      frmSbase.cmdX.Enabled = True
   Else
      frmSbase.cmdX.Enabled = False
   End If
   If Base1.BuildHull > 0 Then
      iValue6 = giGa115C(Base1.BuildHull)
      iValue7 = gu11A6(iValue6).Pic
      GetBmpA iValue7
      frmSbase.imgBuild = LoadPicture(gsGa11F2 + "TEMP.BMP")
   Else
      frmSbase.imgBuild = LoadPicture("")
   End If
   lValue2& = giGa111A
   TraceObj 1, lValue2&, iValue2
   If iValue2 = 1 Then
      frmSbase.ledNOTE.Visible = True
   Else
      frmSbase.ledNOTE.Visible = False
   End If
   If Base1.Defense >= 200 Then
      frmSbase.cmdD10.Enabled = False
      frmSbase.cmdDefense.Enabled = False
   Else
      frmSbase.cmdD10.Enabled = True
      frmSbase.cmdDefense.Enabled = True
   End If
End Sub

' Sub FixWinCap - Fix Win Cap
Sub FixWinCap ()
   If giG16C2 = 0 Then
      frmbutbar.cmdShip.Move 0, 0
      frmbutbar.cmdPlanet.Move 510, 0
      frmbutbar.cmdSbase.Move 1035, 0
      frmbutbar.cmdChart.Move 1545, 0
      frmbutbar.cmdRMess.Move 2055, 0
      frmbutbar.cmdWmess.Move 2580, 0
      frmbutbar.cmdScore.Move 3090, 0
      frmbutbar.cmdVCR.Move 3600, 0
      frmbutbar.cmdFind.Move 4125, 0
      frmbutbar.cmdTac.Move 4635, 0
      frmbutbar.cmdAuto.Move 5145, 0
      frmbutbar.cmdHelp.Move 5670, 0
      frmbutbar.cmdOPT.Move 6200, 0
      frmbutbar.cmdFlip.Move 6720, 0
      frmbutbar.cmdExit.Move 7240, 0
      frmbutbar.cmdShip.Height = 495
      frmbutbar.cmdPlanet.Height = 495
      frmbutbar.cmdSbase.Height = 495
      frmbutbar.cmdChart.Height = 495
      frmbutbar.cmdRMess.Height = 495
      frmbutbar.cmdWmess.Height = 495
      frmbutbar.cmdScore.Height = 495
      frmbutbar.cmdVCR.Height = 495
      frmbutbar.cmdFind.Height = 495
      frmbutbar.cmdTac.Height = 495
      frmbutbar.cmdAuto.Height = 495
      frmbutbar.cmdHelp.Height = 495
      frmbutbar.cmdOPT.Height = 495
      frmbutbar.cmdFlip.Height = 495
      frmbutbar.cmdExit.Height = 495
      frmbutbar.cmdShip.Width = 525
      frmbutbar.cmdPlanet.Width = 525
      frmbutbar.cmdSbase.Width = 525
      frmbutbar.cmdChart.Width = 525
      frmbutbar.cmdRMess.Width = 525
      frmbutbar.cmdWmess.Width = 525
      frmbutbar.cmdScore.Width = 525
      frmbutbar.cmdVCR.Width = 525
      frmbutbar.cmdFind.Width = 525
      frmbutbar.cmdTac.Width = 525
      frmbutbar.cmdAuto.Width = 525
      frmbutbar.cmdHelp.Width = 525
      frmbutbar.cmdOPT.Width = 525
      frmbutbar.cmdFlip.Width = 525
      frmbutbar.cmdExit.Width = 525
      frmbutbar.Width = 7885
      frmbutbar.Height = 900
      frmbutbar.Caption = "Planets 3.5"
   Else
      frmbutbar.cmdShip.Move 0, 0
      frmbutbar.cmdPlanet.Move 0, 460
      frmbutbar.cmdSbase.Move 0, 950
      frmbutbar.cmdChart.Move 0, 1400
      frmbutbar.cmdRMess.Move 0, 1870
      frmbutbar.cmdWmess.Move 0, 2350
      frmbutbar.cmdScore.Move 0, 2800
      frmbutbar.cmdVCR.Move 0, 3280
      frmbutbar.cmdFind.Move 0, 3750
      frmbutbar.cmdTac.Move 0, 4220
      frmbutbar.cmdAuto.Move 0, 4680
      frmbutbar.cmdHelp.Move 0, 5150
      frmbutbar.cmdOPT.Move 0, 5605
      frmbutbar.cmdFlip.Move 0, 6120
      frmbutbar.cmdExit.Move 0, 6640
      frmbutbar.cmdShip.Height = 480
      frmbutbar.cmdPlanet.Height = 480
      frmbutbar.cmdSbase.Height = 480
      frmbutbar.cmdChart.Height = 480
      frmbutbar.cmdRMess.Height = 480
      frmbutbar.cmdWmess.Height = 480
      frmbutbar.cmdScore.Height = 480
      frmbutbar.cmdVCR.Height = 480
      frmbutbar.cmdFind.Height = 480
      frmbutbar.cmdTac.Height = 480
      frmbutbar.cmdAuto.Height = 480
      frmbutbar.cmdHelp.Height = 480
      frmbutbar.cmdOPT.Height = 480
      frmbutbar.cmdFlip.Height = 480
      frmbutbar.cmdExit.Height = 480
      frmbutbar.cmdShip.Width = 495
      frmbutbar.cmdPlanet.Width = 495
      frmbutbar.cmdSbase.Width = 495
      frmbutbar.cmdChart.Width = 495
      frmbutbar.cmdRMess.Width = 495
      frmbutbar.cmdWmess.Width = 495
      frmbutbar.cmdScore.Width = 495
      frmbutbar.cmdVCR.Width = 495
      frmbutbar.cmdFind.Width = 495
      frmbutbar.cmdAuto.Width = 495
      frmbutbar.cmdHelp.Width = 495
      frmbutbar.cmdOPT.Width = 495
      frmbutbar.cmdFlip.Width = 495
      frmbutbar.cmdExit.Width = 495
      frmbutbar.Width = 500
      frmbutbar.Height = 7500
      frmbutbar.Caption = "VP"
   End If
   If frmbutbar.Visible = True Then
      DoEvents
      If giG16C4 = False Then
         iValue1% = SetWindowPos(frmbutbar.hWnd, HWND_NOTOPMOST, 0, 0, 0, 0, FLAGS)
      Else
         iValue1% = SetWindowPos(frmbutbar.hWnd, HWND_TOPMOST, 0, 0, 0, 0, FLAGS)
      End If
   End If
End Sub

' Sub FuelUsage - Fuel Usage
Sub FuelUsage ()
    Dim lValue2 As Long
    Dim lValue3 As Long
    Dim lValue4 As Long
    Dim lValue1 As Long
   For iValue1 = 1 To 500
      If (giG1320(iValue1) = gi10EA) Or (gi10EA = 7 And giG1320(iValue1) = 12) Then
         iValue2 = 0
         lValue1 = 200000000
         For iValue3 = 1 To 500
            If giGa1078(iValue3) = gi10EA Then
               lValue2 = giGa104C(iValue3) - giG12DE(iValue1)
               lValue3 = giGa1062(iValue3) - giG12F4(iValue1)
               lValue4 = lValue2 ^ 2 + lValue3 ^ 2
               If lValue4 < lValue1 Then
                  iValue2 = iValue3
                  lValue1 = lValue4
               End If
            End If
         Next iValue3
         If iValue2 > 0 Then
            If giGa1102(iValue2) > 0 Then
               ReadShipMod giGa1102(iValue2)
               gqG1338(iValue1) = guGaC10.FCode
            End If
         End If
      End If
   Next iValue1
End Sub

' Sub Sig - Sig
Sub Sig (pArgI001 As Integer)
   If giG1456(pArgI001) = 1 And giG14E4 = True Then
      sText01$ = Trim(gqG146E(pArgI001))
      iValue2% = SND_ASYNC Or SND_NODEFAULT
      iValue3% = sndPlaySound(sText01$, iValue2%)
   End If
End Sub

' Sub Tone - Tone
Sub Tone (pArgI001 As Integer)
   If giG1456(pArgI001) = 1 And giG14E4 = True Then
      sText01$ = Trim(gqG146E(pArgI001))
      iValue2% = SND_NODEFAULT
      iValue3% = sndPlaySound(sText01$, iValue2%)
   End If
End Sub

' Sub WayPntShow - Way Pnt Show
Sub WayPntShow ()
    Dim u1C2 As Long
    Dim u1C4 As Long
    Dim lValue2 As Long
    Dim lValue1 As Long
    Dim lValue5 As Long
    Dim lValue6 As Long
    Dim lValue7 As Long
    Dim lValue3 As Long
    Dim lValue4 As Long












































   iValue1 = 200
   iValue2 = 200
   frmWayPoint.Cls
   frmWayPoint.lblOBJNAME.Visible = False
   If frmWayPoint.optPlanet.Value = True Then
      iValue3 = 1000
      iValue4 = 0
      For iValue5 = 1 To 500
         lValue1 = giGa104C(iValue5)
         lValue1 = lValue1 - guF72.XPos(Obj)
         lValue2 = giGa1062(iValue5)
         lValue2 = lValue2 - guF72.YPos(Obj)
         If Abs(lValue1) <= iValue1 And Abs(lValue2) <= iValue2 Then
            iValue6 = Sqr(lValue1 ^ 2 + lValue2 ^ 2)
            If iValue6 < iValue3 Then
               iValue3 = iValue6
               iValue4 = iValue5
            End If
         End If
      Next iValue5
      If iValue4 > 0 Then
         guF72.XPos(Obj) = giGa104C(iValue4)
         guF72.YPos(Obj) = giGa1062(iValue4)
         frmWayPoint.lblOBJNAME.Caption = SClip(iValue4) + "  (" + Str(iValue4) + " )"
         frmWayPoint.lblOBJNAME.Visible = True
      End If
   End If
   If frmWayPoint.optShip.Value = True Then
      iValue3 = 1000
      iValue4 = 0
      For iValue5 = 1 To giG1D70
         lValue1 = giGa1092(iValue5) - guF72.XPos(Obj)
         lValue2 = giGa10A8(iValue5) - guF72.YPos(Obj)
         If Abs(lValue1) <= iValue1 And Abs(lValue2) <= iValue2 Then
            iValue6 = Sqr(lValue1 ^ 2 + lValue2 ^ 2)
            If iValue6 < iValue3 Then
               iValue3 = iValue6
               iValue4 = iValue5
            End If
         End If
      Next iValue5
      If iValue4 > 0 Then
         guF72.XPos(Obj) = giGa1092(iValue4)
         guF72.YPos(Obj) = giGa10A8(iValue4)
         If giGa10BE(iValue4) = gi10EA Then
            ReadUnitRec giGa10EC(iValue4)
            sText01$ = guGaE12.Nm + "  (" + Str(iValue4) + " ) " + ZFmt(Str(giGa10D4(iValue4))) + "kt"
         Else
            iValue7 = 0
            For iValue8 = 1 To giGa11DE
               If guGaF50(iValue8).ID = iValue4 Then
                  sText01$ = guGaF50(iValue8).Nm + "  [" + Str(iValue4) + " ] " + ZFmt(Str(giGa10D4(iValue4))) + "kt"
                  iValue7 = iValue8
               End If
            Next iValue8
            If iValue7 = 0 Then
               sText01$ = Tribe(giGa10BE(iValue4), 1) + "  [" + Str(iValue4) + " ] " + ZFmt(Str(giGa10D4(iValue4))) + "kt"
            End If
         End If
         frmWayPoint.lblOBJNAME.Caption = sText01$
         frmWayPoint.lblOBJNAME.Visible = True
      End If
   End If
   For iValue5 = 1 To 500
      lValue3 = giGa104C(iValue5)
      lValue3 = lValue3 - giGa11FE
      lValue4 = giGa1062(iValue5)
      lValue4 = lValue4 - giGa1200
      If Abs(lValue3) < iValue1 And Abs(lValue4) < iValue2 Then
         If giG1B42(iValue5) > 0 Then
            frmWayPoint.FillStyle = 0
            frmWayPoint.FillColor = QBColor(giG1B42(iValue5))
            frmWayPoint.Circle (iValue1 + lValue3, iValue2 - lValue4), 4, QBColor(giG1B42(iValue5))
            frmWayPoint.FillStyle = 1
         End If
         frmWayPoint.PSet (iValue1 + lValue3, iValue2 - lValue4), QBColor(15)
         frmWayPoint.PSet (iValue1 + lValue3, iValue2 - lValue4 + 1), QBColor(15)
         If giGa1078(iValue5) = gi10EA Then
            frmWayPoint.Circle (iValue1 + lValue3, iValue2 - lValue4), 4, QBColor(9)
            If giGa1146(iValue5) > 0 Then
               frmWayPoint.Circle (iValue1 + lValue3, iValue2 - lValue4), 6, QBColor(11)
            End If
         End If
      End If
   Next iValue5
   iValue9 = 400
   iValue10 = 400
   iValue11 = giGa11FE - (iValue10 \ 2 - 1)
   iValue12 = giGa11FE + (iValue10 \ 2 - 1)
   iValue13 = giGa1200 - (iValue9 \ 2 - 1)
   iValue14 = giGa1200 + (iValue9 \ 2 - 1)
   frmWayPoint.ForeColor = QBColor(12)
   frmWayPoint.FillStyle = 1
   If giG1B0C Then frmWayPoint.FillStyle = 7
   For iValue5 = 1 To giG1D6E
      If Cnt13A(iValue5) > 0 Then
         If giG1320(iValue5) > 0 Then
            If giG12DE(iValue5) + Cnt13A(iValue5) > iValue11 Then
               If giG12DE(iValue5) - Cnt13A(iValue5) < iValue12 Then
                  If giG12F4(iValue5) + Cnt13A(iValue5) > iValue13 Then
                     If giG12F4(iValue5) - Cnt13A(iValue5) < iValue14 Then
                        iValue15 = giG12DE(iValue5) - giGa11FE + iValue1
                        iValue16 = giGa1200 - giG12F4(iValue5) + iValue2
                        iValue8 = Cnt13A(iValue5)
                        iValue17 = 10
                        If giG1320(iValue5) <> gi10EA Then iValue17 = 12
                        If giG1320(iValue5) = 12 Then iValue17 = 13
                        frmWayPoint.FillColor = QBColor(iValue17)
                        frmWayPoint.Circle (iValue15, iValue16), iValue8, QBColor(iValue17)
                     End If
                  End If
               End If
            End If
         End If
      End If
   Next iValue5
   For iValue5 = 1 To giG1D6C
      If giG13BC(iValue5) > 0 Then
         If giG137A(iValue5) + giG13A6(iValue5) > iValue11 Then
            If giG137A(iValue5) - giG13A6(iValue5) < iValue12 Then
               If giG1390(iValue5) + giG13A6(iValue5) > iValue13 Then
                  If giG1390(iValue5) - giG13A6(iValue5) < iValue14 Then
                     iValue15 = giG137A(iValue5) - giGa11FE + iValue1
                     iValue16 = giGa1200 - giG1390(iValue5) + iValue2
                     iValue8 = giG13A6(iValue5)
                     frmWayPoint.FillColor = QBColor(6)
                     frmWayPoint.Circle (iValue15, iValue16), iValue8, QBColor(6)
                     frmWayPoint.Circle (iValue15, iValue16), iValue8 + 1, QBColor(6)
                     frmWayPoint.Line (iValue15, iValue16)-(iValue15 + giG13FE(iValue5), iValue16 - giG1414(iValue5)), QBColor(14)
                  End If
               End If
            End If
         End If
      End If
   Next iValue5
   frmWayPoint.FillStyle = 1
   For iValue5 = 1 To ObjN
      If Objs(iValue5).ObjTyp > 0 Then
         If Objs(iValue5).X > iValue11 And Objs(iValue5).X < iValue12 Then
            If Objs(iValue5).Y > iValue13 And Objs(iValue5).Y < iValue14 Then
               iValue15 = Objs(iValue5).X - giGa11FE + iValue1
               iValue16 = giGa1200 - Objs(iValue5).Y + iValue2
               iValue8 = 3
               iValue17 = Objs(iValue5).ObjTyp
               If iValue17 > 15 Or iValue17 < 0 Then iValue17 = 15
               frmWayPoint.Line (iValue15 - iValue8, iValue16)-(iValue15 + iValue8, iValue16), QBColor(iValue17)
               frmWayPoint.Line (iValue15, iValue16 - iValue8)-(iValue15, iValue16 + iValue8), QBColor(iValue17)
               frmWayPoint.Line (iValue15 - iValue8, iValue16 + iValue8)-(iValue15 + iValue8, iValue16 - iValue8), QBColor(iValue17)
               frmWayPoint.Line (iValue15 + iValue8, iValue16 + iValue8)-(iValue15 - iValue8, iValue16 - iValue8), QBColor(iValue17)
               frmWayPoint.Line (iValue15 + iValue8, iValue16 + iValue8)-(iValue15 - iValue8, iValue16 - iValue8), QBColor(iValue17), B
               frmWayPoint.Line (iValue15, iValue16)-(iValue15 + giGa1020(iValue5), iValue16 - giGa1036(iValue5)), QBColor(12)
               If Objs(iValue5).Mark > 3000 Then Objs(iValue5).Mark = 3000
               If Objs(iValue5).Mark > 4 Then
                  iValue8 = Objs(iValue5).Mark
                  frmWayPoint.Circle (iValue15, iValue16), iValue8, QBColor(iValue17)
               End If
            End If
         End If
      End If
   Next iValue5
   For iValue5 = 1 To giG1D70
      lValue3 = giGa1092(iValue5) - giGa11FE
      lValue4 = giGa10A8(iValue5) - giGa1200
      If iValue5 = giGa1118 Then
         frmWayPoint.Circle (iValue1 + lValue3, iValue2 - lValue4), 6, QBColor(14)
         frmWayPoint.Circle (iValue1 + lValue3, iValue2 - lValue4), 7, QBColor(14)
         frmWayPoint.Line (iValue1 + lValue3, iValue2 - lValue4)-(iValue1 + lValue3 + guDA4.XDis, iValue2 - lValue4 - guDA4.YDis), QBColor(14)
         frmWayPoint.Circle (iValue1 + lValue3 + guDA4.XDis, iValue2 - lValue4 - guDA4.YDis), 4, QBColor(14)
         iValue18 = iValue1 + lValue3 + guDA4.XDis
         iValue19 = iValue2 - lValue4 - guDA4.YDis
      End If
      If Abs(lValue3) <= iValue1 And Abs(lValue4) <= iValue2 Then
         If giGa10BE(iValue5) < 12 Then
            iValue17 = giG1B14(giGa10BE(iValue5))
         Else
            iValue17 = 12
         End If
         If giGa1130(iValue5) <> 1 Then
            If giGa10BE(iValue5) = gi10EA Then
               If giGa1130(iValue5) = 2 Then
                  frmWayPoint.Circle (iValue1 + lValue3, iValue2 - lValue4), 5, QBColor(iValue17)
               Else
                  frmWayPoint.PSet (iValue1 + lValue3, iValue2 - lValue4), QBColor(iValue17)
                  frmWayPoint.PSet (iValue1 + 1 + lValue3, iValue2 - lValue4), QBColor(iValue17)
               End If
            Else
               frmWayPoint.PSet (iValue1 + lValue3, iValue2 - lValue4), QBColor(iValue17)
               frmWayPoint.PSet (iValue1 + 1 + lValue3, iValue2 - lValue4), QBColor(iValue17)
            End If
         Else
            If giGa1130(iValue5) = 1 Then
               frmWayPoint.Circle (iValue1 + lValue3, iValue2 - lValue4), 7, QBColor(iValue17)
            End If
         End If
      End If
   Next iValue5
   frmWayPoint.lblAuxDX.Visible = False
   For iValue5 = 1 To 6
      lValue3 = guF72.XPos(iValue5) - giGa11FE
      lValue4 = guF72.YPos(iValue5) - giGa1200
      If guF72.Used(iValue5) = 1 Then
         frmWayPoint.Line (iValue1 + lValue3, iValue2 - 10 - lValue4)-(iValue1 + lValue3, iValue2 + 10 - lValue4), QBColor(10)
         frmWayPoint.Line (iValue1 - 10 + lValue3, iValue2 - lValue4)-(iValue1 + lValue3 + 10, iValue2 - lValue4), QBColor(10)
         frmWayPoint.optAW(iValue5).ForeColor = QBColor(10)
         frmWayPoint.Line (iValue18, iValue19)-(iValue1 + lValue3, iValue2 - lValue4), QBColor(10)
         If iValue5 = Obj Then
            lValue5 = iValue18 - lValue3 - iValue1
            lValue6 = iValue19 + lValue4 - iValue2
            lValue7 = Int(Sqr(lValue5 ^ 2 + lValue6 ^ 2))
            frmWayPoint.lblAuxDX.Caption = Str$(lValue7) + " ly"
            frmWayPoint.lblAuxDX.Visible = True
         End If
         iValue18 = iValue1 + lValue3
         iValue19 = iValue2 - lValue4
      Else
         frmWayPoint.Line (iValue1 + lValue3, iValue2 - 10 - lValue4)-(iValue1 + lValue3, iValue2 + 10 - lValue4), QBColor(12)
         frmWayPoint.Line (iValue1 - 10 + lValue3, iValue2 - lValue4)-(iValue1 + lValue3 + 10, iValue2 - lValue4), QBColor(12)
         frmWayPoint.optAW(iValue5).ForeColor = QBColor(12)
      End If
   Next iValue5
   frmWayPoint.lblX.Caption = "X : " + Str(guF72.XPos(Obj))
   frmWayPoint.lblY.Caption = "Y : " + Str(guF72.YPos(Obj))
End Sub

' Sub WRefreshShipF - WRefresh Ship F
Sub WRefreshShipF (pArgS01 As String, pArgI001 As Integer)



If giG1B06 Then Exit Sub
    Static mVarS0027E As String
    Static mVarS0282 As String
    Static mVarI00286 As Integer
   If pArgI001 = 2 And mVarI00286 = 0 Then Exit Sub
   If pArgI001 = 3 Then
      mVarS0027E = ""
      mVarI00286 = 0
      Exit Sub
   End If
   If mVarS0027E = pArgS01$ And pArgI001 = 1 Then
      frmShip.imgShip.Visible = True
      frmShip.imgShip.Refresh
   End If
   If pArgI001 = 1 Then
      mVarI00286 = 1
      If mVarS0027E <> pArgS01$ Then frmShip.imgShip.Visible = False
      mVarS0282 = pArgS01$
   Else
      mVarI00286 = mVarI00286 + 1
      If mVarI00286 > 3 Then
         mVarI00286 = 0
         If mVarS0282 <> mVarS0027E Then
            frmShip.imgShip.Width = frmShip.panShip.Width
            frmShip.imgShip.Height = frmShip.panShip.Height
            frmShip.imgShip = LoadPicture(mVarS0282)
            mVarS0027E = mVarS0282
            iValue2 = giGa1118
         End If
         frmShip.imgShip.Visible = True
      End If
   End If
End Sub

' Sub WShowShip - WShow Ship
Sub WShowShip ()























   If giGa1118 = 0 Then giGa1118 = giG1B0A
   If giGa1118 < 1 Or giGa1118 > 500 Then giGa1118 = 0
   If giGa1118 > 0 Then
      If giGa10BE(giGa1118) <> gi10EA Then giGa1118 = 0
   End If
   If giGa1118 = 0 Then
      For iValue1 = 1 To giG1D70
         If giGa10EC(iValue1) > 0 And giGa10BE(iValue1) = gi10EA Then giGa1118 = iValue1
      Next iValue1
   End If
   If giGa1118 = 0 Then
      ListErrM "ERROR LOADING SHIP DATA"
      End
   End If
   ReadSurf giGa10EC(giGa1118)
   PrefReadData giGa1118
   XLoadHul guDA4.Hull, 1
   PrefReadData giGa1118
   giG1B0A = giGa1118
   If Stat(10) = 1 Then
      Ans = Obj
      frmWayPoint.cmdUpdateScroll.Value = True
   End If
   If Stat(11) <> 0 Then Unload frmTask
   Stat(11) = 0
   If Stat(13) = 1 Then
      frmNoteS.cmdSave = True
      frmNoteS.cmdLoad = True
      frmShip.Show
   End If
   If guDA4.BeamTy > 0 Then ReadBeam guDA4.BeamTy, 1
   If guDA4.Torp > 0 Then ReadTorp guDA4.Torp, 1
   XLoadEn guDA4.Eng, 1
   frmShip.lblName.Caption = guDA4.Nm
   frmShip.lblID.Caption = "#" + Str(giGa1118)
   frmShip.lblClass.Caption = guGaE80.Nm
   frmShip.lblEleN.Caption = ZFmt(Str$(guDA4.Neut))
   sText01$ = guGaF0C.Nm
   sText01$ = Left$(sText01$, 15)
   frmShip.lblEngines.Caption = sText01$
   If guDA4.BeamTy > 0 And guDA4.BeamNo > 0 Then
      sText01$ = LTrim$(Str$(guDA4.BeamNo)) + " " + RTrim$(guGaEBE.Nm) + "s"
      If guDA4.BeamNo = 1 Then sText01$ = Str$(guDA4.BeamNo) + " " + RTrim$(guGaEBE.Nm)
   Else
      If guDA4.BeamNo = 0 Then sText01$ = "No Main Weapon"
   End If
   frmShip.lblWeapons.Caption = sText01$
   If guDA4.Bays > 0 Then
      frmShip.lblTB.Caption = "Bays:"
      frmShip.lblNTB.Caption = "Number of Fighters:"
      sText01$ = LTrim$(Str$(guDA4.Bays)) + " Fighter Bays"
      If guDA4.Bays = 1 Then sText01$ = "1 Fighter Bay"
      frmShip.lblTubes.Caption = sText01$
   End If
   If guDA4.Bays = 0 Then
      frmShip.lblTB.Caption = "Tubes:"
      frmShip.lblNTB.Caption = "Number of Torpedoes:"
      sText01$ = LTrim$(Str$(guDA4.TorpNo)) + " " + Trim$(guGaEE4.Nm) + "s"
      If guDA4.TorpNo = 1 Then sText01$ = "1 " + Trim$(guGaEE4.Nm)
      If guDA4.TorpNo = 0 Then sText01$ = "No Torpedo Tubes"
      frmShip.lblTubes.Caption = sText01$
   End If
   frmShip.lblFish.Caption = Str(guDA4.Tube)
   frmShip.lblDamage.Caption = Str(guDA4.Damage) + "%"
   If guDA4.Damage = 0 Then
      frmShip.lblDamage.ForeColor = QBColor(10)
   Else
      frmShip.lblDamage.ForeColor = QBColor(12)
   End If
   frmShip.lblCash.Caption = ZFmt(Str(guDA4.Cash))
   frmShip.lblCrew.Caption = Str(guDA4.Crew)
   frmShip.lblEleC.Caption = ZFmt(Str(guDA4.Col)) + " clans"
   frmShip.lblEleS.Caption = ZFmt(Str(guDA4.Supp)) + " kt"
   frmShip.lblEleD.Caption = ZFmt(Str(guDA4.Dura)) + " kt"
   frmShip.lblEleT.Caption = ZFmt(Str(guDA4.Trit)) + " kt"
   frmShip.lblEleM.Caption = ZFmt(Str(guDA4.Moly)) + " kt"
   frmShip.lblFcode.Caption = guDA4.FCode
   frmShip.lblEnemy.Caption = Tribe(guDA4.Enemy, 3)
   frmShip.lblMission.Caption = ShpMs(guDA4.Mission)
   iValue2 = guGaE80.Pic
   If guDA4.Hull = 104 Then iValue2 = 152
   If guDA4.Hull = 105 Then iValue2 = 153
   sText02$ = gsGa11F2 + "bmp\vpl" + LTrim$(Str(iValue2)) + ".BMP"
   WRefreshShipF sText02$, 1
   iValue3 = 0
   For iValue1 = 1 To giG1D70
      If giGa1092(iValue1) = giGa1092(giGa1118) Then
         If giGa10A8(iValue1) = giGa10A8(giGa1118) Then
            If iValue1 <> giGa1118 Then iValue3 = 1
         End If
      End If
   Next iValue1
   If iValue3 = 0 Then
      frmShip.cmdT.Enabled = False
   Else
      frmShip.cmdT.Enabled = True
   End If
   iValue3 = 0
   iValue4 = 0
   For iValue1 = 1 To 500
      If guDA4.XPosn = giGa104C(iValue1) Then
         If guDA4.YPosn = giGa1062(iValue1) Then
            iValue4 = 1
            If gi10EA = giGa1078(iValue1) Then
               iValue3 = iValue1
            End If
         End If
      End If
   Next iValue1
   If iValue3 = 0 Then
      frmShip.cmdD.Enabled = False
   Else
      frmShip.cmdD.Enabled = True
   End If
   If iValue4 = 0 Then
      frmShip.cmdC.Enabled = False
   Else
      frmShip.cmdC.Enabled = True
   End If
   If guDA4.Neut > 0 And iValue4 = 0 Then
      frmShip.cmdJettison.Enabled = True
   Else
      frmShip.cmdJettison.Enabled = False
   End If
   If guDA4.TransShipID > 0 Or guDA4.UnloadID > 0 Then
      frmShip.cmdInfo.Visible = True
   Else
      frmShip.cmdInfo.Visible = False
   End If
   lValue1& = giGa1118
   TraceObj 2, lValue1&, iValue3
   If iValue3 = 1 Then
      frmShip.ledNOTE.Visible = True
   Else
      frmShip.ledNOTE.Visible = False
   End If
End Sub

' Sub DumpPref - Dump Pref
Sub DumpPref ()









   iValue1 = FreeFile
   sText01$ = "PREF" + Trim$(Str$(gi10EA)) + ".DAT"
   Debug.Print "P Path2 = "; gs11F6 + sText01$
   Debug.Print "Save Race Pingw(1) = "; glGa1248(1)
   If giG1B06 Then iValue2 = 666
   If glGa1248(21) > 0 Then
      Open gs11F6 + sText01$ For Binary As #iValue1
         Put #iValue1, , giG14E4
         Put #iValue1, , giG14E2
         For iValue3 = 1 To 23
            Put #iValue1, , Px(iValue3)
            Put #iValue1, , Py(iValue3)
            Put #iValue1, , glGa1248(iValue3)
            Put #iValue1, , glGa125E(iValue3)
         Next iValue3
         Put #iValue1, , giG16C0
         Put #iValue1, , giG16C2
         Put #iValue1, , giG16C4
         Put #iValue1, , giG16AE
         Put #iValue1, , giG16A4
         For iValue3 = 1 To 6
            Put #iValue1, , giG16C8(iValue3)
         Next iValue3
         Put #iValue1, , giG16DE
         Put #iValue1, , giG1AF8
         Put #iValue1, , giG1AFA
         Put #iValue1, , giG1AFC
         Put #iValue1, , giG1AFE
         For iValue3 = 1 To 23
            Put #iValue1, , giGa1274(iValue3)
         Next iValue3
         Put #iValue1, , iValue2
         Put #iValue1, , giG1B08
         Put #iValue1, , giG1B0A
         Put #iValue1, , giG1B0C
         Put #iValue1, , giG1B0E
         Put #iValue1, , giG1B10
         Put #iValue1, , giG1B12
         Put #iValue1, , glG12B6
         Put #iValue1, , glG12BA
         Put #iValue1, , giG1D66
         Put #iValue1, , giG1D68
         Put #iValue1, , giG1D9C
      Close #iValue1
      sText02$ = String$(1155, 0)
      For iValue3 = 1 To 500
         Mid$(sText02$, iValue3, 1) = Chr$(giG1B42(iValue3))
      Next iValue3
      For iValue3 = 0 To 15
         Mid$(sText02$, 501 + (iValue3 * 40), 40) = gqG1B2C(iValue3)
      Next iValue3
      For iValue3 = 1 To 11
         Mid$(sText02$, 1140 + iValue3, 1) = Chr$(giG1B14(iValue3))
      Next iValue3
      If giG128A(3) > 0 Then
         Put giG128A(3), 200001, sText02$
         Put giG128A(3), 201156, gqG1B72
      End If
   End If
   Close giG128A(1)
   Close giG128A(2)
   Close giG128A(3)
   Close giG128A(4)
   Close giG128A(5)
   Close giG128A(6)
   Close giG128A(7)
   Close giG128A(8)
End Sub

' Sub ErrGhost - Err Ghost
Sub ErrGhost (pArgI001 As Integer)
    Dim lValue1 As Long
    Dim lValue3 As Long
   If guDA4.ID <> giGa1118 Then
      ListErrM "PROGRAM ERROR: Ship ghosting."
   End If
   lValue1 = 107
   lValue2& = pArgI001
   lValue3 = (lValue2& - 1) * lValue1 + 3
   Put giG128A(1), lValue3, guDA4
   If guDA4.ID > 0 Then
      SetPlanDat 1
   End If
End Sub

' Sub PutShipRec - Put Ship Rec
Sub PutShipRec ()
    Dim lValue2 As Long
    Dim lValue1 As Long
   sText01$ = String(200, 32)
   For lValue1 = 1 To 500
      lValue2 = (lValue1 - 1) * 200 + 1
      Get giG128A(3), lValue2, sText01$
      sText02$ = Trim$(sText01$)
      If Len(sText02$) > 0 Then
         sText03$ = "X"
      Else
         sText03$ = "."
      End If
      Mid$(gqG170E, lValue1, 1) = sText03$
   Next lValue1
End Sub

' Sub ShowOrbitLs - Show Orbit Ls
Sub ShowOrbitLs ()
    Dim lValue5 As Long
    Dim lValue6 As Long
    Dim lValue3 As Long
    Dim lValue4 As Long
    Dim lValue1 As Long
    Dim lValue2 As Long
    Dim lValue7 As Long
    Dim lValue9 As Long
    Dim lValue8 As Long
    Dim lValue10 As Long




































   sText01$ = "Deep Space"
   sText02$ = "Deep Space"
   iValue1 = 0
   iValue2 = 0
   iValue3 = 0
   iValue4 = 0
   iValue5 = 0
   For iValue6 = 1 To giGa11DE
      lValue1 = guGaF50(iValue6).XPosn - guDA4.XPosn
      lValue2 = guGaF50(iValue6).YPosn - guDA4.YPosn
      If lValue1 = guDA4.XDis And lValue2 = guDA4.YDis Then
         If iValue1 = 0 Then sText01$ = guGaF50(iValue6).Nm
         iValue1 = -1
         giGa11EA = 1
         iValue2 = 1
      End If
      If lValue1 = 0 And lValue2 = 0 Then iValue7 = 1
   Next iValue6
   For iValue6 = 1 To giG1D70
      lValue1 = giGa1092(iValue6) - guDA4.XPosn
      lValue2 = giGa10A8(iValue6) - guDA4.YPosn
      If lValue1 = guDA4.XDis And lValue2 = guDA4.YDis And giGa10BE(iValue6) > 0 Then
         If iValue1 = 0 Then sText01$ = "A " + Tribe(giGa10BE(iValue6), 3) + " ship"
         iValue1 = -1
         If giGa10BE(iValue6) = gi10EA And giGa10EC(iValue6) > 0 Then
            ReadUnitRec giGa10EC(iValue6)
            sText01$ = LTrim$(RTrim$(guGaE12.Nm))
            giGa11EA = 1
            iValue2 = 1
         End If
      End If
      If lValue1 = 0 Then
         If lValue2 = 0 And iValue6 <> giGa1118 Then
            If giGa10BE(iValue6) = gi10EA Then iValue4 = 1
            iValue7 = 1
         End If
      End If
   Next iValue6
   For iValue6 = 1 To ObjN
      lValue1 = Objs(iValue6).X - guDA4.XPosn
      lValue2 = Objs(iValue6).Y - guDA4.YPosn
      If lValue1 = guDA4.XDis And lValue2 = guDA4.YDis And Objs(iValue6).ObjTyp > 0 Then
         sText01$ = Objs(iValue6).Nm
      End If
   Next iValue6
   For iValue6 = 1 To 500
      lValue1 = giGa104C(iValue6)
      lValue1 = lValue1 - guDA4.XPosn
      lValue2 = giGa1062(iValue6)
      lValue2 = lValue2 - guDA4.YPosn
      If lValue1 = guDA4.XDis And lValue2 = guDA4.YDis Then
         sText01$ = SClip(iValue6)
         iValue1 = -1
         giGa11EA = 1
      End If
      If lValue1 = 0 And lValue2 = 0 Then
         sText02$ = SClip(iValue6)
         If giGa1078(iValue6) = gi10EA Then iValue3 = 1
         If giGa1146(iValue6) > 0 Then iValue5 = 1
         If giGa1102(iValue6) > 0 Then iValue8 = 1
      End If
   Next iValue6
   If guDA4.Intercp > 0 And guDA4.Mission < 20 Then sText01$ = "INTERCEPT SHIP" + Str$(guDA4.Intercp)
   If giGa11E6 = 1 Then
      lValue1 = guDA4.XPosn + guDA4.XDis
      lValue2 = guDA4.YPosn + guDA4.YDis
      sText01$ = "( " + LTrim$(Str$(lValue1)) + " , " + LTrim$(Str$(lValue2)) + " ) "
      sText02$ = "( " + LTrim$(Str$(guDA4.XPosn)) + " , " + LTrim$(Str$(guDA4.YPosn)) + " ) "
      frmShip.Shape1.BackColor = QBColor(10)
   Else
      frmShip.Shape1.BackColor = QBColor(12)
   End If
   iValue9 = 10
   sText01$ = Trim$(Left(sText01$ + "                    ", 20))
   sText02$ = Trim$(Left(sText02$ + "                    ", 20))
   frmShip.lblLocation.Caption = sText02$
   frmShip.lblWaypoint.Caption = sText01$
   lValue3 = (Sqr((guDA4.XDis) ^ 2 + (guDA4.YDis) ^ 2)) * 100
   lValue4 = lValue3 \ 100
   sText03$ = LTrim$(Str$(lValue3 \ 100))
   sText04$ = "0" + LTrim$(Str$(lValue3 - (lValue3 \ 100) * 100))
   sText05$ = Right$(sText04$, 2)
   sText01$ = sText03$ + "." + sText05$ + " Light Years"
   frmShip.lblDistance.Caption = sText01$
   giGa108E = 0
   sText01$ = "warp factor " + Str$(guDA4.Warp)
   frmShip.lblSpeed.Caption = sText01$
   iValue10 = guGaE80.Mass + guDA4.Tube + guDA4.Moly + guDA4.Neut + guDA4.Trit
   iValue10 = iValue10 + guDA4.Dura + guDA4.Col + guDA4.Supp + guGaEBE.Mass * guDA4.BeamNo
   If guDA4.Bays = 0 Then iValue10 = iValue10 + guGaEE4.Mass * guDA4.TorpNo
   giGa10D4(guDA4.ID) = iValue10
   If guDA4.Mission = 7 And guDA4.Tow > 0 Then
      iValue10 = iValue10 + giGa10D4(guDA4.Tow)
   End If
   sText06$ = LTrim$(Str$(iValue10))
   If guDA4.Warp > 0 Then
      lValue5 = guGaF0C.Fl(guDA4.Warp)
   Else
      lValue5 = 0
   End If
   lValue6 = iValue10 / 10
   If lValue6 < 1 Then lValue6 = 1
   iValue11 = guDA4.Warp ^ 2
   If guDA4.Hull = 46 Or guDA4.Hull = 44 Or guDA4.Hull = 45 Then iValue11 = iValue11 * 2
   iValue12 = 0
   iValue1 = 0
   If iValue11 > 0 Then
      iValue12 = lValue4 \ iValue11 + 1
      fValue1! = (lValue4 / iValue11) / 10000
   Else
      If lValue4 > 0 Then iValue1 = 2
   End If
   iValue13 = lValue6
   iValue14 = 0
   fValue2! = 0
   While fValue2! < fValue1!
      fValue3! = 1
      If fValue2! + fValue3! > fValue1! Then
         fValue3! = fValue1! - fValue2!
      End If
      fValue2! = fValue2! + fValue3!
      iValue15 = Int(lValue5 * iValue13 * fValue3!)
      iValue14 = iValue14 + iValue15
      iValue13 = iValue13 - iValue15
   Wend
   lValue5 = iValue14
   If lValue5 > guDA4.Neut Then iValue1 = 1
   If iValue1 = 0 Then
      sText01$ = LTrim$(Str$(iValue12)) + " Months"
      iValue9 = 10
   Else
      If iValue1 = 2 Then
         sText01$ = "Not moving"
         iValue9 = 14
      Else
         sText01$ = "NEVER!!!"
         iValue9 = 12
      End If
   End If
   If lValue4 = 0 Then sText01$ = "At Waypoint"
   frmShip.lblETA.Caption = sText01$
   frmShip.lblETA.ForeColor = QBColor(iValue9)
   sText01$ = LTrim$(Str$(lValue5)) + " kt"
   frmShip.lblBurn.Caption = sText01$
   iValue10 = guGaE80.Mass + guGaE80.Cargo + guGaE80.Neut
   iValue10 = iValue10 + guGaEBE.Mass * guDA4.BeamNo
   If guDA4.Bays = 0 Then iValue10 = iValue10 + guGaEE4.Mass * guDA4.TorpNo
   sText01$ = sText06$ + " / " + LTrim$(Str$(iValue10)) + " kt"
   frmShip.lblMass.Caption = sText01$
   frmShip.panCargo.Caption = "Max Cargo: " + Str$(guGaE80.Cargo)
   If guGaE80.Neut > 0 Then
      lValue7 = frmShip.panEleN.Width
      lValue8 = (guDA4.Neut / guGaE80.Neut) * lValue7
   End If
   If lValue8 < 40 Then lValue8 = 40
   If lValue8 > 32000 Then lValue8 = 32000
   frmShip.ledEleN.Width = lValue8
   frmShip.ledEleN.Height = frmShip.panEleN.Height * .75
   frmShip.ledEleN.Top = frmShip.panEleN.Height * .13
   If guDA4.Neut = 0 Then
      frmShip.ledEleN.Visible = False
   Else
      frmShip.ledEleN.Visible = True
   End If
   frmShip.ledBurn.Visible = False
   If guDA4.Neut > 0 And lValue5 > 0 Then
      lValue3 = (lValue5 / guDA4.Neut) * lValue8
      If lValue3 < 10 Then lValue3 = 10
      If lValue3 > 32000 Then lValue3 = 32000
      frmShip.ledBurn.Width = lValue3
      frmShip.ledBurn.Height = frmShip.panCargo.Height
      frmShip.ledBurn.Visible = True
   End If
   iValue16 = 10
   lValue7 = frmShip.panCargo.Width
   lValue3 = frmShip.panCargo.Height
   lValue9 = lValue7 / (guGaE80.Cargo + 1) + 1
   lValue8 = guDA4.Supp
   lValue8 = lValue8 * lValue9 + 100
   frmShip.ledEleS.Left = 0
   lValue10 = 0
   If lValue8 < 1 Then lValue8 = 1
   If lValue8 > 32000 Then lValue8 = 32000
   frmShip.ledEleS.Width = lValue8
   frmShip.ledEleS.Height = lValue3
   If guDA4.Supp = 0 Then
      frmShip.ledEleS.Visible = False
   Else
      frmShip.ledEleS.Visible = True
      lValue10 = frmShip.ledEleS.Left + frmShip.ledEleS.Width - iValue16
   End If
   lValue8 = guDA4.Col
   lValue8 = lValue8 * lValue9
   frmShip.ledEleC.Left = lValue10
   If lValue8 < 1 Then lValue8 = 1
   If lValue8 > 32000 Then lValue8 = 32000
   frmShip.ledEleC.Width = lValue8
   frmShip.ledEleC.Height = lValue3
   If guDA4.Col = 0 Then
      frmShip.ledEleC.Visible = False
   Else
      frmShip.ledEleC.Visible = True
      lValue10 = frmShip.ledEleC.Left + frmShip.ledEleC.Width - iValue16
   End If
   lValue8 = guDA4.Dura
   lValue8 = lValue8 * lValue9
   frmShip.ledEleD.Left = lValue10
   If lValue8 < 1 Then lValue8 = 1
   If lValue8 > 32000 Then lValue8 = 32000
   frmShip.ledEleD.Width = lValue8
   frmShip.ledEleD.Height = lValue3
   If guDA4.Dura = 0 Then
      frmShip.ledEleD.Visible = False
   Else
      frmShip.ledEleD.Visible = True
      lValue10 = frmShip.ledEleD.Left + frmShip.ledEleD.Width - iValue16
   End If
   lValue8 = guDA4.Trit
   lValue8 = lValue8 * lValue9
   frmShip.ledEleT.Left = lValue10
   frmShip.ledEleT.Height = lValue3
   If lValue8 < 1 Then lValue8 = 1
   If lValue8 > 32000 Then lValue8 = 32000
   frmShip.ledEleT.Width = lValue8
   If guDA4.Trit = 0 Then
      frmShip.ledEleT.Visible = False
   Else
      frmShip.ledEleT.Visible = True
      lValue10 = frmShip.ledEleT.Left + frmShip.ledEleT.Width - iValue16
   End If
   lValue8 = guDA4.Moly
   lValue8 = lValue8 * lValue9
   frmShip.ledEleM.Left = lValue10
   frmShip.ledEleM.Height = lValue3
   If lValue8 < 1 Then lValue8 = 1
   If lValue8 > 32000 Then lValue8 = 32000
   frmShip.ledEleM.Width = lValue8
   If guDA4.Moly = 0 Then
      frmShip.ledEleM.Visible = False
   Else
      frmShip.ledEleM.Visible = True
      lValue10 = frmShip.ledEleM.Left + frmShip.ledEleM.Width - iValue16
   End If
   lValue8 = guDA4.Tube
   lValue8 = lValue8 * lValue9
   frmShip.ledFish.Left = lValue10
   If lValue8 < 1 Then lValue8 = 1
   If lValue8 > 32000 Then lValue8 = 32000
   frmShip.ledFish.Width = lValue8
   frmShip.ledFish.Height = lValue3
   If guDA4.Tube = 0 Then
      frmShip.ledFish.Visible = False
   Else
      frmShip.ledFish.Visible = True
   End If
   If guDA4.Bays > 0 Then
      frmShip.ledFish.BackColor = &HC0
   Else
      frmShip.ledFish.BackColor = QBColor(12)
   End If
   If iValue2 = 1 Then
      frmShip.cmdV.Enabled = True
   Else
      frmShip.cmdV.Enabled = False
   End If
   If iValue5 = 1 Then
      frmShip.cmdB.Visible = True
   Else
      frmShip.cmdB.Visible = False
   End If
   If iValue4 = 1 Then
      frmShip.cmdS.Visible = True
   Else
      frmShip.cmdS.Visible = False
   End If
   If iValue3 = 1 Then
      frmShip.cmdP.Visible = True
      frmShip.cmdFact.Visible = True
   Else
      frmShip.cmdP.Visible = False
      frmShip.cmdFact.Visible = False
   End If
   If iValue7 = 1 Then
      frmShip.cmdL.Visible = True
   Else
      frmShip.cmdL.Visible = False
   End If
   If iValue8 = 1 Then
      frmShip.cmdSurvey.Visible = True
   Else
      frmShip.cmdSurvey.Visible = False
   End If
   If (Cx > 700 And Cx < 3300) And (Cy > 700 And Cy < 3300) Then
      frmShip.cmdLock.Visible = True
   Else
      frmShip.cmdLock.Visible = False
   End If
   iValue1 = 0
   For iValue6 = 1 To 6
      If guF72.Used(iValue6) = 1 Then iValue1 = 1
   Next iValue6
   If iValue1 = 1 Then
      frmShip.ledAuto.Visible = True
   Else
      frmShip.ledAuto.Visible = False
   End If
End Sub

' Sub WDrawSh - WDraw Sh
Sub WDrawSh ()
    Dim lValue1 As Long
    Dim lValue2 As Long
    Dim lValue4 As Long
    Dim lValue3 As Long
    Dim lValue5 As Long
    Dim lValue6 As Long





























   iValue1 = frmShip.picmap.ScaleWidth / 2
   iValue2 = frmShip.picmap.ScaleHeight / 2
   If giGa11E2 = 1 Then
      giGa11E2 = 0
      iValue3 = guDA4.XPosn + guDA4.XDis
      iValue4 = guDA4.YPosn + guDA4.YDis
      iValue5 = 1000
      iValue6 = 0
      For iValue7 = 1 To 500
         lValue1 = giGa104C(iValue7)
         lValue1 = lValue1 - iValue3
         lValue2 = giGa1062(iValue7)
         lValue2 = lValue2 - iValue4
         lValue3 = giGa104C(iValue7)
         lValue3 = lValue3 - guDA4.XPosn
         lValue4 = giGa1062(iValue7)
         lValue4 = lValue4 - guDA4.YPosn
         If Abs(lValue3) < iValue1 And Abs(lValue4) < iValue2 Then
            iValue8 = Sqr(lValue1 ^ 2 + lValue2 ^ 2)
            If iValue8 < iValue5 Then
               iValue5 = iValue8
               iValue6 = iValue7
            End If
         End If
      Next iValue7
      If iValue6 > 0 Then
         guDA4.XDis = giGa104C(iValue6) - guDA4.XPosn
         guDA4.YDis = giGa1062(iValue6) - guDA4.YPosn
      End If
   End If
   If giGa11E2 = 2 Then
      giGa11E2 = 0
      iValue3 = guDA4.XPosn + guDA4.XDis
      iValue4 = guDA4.YPosn + guDA4.YDis
      iValue5 = 1000
      iValue6 = 0
      For iValue7 = 1 To giG1D70
         lValue1 = giGa1092(iValue7) - iValue3
         lValue2 = giGa10A8(iValue7) - iValue4
         lValue3 = giGa1092(iValue7) - guDA4.XPosn
         lValue4 = giGa10A8(iValue7) - guDA4.YPosn
         If Abs(lValue3) < iValue1 And Abs(lValue4) < iValue2 Then
            iValue9 = 0
            For iValue10 = 1 To 500
               If giGa1092(iValue7) = giGa104C(iValue10) Then
                  If giGa10A8(iValue7) = giGa1062(iValue10) Then iValue9 = 1
               End If
            Next iValue10
            If giGa10BE(iValue7) = gi10EA Or iValue9 = 0 Then
               iValue8 = Sqr(lValue1 ^ 2 + lValue2 ^ 2)
               If iValue8 < iValue5 Then
                  iValue5 = iValue8
                  iValue6 = iValue7
               End If
            End If
         End If
      Next iValue7
      If iValue6 > 0 Then
         guDA4.XDis = giGa1092(iValue6) - guDA4.XPosn
         guDA4.YDis = giGa10A8(iValue6) - guDA4.YPosn
      End If
   End If
      frmShip.picmap.Cls
   If giG1B0E = True Then
      If giG1B0C = True Then
         frmShip.picmap.FillStyle = 7
      Else
         frmShip.picmap.FillStyle = 1
      End If
      For iValue7 = 1 To giG1D6E
         If Cnt13A(iValue7) > 0 Then
            If giG1320(iValue7) > 0 Then
               lValue5 = giG12DE(iValue7)
               lValue5 = lValue5 - guDA4.XPosn
               If Abs(lValue5) - Cnt13A(iValue7) < iValue1 Then
                  lValue6 = giG12F4(iValue7)
                  lValue6 = lValue6 - guDA4.YPosn
                  If Abs(lValue6) - Cnt13A(iValue7) < iValue2 Then
                     iValue11 = 10
                     If giG1320(iValue7) <> gi10EA Then iValue11 = 12
                     If giG1320(iValue7) = 12 Then iValue11 = 13
                     frmShip.picmap.FillColor = QBColor(iValue11)
                     frmShip.picmap.Circle (iValue1 + lValue5, iValue2 - lValue6), Cnt13A(iValue7), QBColor(iValue11)
                  End If
               End If
            End If
         End If
      Next iValue7
   End If
   If giG1B0E = True Then
      If giG1B0C = True Then
         frmShip.picmap.FillStyle = 7
      Else
         frmShip.picmap.FillStyle = 1
      End If
      For iValue7 = 1 To giG1D6C
         If giG13A6(iValue7) > 0 Then
            If giG13BC(iValue7) > 0 Then
               lValue5 = giG137A(iValue7)
               lValue5 = lValue5 - guDA4.XPosn
               If Abs(lValue5) - giG13A6(iValue7) < iValue1 Then
                  lValue6 = giG1390(iValue7)
                  lValue6 = lValue6 - guDA4.YPosn
                  If Abs(lValue6) - giG13A6(iValue7) < iValue2 Then
                     iValue11 = 6
                     frmShip.picmap.FillColor = QBColor(iValue11)
                     frmShip.picmap.Circle (iValue1 + lValue5, iValue2 - lValue6), giG13A6(iValue7), QBColor(iValue11)
                  End If
               End If
            End If
         End If
      Next iValue7
   End If
   frmShip.picmap.FillStyle = 1
   frmShip.picmap.Line (iValue1, iValue2)-(iValue1 + guDA4.XDis, iValue2 - guDA4.YDis), QBColor(14)
   frmShip.picmap.Circle (iValue1 + guDA4.XDis, iValue2 - guDA4.YDis), 4, QBColor(14)
   frmShip.picmap.Line (iValue1, iValue2 - 5)-(iValue1, iValue2 + 5), QBColor(14)
   frmShip.picmap.Line (iValue1 - 5, iValue2)-(iValue1 + 5, iValue2), QBColor(14)
   iValue6 = 0
   For iValue7 = 1 To 500
      lValue5 = giGa104C(iValue7)
      lValue5 = lValue5 - guDA4.XPosn
      lValue6 = giGa1062(iValue7)
      lValue6 = lValue6 - guDA4.YPosn
      If Abs(lValue5) < iValue1 And Abs(lValue6) < iValue2 Then
         If giG1B42(iValue7) > 0 Then
            frmShip.picmap.FillStyle = 0
            frmShip.picmap.FillColor = QBColor(giG1B42(iValue7))
            frmShip.picmap.Circle (iValue1 + lValue5, iValue2 - lValue6), 4, QBColor(giG1B42(iValue7))
            frmShip.picmap.FillStyle = 1
         End If
         frmShip.picmap.PSet (iValue1 + lValue5, iValue2 - lValue6), QBColor(15)
         frmShip.picmap.PSet (iValue1 + lValue5, iValue2 - lValue6 + 1), QBColor(15)
         If giGa1078(iValue7) = gi10EA Then
            frmShip.picmap.Circle (iValue1 + lValue5, iValue2 - lValue6), 4, QBColor(9)
            If giGa1146(iValue7) > 0 Then
               frmShip.picmap.Circle (iValue1 + lValue5, iValue2 - lValue6), 6, QBColor(11)
            End If
         End If
         If lValue5 = guDA4.XDis And lValue6 = guDA4.YDis And iValue12 <> 3 And iValue6 = 0 Then
            ShowOrbitLs
            iValue6 = -1
         End If
      End If
   Next iValue7
   For iValue7 = 1 To giG1D70
      lValue5 = giGa1092(iValue7) - guDA4.XPosn
      lValue6 = giGa10A8(iValue7) - guDA4.YPosn
      If giGa10BE(iValue7) > 0 Then
         If Abs(lValue5) < iValue1 And Abs(lValue6) < iValue2 Then
            If giGa10BE(iValue7) < 12 Then
               iValue11 = giG1B14(giGa10BE(iValue7))
            Else
               iValue11 = 12
            End If
            If giGa1130(iValue7) <> 1 Then
               If giGa10BE(iValue7) = gi10EA Then
                  If giGa1130(iValue7) = 2 Then
                     frmShip.picmap.Circle (iValue1 + lValue5, iValue2 - lValue6), 5, QBColor(iValue11)
                  Else
                     frmShip.picmap.PSet (iValue1 + lValue5, iValue2 - lValue6), QBColor(iValue11)
                     frmShip.picmap.PSet (iValue1 + 1 + lValue5, iValue2 - lValue6), QBColor(iValue11)
                  End If
               Else
                  frmShip.picmap.PSet (iValue1 + lValue5, iValue2 - lValue6), QBColor(iValue11)
                  frmShip.picmap.PSet (iValue1 + 1 + lValue5, iValue2 - lValue6), QBColor(iValue11)
               End If
            Else
               If giGa1130(iValue7) = 1 Then
                  frmShip.picmap.Circle (iValue1 + lValue5, iValue2 - lValue6), 7, QBColor(iValue11)
               End If
            End If
            If lValue5 = guDA4.XDis And lValue6 = guDA4.YDis And iValue12 <> 3 And iValue6 = 0 Then
               ShowOrbitLs
               iValue6 = -1
            End If
         End If
      End If
   Next iValue7
   For iValue7 = 1 To ObjN
      If Objs(iValue7).ObjTyp > 0 Then
         lValue5 = Objs(iValue7).X - guDA4.XPosn
         lValue6 = Objs(iValue7).Y - guDA4.YPosn
         If Abs(lValue5) < iValue1 And Abs(lValue6) < iValue2 Then
            iValue10 = 7
            iValue11 = Objs(iValue7).ObjTyp
            If iValue11 > 15 Or iValue11 < 0 Then iValue11 = 15
            frmShip.picmap.Line (iValue1 + lValue5 - iValue10, iValue2 - lValue6)-(iValue1 + lValue5 + iValue10, iValue2 - lValue6), QBColor(iValue11)
            frmShip.picmap.Line (iValue1 + lValue5, iValue2 - lValue6 - iValue10)-(iValue1 + lValue5, iValue2 - lValue6 + iValue10), QBColor(iValue11)
            frmShip.picmap.Line (iValue1 + lValue5 - iValue10, iValue2 - lValue6 + iValue10)-(iValue1 + lValue5 + iValue10, iValue2 - lValue6 - iValue10), QBColor(iValue11)
            frmShip.picmap.Line (iValue1 + lValue5 + iValue10, iValue2 - lValue6 + iValue10)-(iValue1 + lValue5 - iValue10, iValue2 - lValue6 - iValue10), QBColor(iValue11)
            frmShip.picmap.Line (iValue1 + lValue5 + iValue10, iValue2 - lValue6 + iValue10)-(iValue1 + lValue5 - iValue10, iValue2 - lValue6 - iValue10), QBColor(iValue11), B
         End If
      End If
   Next iValue7
   giG134E(giGa1118) = guDA4.XDis
   giG1364(giGa1118) = guDA4.YDis
End Sub

