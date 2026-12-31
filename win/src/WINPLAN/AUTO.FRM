VERSION 2.00
Begin Form frmAuto 
   BackColor       =   &H00FF8080&
   BorderStyle     =   3
   Caption         =   "Auto Commands"
   ClientHeight    =   4740
   ClientLeft      =   255
   ClientTop       =   450
   ClientWidth     =   6375
   Height          =   5145
   Icon            =   AUTO.FRX:0000
   KeyPreview      =   -1
   Left            =   195
   LinkTopic       =   "Form1"
   MaxButton       =   0
   MinButton       =   0
   ScaleMode       =   3
   Top             =   105
   Width           =   6495
   Begin VideoSoftIndexTab VSIndexTab1 
      BackColor       =   &H00FF8080&
      BackSheets      =   1
      BackTabColor    =   &H0000FF00&
      Caption         =   "Auto Funtions |  Set Globals | Taxes"
      ConvInfo        =   AUTO.FRX:0302
      CurrTab         =   2
      Height          =   4455
      Left            =   120
      MultiRow        =   -1
      New3D           =   -1
      Position        =   0
      Style           =   5
      TabIndex        =   0
      TabsPerPage     =   3
      Top             =   120
      Width           =   6135
      Begin SSPanel Panel3D3 
         Height          =   4110
         Left            =   30
         TabIndex        =   3
         Top             =   315
         Width           =   6075
         Begin SSOption optLess 
            Caption         =   "Less Than"
            ForeColor       =   &H00000000&
            Height          =   255
            Left            =   360
            TabIndex        =   38
            TabStop         =   0
            Top             =   2280
            Width           =   2895
         End
         Begin SSOption optGreat 
            Caption         =   "Greater Than"
            ForeColor       =   &H00000000&
            Height          =   375
            Left            =   360
            TabIndex        =   37
            Top             =   1920
            Value           =   -1
            Width           =   3015
         End
         Begin silgEdit numHappy 
            BackColor       =   &H00000000&
            FontBold        =   -1
            FontItalic      =   0
            FontName        =   "MS Sans Serif"
            FontSize        =   12
            FontStrikethru  =   0
            FontUnderline   =   0
            ForeColor       =   &H0000FFFF&
            Height          =   375
            Justification   =   AUTO.FRX:0311
            Left            =   4920
            TabIndex        =   29
            Text            =   " 50"
            Top             =   720
            Width           =   975
         End
         Begin silgEdit numSet 
            BackColor       =   &H00000000&
            FontBold        =   -1
            FontItalic      =   0
            FontName        =   "MS Sans Serif"
            FontSize        =   12
            FontStrikethru  =   0
            FontUnderline   =   0
            ForeColor       =   &H0000FFFF&
            Height          =   375
            Justification   =   AUTO.FRX:0357
            Left            =   4920
            TabIndex        =   31
            Text            =   " 7"
            Top             =   1320
            Width           =   975
         End
         Begin SSCommand cmdClose 
            BevelWidth      =   3
            Height          =   615
            Index           =   2
            Left            =   5160
            Picture         =   AUTO.FRX:039D
            TabIndex        =   36
            Top             =   3360
            Width           =   855
         End
         Begin CommandButton cmdNatives 
            Caption         =   "Apply To Natives"
            Height          =   495
            Left            =   360
            TabIndex        =   33
            Top             =   3360
            Width           =   3015
         End
         Begin CommandButton cmdColonists 
            Caption         =   "Apply To Colonists"
            Height          =   495
            Left            =   360
            TabIndex        =   32
            Top             =   2760
            Width           =   3015
         End
         Begin Label Label8 
            BackColor       =   &H00404040&
            Caption         =   "Note: Happy points must be above 30 to collect taxes from natives or colonists"
            ForeColor       =   &H0000FF00&
            Height          =   1455
            Left            =   3480
            TabIndex        =   34
            Top             =   1800
            Width           =   2415
         End
         Begin Label Label7 
            BackColor       =   &H00C0C0C0&
            Caption         =   "Set tax rate to:"
            FontBold        =   -1
            FontItalic      =   0
            FontName        =   "MS Sans Serif"
            FontSize        =   9.75
            FontStrikethru  =   0
            FontUnderline   =   0
            Height          =   255
            Left            =   120
            TabIndex        =   30
            Top             =   1440
            Width           =   4695
         End
         Begin Label lblThan 
            BackColor       =   &H00C0C0C0&
            Caption         =   "If happy points greater than :"
            FontBold        =   -1
            FontItalic      =   0
            FontName        =   "MS Sans Serif"
            FontSize        =   9.75
            FontStrikethru  =   0
            FontUnderline   =   0
            Height          =   375
            Left            =   120
            TabIndex        =   28
            Top             =   720
            Width           =   4695
         End
         Begin Label Label5 
            Alignment       =   2
            BackStyle       =   0
            Caption         =   "Auto-Tax Rate Set"
            FontBold        =   -1
            FontItalic      =   0
            FontName        =   "MS Sans Serif"
            FontSize        =   12
            FontStrikethru  =   0
            FontUnderline   =   0
            Height          =   375
            Left            =   240
            TabIndex        =   27
            Top             =   240
            Width           =   5775
         End
      End
      Begin SSPanel Panel3D2 
         Height          =   4110
         Left            =   -19320
         TabIndex        =   2
         Top             =   315
         Width           =   6075
         Begin SSCommand cmdClose 
            BevelWidth      =   3
            Height          =   615
            Index           =   1
            Left            =   4920
            Picture         =   AUTO.FRX:05A7
            TabIndex        =   35
            Top             =   3240
            Width           =   855
         End
         Begin Frame Frame2 
            BackColor       =   &H00C0C0C0&
            Caption         =   "Auto Build Goals"
            Height          =   3255
            Left            =   120
            TabIndex        =   18
            Top             =   600
            Width           =   3375
            Begin silgEdit numMine 
               BackColor       =   &H00000000&
               FontBold        =   -1
               FontItalic      =   0
               FontName        =   "MS Sans Serif"
               FontSize        =   12
               FontStrikethru  =   0
               FontUnderline   =   0
               ForeColor       =   &H0000FFFF&
               Height          =   350
               Justification   =   AUTO.FRX:07B1
               Left            =   2160
               TabIndex        =   24
               Text            =   " 100"
               Top             =   360
               Width           =   615
            End
            Begin silgEdit numFactory 
               BackColor       =   &H00000000&
               FontBold        =   -1
               FontItalic      =   0
               FontName        =   "MS Sans Serif"
               FontSize        =   12
               FontStrikethru  =   0
               FontUnderline   =   0
               ForeColor       =   &H0000FFFF&
               Height          =   350
               Justification   =   AUTO.FRX:07F7
               Left            =   2160
               TabIndex        =   25
               Text            =   " 100"
               Top             =   840
               Width           =   615
            End
            Begin silgEdit numDefense 
               BackColor       =   &H00000000&
               FontBold        =   -1
               FontItalic      =   0
               FontName        =   "MS Sans Serif"
               FontSize        =   12
               FontStrikethru  =   0
               FontUnderline   =   0
               ForeColor       =   &H0000FFFF&
               Height          =   350
               Justification   =   AUTO.FRX:083D
               Left            =   2160
               TabIndex        =   26
               Text            =   " 20"
               Top             =   1320
               Width           =   615
            End
            Begin CommandButton cmdSetZero 
               Caption         =   "Set zero values to above"
               Height          =   495
               Left            =   240
               TabIndex        =   23
               Top             =   1920
               Width           =   2895
            End
            Begin CommandButton cmdSetALL 
               Caption         =   "Set ALL to above values"
               Height          =   495
               Left            =   240
               TabIndex        =   22
               Top             =   2520
               Width           =   2895
            End
            Begin Label Label4 
               BackColor       =   &H00C0FFC0&
               Caption         =   "Defense:"
               FontBold        =   -1
               FontItalic      =   0
               FontName        =   "MS Sans Serif"
               FontSize        =   9.75
               FontStrikethru  =   0
               FontUnderline   =   0
               Height          =   255
               Left            =   240
               TabIndex        =   21
               Top             =   1320
               Width           =   1695
            End
            Begin Label Label3 
               BackColor       =   &H00C0FFC0&
               Caption         =   "Factories:"
               FontBold        =   -1
               FontItalic      =   0
               FontName        =   "MS Sans Serif"
               FontSize        =   9.75
               FontStrikethru  =   0
               FontUnderline   =   0
               Height          =   255
               Left            =   240
               TabIndex        =   20
               Top             =   840
               Width           =   1695
            End
            Begin Label Label2 
               BackColor       =   &H00C0FFC0&
               Caption         =   "Mines:"
               FontBold        =   -1
               FontItalic      =   0
               FontName        =   "MS Sans Serif"
               FontSize        =   9.75
               FontStrikethru  =   0
               FontUnderline   =   0
               Height          =   255
               Left            =   240
               TabIndex        =   19
               Top             =   360
               Width           =   1695
            End
         End
         Begin Frame Frame1 
            BackColor       =   &H00C0C0C0&
            Caption         =   "Auto Sell Supplies"
            Height          =   1455
            Left            =   3720
            TabIndex        =   15
            Top             =   600
            Width           =   2175
            Begin CommandButton cmdAutoSellON 
               Caption         =   "Turn ON all"
               Height          =   495
               Left            =   120
               TabIndex        =   17
               Top             =   240
               Width           =   1935
            End
            Begin CommandButton cmdAutoSellOFF 
               Caption         =   "Turn OFF all"
               Height          =   495
               Left            =   120
               TabIndex        =   16
               Top             =   840
               Width           =   1935
            End
         End
         Begin Label Label1 
            Alignment       =   2
            BackStyle       =   0
            Caption         =   "Set Auto Build Values For Planet Side Structure Building"
            Height          =   375
            Left            =   120
            TabIndex        =   14
            Top             =   120
            Width           =   5775
         End
      End
      Begin SSPanel Panel3D1 
         Height          =   4110
         Index           =   2
         Left            =   -19395
         TabIndex        =   1
         Top             =   315
         Width           =   6075
         Begin SSCheck chkDefense 
            Caption         =   "Defense Outposts"
            ForeColor       =   &H00000000&
            Height          =   255
            Left            =   1080
            TabIndex        =   41
            Top             =   1680
            Value           =   -1
            Width           =   1935
         End
         Begin SSCheck chkFactory 
            Caption         =   "Factories"
            ForeColor       =   &H00000000&
            Height          =   255
            Left            =   1080
            TabIndex        =   40
            Top             =   1320
            Value           =   -1
            Width           =   1215
         End
         Begin SSCheck chkMine 
            Caption         =   "Mines"
            ForeColor       =   &H00000000&
            Height          =   255
            Left            =   1080
            TabIndex        =   39
            Top             =   960
            Value           =   -1
            Width           =   975
         End
         Begin sivbLB lblAuto 
            Alignment       =   0
            BackColor       =   &H00000000&
            BackgroundStyle =   1
            BorderEffect    =   2
            BorderStyle     =   1
            FontBold        =   -1
            FontItalic      =   0
            FontName        =   "Times New Roman"
            FontSize        =   9.75
            FontStrikethru  =   0
            FontUnderline   =   0
            ForeColor       =   &H0000FF00&
            Height          =   255
            LabelStyle      =   0
            Left            =   480
            TabIndex        =   4
            Top             =   2040
            Width           =   5295
            WordWrap        =   0
         End
         Begin CommandButton cmdStart 
            Caption         =   "&Start"
            FontBold        =   -1
            FontItalic      =   0
            FontName        =   "Times New Roman"
            FontSize        =   9.75
            FontStrikethru  =   0
            FontUnderline   =   0
            Height          =   615
            Left            =   4200
            TabIndex        =   13
            Top             =   1080
            Width           =   1455
         End
         Begin SSCheck chkShip 
            Caption         =   "Auto Ship &Waypoints and  Ship Tasks"
            FontBold        =   -1
            FontItalic      =   0
            FontName        =   "Times New Roman"
            FontSize        =   9.75
            FontStrikethru  =   0
            FontUnderline   =   0
            ForeColor       =   &H00000000&
            Height          =   255
            Left            =   480
            TabIndex        =   12
            Top             =   360
            Value           =   -1
            Width           =   3495
         End
         Begin SSCheck chkPlanet 
            Caption         =   "Auto Planet Structure &Building"
            FontBold        =   -1
            FontItalic      =   0
            FontName        =   "Times New Roman"
            FontSize        =   9.75
            FontStrikethru  =   0
            FontUnderline   =   0
            ForeColor       =   &H00000000&
            Height          =   255
            Left            =   480
            TabIndex        =   11
            Top             =   720
            Value           =   -1
            Width           =   3375
         End
         Begin Gauge gag 
            Autosize        =   -1
            BackColor       =   &H00800000&
            ForeColor       =   &H0000FF00&
            Height          =   255
            InnerBottom     =   5
            InnerLeft       =   5
            InnerRight      =   5
            InnerTop        =   5
            Left            =   0
            Max             =   500
            NeedleWidth     =   3
            Picture         =   AUTO.FRX:0883
            TabIndex        =   10
            Top             =   0
            Visible         =   0
            Width           =   6135
         End
         Begin CommandButton cmdPFcode 
            Caption         =   "Global Planet Friendly &Code Change"
            FontBold        =   -1
            FontItalic      =   0
            FontName        =   "Times New Roman"
            FontSize        =   9.75
            FontStrikethru  =   0
            FontUnderline   =   0
            Height          =   375
            Left            =   480
            TabIndex        =   9
            Top             =   2400
            Width           =   3855
         End
         Begin CommandButton cmdSFcode 
            Caption         =   "Global Ship &Friendly Code Change"
            FontBold        =   -1
            FontItalic      =   0
            FontName        =   "Times New Roman"
            FontSize        =   9.75
            FontStrikethru  =   0
            FontUnderline   =   0
            Height          =   375
            Left            =   480
            TabIndex        =   8
            Top             =   2880
            Width           =   3855
         End
         Begin SSCommand cmdClose 
            BevelWidth      =   3
            Height          =   615
            Index           =   0
            Left            =   4800
            Picture         =   AUTO.FRX:0887
            TabIndex        =   7
            Top             =   2520
            Width           =   855
         End
         Begin SSCheck chkEXS 
            Caption         =   "Exclude all ships / planets with special friendly codes"
            ForeColor       =   &H00000000&
            Height          =   255
            Left            =   480
            TabIndex        =   6
            Top             =   3360
            Value           =   -1
            Width           =   5175
         End
         Begin SSCheck chkEXN 
            Caption         =   "Exclude all ships with numerical friendly codes"
            ForeColor       =   &H00000000&
            Height          =   255
            Left            =   480
            TabIndex        =   5
            Top             =   3720
            Value           =   -1
            Width           =   5055
         End
      End
   End
End
' --------------------------------------------------------------------------
' AUTO.FRM - Automated planet building, taxation, and ship task controller
' --------------------------------------------------------------------------
DefInt A-Z
Sub chkPlanet_Click (Value As Integer)
   If Value = True Then
      chkMine.Enabled = True
      chkFactory.Enabled = True
      chkDefense.Enabled = True
   Else
      chkMine.Enabled = False
      chkFactory.Enabled = False
      chkDefense.Enabled = False
   End If
End Sub

Sub cmdAutoSellOFF_Click ()
   DoAutoBuildPl 1
End Sub

Sub cmdAutoSellON_Click ()
   DoAutoBuildPl 0
End Sub

Sub cmdClose_Click (Index As Integer)
   If Stat(7) = 1 Then gi1D92 = 1
   Unload frmAuto
End Sub

Sub cmdColonists_Click ()
   FillAutoT 0
End Sub

Sub cmdNatives_Click ()
   FillAutoT 1
End Sub

Sub cmdPFcode_Click ()
   HasAuto
End Sub

Sub cmdSetALL_Click ()
   DoAutoBuildPl 3
End Sub

Sub cmdSetZero_Click ()
   DoAutoBuildPl 2
End Sub

Sub cmdSFcode_Click ()
   JobAuto
End Sub

Sub cmdStart_Click ()
   gag.Visible = True
   If chkShip.Value = True Then
      EvalAutoCl
   End If
   If chkPlanet.Value = True Then
      DoAutoTaxPln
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
      cmdClose(0) = True
   End If
End Sub

Sub Form_KeyPress (KeyAscii As Integer)
   sText1$ = LCase(Chr$(KeyAscii))
   Select Case sText1$
      Case "w"
         chkShip.Value = Not (chkShip.Value)
      Case "b"
         chkPlanet.Value = Not (chkPlanet.Value)
      Case "g"
         cmdClose(0) = True
      Case "c"
         cmdPFcode = True
      Case "f"
         cmdSFcode = True
      Case "s"
         cmdStart = True
   End Select
End Sub

Sub Form_Unload (Cancel As Integer)
   Set frmAuto = Nothing
End Sub

Sub lblAuto_Change ()
   Sig 16
End Sub

Sub optGreat_Click (Value As Integer)
   If Value = True Then
      lblThan.Caption = "If happy points greater than:"
   End If
End Sub

Sub optLess_Click (Value As Integer)
   If Value = True Then
      lblThan.Caption = "If happy points less than:"
   End If
End Sub

' Sub DoAutoBuildPl - Do Auto Build Pl
Sub DoAutoBuildPl (pArgI03 As Integer)
   Sig 3
   frmAuto.Enabled = False
    Dim u50 As Long
    Dim lValu1 As Long
    Dim lValu2 As Long
    Dim lValu3 As Long
   If Stat(1) = 1 Then frmPlanet.cmdClose = True
   If Stat(4) = 1 Then frmPTrans.cmdClose = True
   If Stat(6) = 1 Then frmSbase.cmdClose = True
   If Stat(9) = 1 Then frmSurvey.cmdClose = True
   If Stat(12) = 1 Then frmMDetect.cmdClose = True
   If giGa111A > 0 Then
      If giGa1102(giGa111A) > 0 Then
         XLoadBaseD giGa1102(giGa111A)
         UpdPlanData2 giGa111A
         If giGa1146(giGa111A) > 0 Then
            gsG1B02 = " Grey 39"
            WarnBase giGa1146(giGa111A)
         End If
      End If
      iValu1 = giGa111A
   End If
   lValu1 = numMine.Value
   lValu2 = numFactory.Value
   lValu3 = numDefense.Value
   If lValu1 < 0 Then lValu1 = 0
   If lValu2 < 0 Then lValu2 = 0
   If lValu3 < 0 Then lValu3 = 0
   If lValu1 > 1000 Then lValu1 = 1000
   If lValu2 > 1000 Then lValu2 = 1000
   If lValu3 > 1000 Then lValu3 = 1000
   For iValu2 = 1 To 500
      If giGa1078(iValu2) = gi10EA Then
         If giGa1102(iValu2) > 0 Then
            PrefDumpData iValu2
            Select Case pArgI03
               Case 0
                  guGaF68.Auto = 1
               Case 1
                  guGaF68.Auto = 0
               Case 2
                  If guGaF68.Mine = 0 Then
                     guGaF68.Mine = lValu1
                  End If
                  If guGaF68.Factory = 0 Then
                     guGaF68.Factory = lValu2
                  End If
                  If guGaF68.Defense = 0 Then
                     guGaF68.Defense = lValu3
                  End If
               Case 3
                  guGaF68.Mine = lValu1
                  guGaF68.Factory = lValu2
                  guGaF68.Defense = lValu3
            End Select
            UpdPlanData2 iValu2
         End If
      End If
   Next iValu2
   If iValu1 > 0 Then
      giGa111A = iValu1
      If giGa1102(giGa111A) > 0 Then
         ReadShipDt giGa1102(giGa111A)
         PrefDumpData giGa111A
         If giGa1146(giGa111A) > 0 Then
            PrepRace giGa1146(giGa111A)
         End If
      End If
   End If
   frmAuto.Enabled = True
End Sub

' Sub DoAutoTaxPln - Do Auto Tax Pln
Sub DoAutoTaxPln ()









   If Stat(1) = 1 Then frmPlanet.cmdClose = True
   If Stat(4) = 1 Then frmPTrans.cmdClose = True
   If Stat(6) = 1 Then frmSbase.cmdClose = True
   If Stat(9) = 1 Then frmSurvey.cmdClose = True
   If Stat(12) = 1 Then frmMDetect.cmdClose = True
   If giGa111A > 0 Then
      If giGa1102(giGa111A) > 0 Then
         XLoadBaseD giGa1102(giGa111A)
         UpdPlanData2 giGa111A
         If giGa1146(giGa111A) > 0 Then
            gsG1B02 = " Blue 39"
            WarnBase giGa1146(giGa111A)
         End If
      End If
    Dim lValu1 As Long
      iValu1 = giGa111A
   End If
   If chkMine.Value = True Then iValu2 = 1
   If chkFactory.Value = True Then iValu3 = 1
   If chkDefense.Value = True Then iValu4 = 1
   For iValu5 = 1 To 500
      gag.Value = iValu5
      If giGa1078(iValu5) = gi10EA Then
         If giGa1102(iValu5) > 0 Then
            giGa111A = iValu5
            ReadShipDt giGa1102(giGa111A)
            PrefDumpData iValu5
            sText1$ = "Auto Build Planet: (" + Str$(iValu5) + " ) " + SClip(iValu5)
            lValu1 = Plan1.Clan
            If lValu1 <= 200 Then
               iValu6 = lValu1
            Else
               iValu6 = 200 + Sqr(lValu1 - 200)
            End If
            iValu7 = iValu6
            If lValu1 <= 100 Then
               iValu6 = lValu1
            Else
               iValu6 = 100 + Sqr(lValu1 - 100)
            End If
            iValu8 = iValu6
            If lValu1 <= 50 Then
               iValu6 = lValu1
            Else
               iValu6 = 50 + Sqr(lValu1 - 50)
            End If
            iValu9 = iValu6
            If iValu3 = 1 Then
               If guGaF68.Factory > Plan1.Factories Then
                  lblAuto.Caption = sText1$ + " Factories"
                  lblAuto.Refresh
                  iValu10 = 0
                  While iValu10 = 0
                     If Plan1.Money < 3 And guGaF68.Auto = 1 Then
                        iValu11 = 3 - Plan1.Money
                        If Plan1.Supp > iValu11 Then
                           Plan1.Supp = Plan1.Supp - iValu11
                           Plan1.Money = Plan1.Money + iValu11
                        End If
                     End If
                     If Plan1.Money >= 3 And Plan1.Supp > 0 Then
                        If Plan1.Factories >= iValu8 Then
                           iValu10 = 1
                        Else
                           Plan1.Factories = Plan1.Factories + 1
                           Plan1.Supp = Plan1.Supp - 1
                           Plan1.Money = Plan1.Money - 3
                        End If
                     Else
                        iValu10 = 1
                     End If
                     If guGaF68.Factory <= Plan1.Factories Then iValu10 = 1
                  Wend
               End If
            End If
            If iValu2 = 1 Then
               If guGaF68.Mine > Plan1.Mines Then
                  lblAuto.Caption = sText1$ + " Mines"
                  lblAuto.Refresh
                  iValu10 = 0
                  While iValu10 = 0
                     If Plan1.Money < 4 And guGaF68.Auto = 1 Then
                        iValu11 = 4 - Plan1.Money
                        If Plan1.Supp > iValu11 Then
                           Plan1.Supp = Plan1.Supp - iValu11
                           Plan1.Money = Plan1.Money + iValu11
                        End If
                     End If
                     If Plan1.Money >= 4 And Plan1.Supp > 0 Then
                        If Plan1.Mines >= iValu7 Then
                           iValu10 = 1
                        Else
                           Plan1.Mines = Plan1.Mines + 1
                           Plan1.Supp = Plan1.Supp - 1
                           Plan1.Money = Plan1.Money - 4
                        End If
                     Else
                        iValu10 = 1
                     End If
                     If guGaF68.Mine <= Plan1.Mines Then iValu10 = 1
                  Wend
               End If
            End If
            If iValu4 = 1 Then
               If guGaF68.Defense > Plan1.Def Then
                  lblAuto.Caption = sText1$ + " Defense"
                  lblAuto.Refresh
                  iValu10 = 0
                  While iValu10 = 0
                     If Plan1.Money < 10 And guGaF68.Auto = 1 Then
                        iValu11 = 10 - Plan1.Money
                        If Plan1.Supp > iValu11 Then
                           Plan1.Supp = Plan1.Supp - iValu11
                           Plan1.Money = Plan1.Money + iValu11
                        End If
                     End If
                     If Plan1.Money >= 10 And Plan1.Supp > 0 Then
                        If Plan1.Def >= iValu9 Then
                           iValu10 = 1
                        Else
                           Plan1.Def = Plan1.Def + 1
                           Plan1.Supp = Plan1.Supp - 1
                           Plan1.Money = Plan1.Money - 10
                        End If
                     Else
                        iValu10 = 1
                     End If
                     If guGaF68.Defense <= Plan1.Def Then iValu10 = 1
                  Wend
               End If
            End If
            XLoadBaseD giGa1102(giGa111A)
         End If
      End If
   Next iValu5
   gag.Value = 0
   If iValu1 > 0 Then
      giGa111A = iValu1
      If giGa1102(giGa111A) > 0 Then
         ReadShipDt giGa1102(giGa111A)
         PrefDumpData giGa111A
         If giGa1146(giGa111A) > 0 Then
            PrepRace giGa1146(giGa111A)
         End If
      End If
   End If
End Sub

' Sub EvalAutoCl - Eval Auto Cl
Sub EvalAutoCl ()




   If Stat(1) = 1 Then frmPlanet.cmdClose = True
   If Stat(4) = 1 Then frmPTrans.cmdClose = True
   If Stat(5) = 1 Then frmShip.cmdClose = True
   If Stat(6) = 1 Then frmSbase.cmdClose = True
   If Stat(9) = 1 Then frmSurvey.cmdClose = True
   If Stat(12) = 1 Then frmMDetect.cmdClose = True
    Dim uRec1 As AutoTaskType
   iValu1 = giGa1118
   If iValu1 > 0 Then
      If giGa10EC(iValu1) > 0 Then
         ErrGhost giGa10EC(iValu1)
         UpdSbaseDat2 iValu1
      End If
   End If
   If giGa111A > 0 Then
      If giGa1102(giGa111A) > 0 Then
         iValu2 = giGa111A
         XLoadBaseD giGa1102(giGa111A)
         If giGa1146(giGa111A) > 0 Then
              gsG1B02 = " Blue 40"
              WarnBase giGa1146(giGa111A)
         End If
      End If
   End If
   For iValu3 = 1 To 500
      gag.Value = iValu3
      If giGa10BE(iValu3) = gi10EA Then
         If giGa10EC(iValu3) > 0 Then
            PrefReadData iValu3
            iValu4 = 0
L_1138:
            iValu5 = 0
            For iValu6 = 6 To 1 Step -1
               If guF72.Used(iValu6) = 1 Then iValu5 = iValu6
            Next iValu6
            If iValu5 > 0 Then
               giGa1118 = iValu3
               ReadSurf giGa10EC(iValu3)
               guGaE80 = gu11A6(guDA4.Hull)
               sText1$ = Str$(iValu3) + " " + Trim(guDA4.Nm) + " "
               lblAuto.Caption = sText1$
               lblAuto.Refresh
               iValu7 = 0
               If guF72.Used(iValu5) = 1 Then
                  If guF72.XPos(iValu5) = guDA4.XPosn Then
                     If guF72.YPos(iValu5) = guDA4.YPosn Then
                        iValu7 = 1
                        GoSub L_1a7e
                        GoSub L_1594
                        If guF72.Repeat(iValu5) = 0 Then
                           GoSub L_18a8
                        Else
                           GoSub L_1672
                        End If
                        UpdSbaseDat2 giGa1118
                     End If
                  End If
               End If
               If iValu7 = 0 Then
                  iValu8 = guF72.XPos(iValu5) - guDA4.XPosn
                  iValu9 = guF72.YPos(iValu5) - guDA4.YPosn
                  If Abs(iValu8) > 250 Or Abs(iValu9) > 250 Then
                     If Abs(iValu8) > Abs(iValu9) Then
                        fValu1! = Abs(iValu8 / 250)
                     Else
                        fValu1! = Abs(iValu9 / 250)
                     End If
                     fValu2! = iValu8
                     fValu3! = iValu9
                     iValu8 = fValu2! / fValu1!
                     iValu9 = fValu3! / fValu1!
                     lblAuto.Caption = sText1$ + "Setting Auto Waypoint"
                  End If
                  guDA4.XDis = iValu8
                  guDA4.YDis = iValu9
                  giG134E(iValu3) = iValu8
                  giG1364(iValu3) = iValu9
               End If
               ErrGhost giGa10EC(iValu3)
               UpdSbaseDat2 iValu3
               iValu4 = iValu4 + 1
               If iValu4 < 6 And iValu7 = 1 Then GoTo L_1138:
            End If
         End If
      End If
   Next iValu3
   If iValu1 > 0 Then
      If giGa10EC(iValu1) > 0 Then
         ReadSurf giGa10EC(iValu1)
         giGa1118 = iValu1
         PrefReadData giGa1118
         guGaE80 = gu11A6(guDA4.Hull)
      End If
   End If
   If iValu2 > 0 Then
      If giGa1102(iValu2) > 0 Then
         giGa111A = iValu2
         ReadShipDt giGa1102(iValu2)
         PrefDumpData giGa111A
         If giGa1146(giGa111A) > 0 Then
            PrepRace giGa1146(giGa111A)
         End If
      End If
   End If
Exit Sub

L_1594:
   If guF72.Mission(iValu5) > 0 Then
      guDA4.Mission = guF72.Mission(iValu5)
      iValu10 = guF72.AuxMission(iValu5)
      Select Case guDA4.Mission
         Case 7
            guDA4.Tow = iValu10
         Case 8
            guDA4.Intercp = iValu10
      End Select
      If Trim$(guF72.FCode(iValu5)) <> "" Then guDA4.FCode = guF72.FCode(iValu5)
    End If
Return

L_1672:
  uRec1 = guF72
  If iValu5 < 6 Then
     For iValu6 = iValu5 To 5
        guF72.Used(iValu6) = guF72.Used(iValu6 + 1)
        guF72.XPos(iValu6) = guF72.XPos(iValu6 + 1)
        guF72.YPos(iValu6) = guF72.YPos(iValu6 + 1)
        guF72.Mission(iValu6) = guF72.Mission(iValu6 + 1)
        guF72.AuxMission(iValu6) = guF72.AuxMission(iValu6 + 1)
        guF72.FCode(iValu6) = guF72.FCode(iValu6 + 1)
        guF72.Warp(iValu6) = guF72.Warp(iValu6 + 1)
        guF72.Repeat(iValu6) = guF72.Repeat(iValu6 + 1)
     Next iValu6
  End If
  guF72.Used(6) = uRec1.Used(iValu5)
  guF72.XPos(6) = uRec1.XPos(iValu5)
  guF72.YPos(6) = uRec1.YPos(iValu5)
  guF72.Mission(6) = uRec1.Mission(iValu5)
  guF72.AuxMission(6) = uRec1.AuxMission(iValu5)
  guF72.FCode(6) = uRec1.FCode(iValu5)
  guF72.Warp(6) = uRec1.Warp(iValu5)
  guF72.Repeat(6) = uRec1.Repeat(iValu5)
Return

L_18a8:
  If iValu5 < 6 Then
     For iValu6 = iValu5 To 5
        guF72.Used(iValu6) = guF72.Used(iValu6 + 1)
        guF72.XPos(iValu6) = guF72.XPos(iValu6 + 1)
        guF72.YPos(iValu6) = guF72.YPos(iValu6 + 1)
        guF72.Mission(iValu6) = guF72.Mission(iValu6 + 1)
        guF72.AuxMission(iValu6) = guF72.AuxMission(iValu6 + 1)
        guF72.FCode(iValu6) = guF72.FCode(iValu6 + 1)
        guF72.Warp(iValu6) = guF72.Warp(iValu6 + 1)
        guF72.Repeat(iValu6) = guF72.Repeat(iValu6 + 1)
     Next iValu6
  End If
  guF72.Used(6) = 0
  guF72.XPos(6) = 0
  guF72.YPos(6) = 0
  guF72.Mission(6) = 0
  guF72.AuxMission(6) = 0
  guF72.FCode(6) = "   "
  guF72.Warp(6) = 0
  guF72.Repeat(6) = 0
Return

L_1a7e:
   iValu11 = 0
   iVal12 = 0
   If guF72.Warp(iValu5) > 0 And guF72.Warp(iValu5) <= 12 Then
      ReadTask guF72.Warp(iValu5)
   Else
      Return
   End If
   For iValu6 = 1 To 500
      If guDA4.XPosn = giGa104C(iValu6) Then
         If guDA4.YPosn = giGa1062(iValu6) Then
            iValu11 = iValu6
            Exit For
         End If
      End If
   Next iValu6
   If iValu11 > 0 Then
      lblAuto.Caption = sText1$ + "Task: " + guFDA.Nm
      lblAuto.Refresh
      Ans = -13
      EchoXfersC
      Ans = 0
      If giGa1102(iValu11) > 0 And giGa1078(iValu11) = gi10EA Then
         giGa111A = iValu11
         ReadShipDt giGa1102(giGa111A)
         If giGa1146(giGa111A) > 0 Then
            PrepRace giGa1146(giGa111A)
            iVal12 = iValu11
         Else
            iVal12 = 0
         End If
         iVal13 = guFDA.CTaxFlag
         If iVal13 < 0 Then
            iVal13 = Abs(iVal13)
            If iVal13 > guDA4.Neut Then iVal13 = guDA4.Neut
            guDA4.Neut = guDA4.Neut - iVal13
            Plan1.Neut = Plan1.Neut + iVal13
         End If
         iVal13 = guFDA.CTaxMode
         If iVal13 < 0 Then
            iVal13 = Abs(iVal13)
            If iVal13 > guDA4.Dura Then iVal13 = guDA4.Dura
            guDA4.Dura = guDA4.Dura - iVal13
            Plan1.Dura = Plan1.Dura + iVal13
         End If
         iVal13 = guFDA.CTaxVal1
         If iVal13 < 0 Then
            iVal13 = Abs(iVal13)
            If iVal13 > guDA4.Trit Then iVal13 = guDA4.Trit
            guDA4.Trit = guDA4.Trit - iVal13
            Plan1.Trit = Plan1.Trit + iVal13
         End If
         iVal13 = guFDA.CTaxVal2
         If iVal13 < 0 Then
            iVal13 = Abs(iVal13)
            If iVal13 > guDA4.Moly Then iVal13 = guDA4.Moly
            guDA4.Moly = guDA4.Moly - iVal13
            Plan1.Moly = Plan1.Moly + iVal13
         End If
         iVal13 = guFDA.NTaxFlag
         If iVal13 < 0 Then
            iVal13 = Abs(iVal13)
            If iVal13 > guDA4.Supp Then iVal13 = guDA4.Supp
            guDA4.Supp = guDA4.Supp - iVal13
            Plan1.Supp = Plan1.Supp + iVal13
         End If
         iVal13 = guFDA.NTaxMode
         If iVal13 < 0 Then
            iVal13 = Abs(iVal13)
            If iVal13 > guDA4.Col Then iVal13 = guDA4.Col
            guDA4.Col = guDA4.Col - iVal13
            Plan1.Clan = Plan1.Clan + iVal13
         End If
         iVal13 = guFDA.NTaxVal1A
         If iVal13 < 0 Then
            iVal13 = Abs(iVal13)
            If iVal13 > guDA4.Cash Then iVal13 = guDA4.Cash
            guDA4.Cash = guDA4.Cash - iVal13
            Plan1.Money = Plan1.Money + iVal13
         End If
         If iVal12 > 0 Then
            iVal13 = guFDA.NTaxVal2
            If iVal13 < 0 Then
               iVal13 = Abs(iVal13)
               If iVal13 > guDA4.Tube Then iVal13 = guDA4.Tube
               If guGaE80.Bays > 0 Then
                  iVal14 = 60 - Base1.Fightr
                  If iVal13 > iVal14 Then iVal13 = iVal14
                  guDA4.Tube = guDA4.Tube - iVal13
                  Base1.Fightr = Base1.Fightr + iVal13
               Else
                  iValu6 = guDA4.Torp
                  If guDA4.TorpNo = 0 Then iValu6 = 0
                  If iValu6 > 0 And iValu6 < 11 Then
                     guDA4.Tube = guDA4.Tube - iVal13
                     Base1.TorpStored(iValu6) = Base1.TorpStored(iValu6) + iVal13
                  End If
               End If
            End If
         End If
         iVal13 = guFDA.CTaxFlag
         If iVal13 > 0 Then
            iVal15 = guGaE80.Neut - guDA4.Neut
            If iVal13 > iVal15 Then iVal13 = iVal15
            If iVal13 > Plan1.Neut Then iVal13 = Plan1.Neut
            guDA4.Neut = guDA4.Neut + iVal13
            Plan1.Neut = Plan1.Neut - iVal13
         End If
         iVal13 = guFDA.CTaxMode
         If iVal13 > 0 Then
            iVal15 = CargoRoom()
            If iVal13 > iVal15 Then iVal13 = iVal15
            If iVal13 > Plan1.Dura Then iVal13 = Plan1.Dura
            guDA4.Dura = guDA4.Dura + iVal13
            Plan1.Dura = Plan1.Dura - iVal13
         End If
         iVal13 = guFDA.CTaxVal1
         If iVal13 > 0 Then
            iVal15 = CargoRoom()
            If iVal13 > iVal15 Then iVal13 = iVal15
            If iVal13 > Plan1.Trit Then iVal13 = Plan1.Trit
            guDA4.Trit = guDA4.Trit + iVal13
            Plan1.Trit = Plan1.Trit - iVal13
         End If
         iVal13 = guFDA.CTaxVal2
         If iVal13 > 0 Then
            iVal15 = CargoRoom()
            If iVal13 > iVal15 Then iVal13 = iVal15
            If iVal13 > Plan1.Moly Then iVal13 = Plan1.Moly
            guDA4.Moly = guDA4.Moly + iVal13
            Plan1.Moly = Plan1.Moly - iVal13
         End If
         iVal13 = guFDA.NTaxFlag
         If iVal13 > 0 Then
            iVal15 = CargoRoom()
            If iVal13 > iVal15 Then iVal13 = iVal15
            If iVal13 > Plan1.Supp Then iVal13 = Plan1.Supp
            guDA4.Supp = guDA4.Supp + iVal13
            Plan1.Supp = Plan1.Supp - iVal13
         End If
         iVal13 = guFDA.NTaxMode
         If iVal13 > 0 Then
            iVal15 = CargoRoom()
            If iVal13 > iVal15 Then iVal13 = iVal15
            If iVal13 > Plan1.Clan Then iVal13 = Plan1.Clan
            guDA4.Col = guDA4.Col + iVal13
            Plan1.Clan = Plan1.Clan - iVal13
         End If
         iVal13 = guFDA.NTaxVal1A
         If iVal13 > 0 Then
            iVal15 = 10000 - guDA4.Cash
            If iVal13 > iVal15 Then iVal13 = iVal15
            If iVal13 > Plan1.Money Then iVal13 = Plan1.Money
            guDA4.Cash = guDA4.Cash + iVal13
            Plan1.Money = Plan1.Money - iVal13
         End If
         If iVal12 > 0 Then
            iVal13 = guFDA.NTaxVal2
            If iVal13 > 0 Then
               iVal15 = CargoRoom()
               If iVal13 > iVal15 Then iVal13 = iVal15
               If guGaE80.Bays > 0 Then
                  iVal14 = Base1.Fightr
                  If iVal13 > iVal14 Then iVal13 = iVal14
                  guDA4.Tube = guDA4.Tube + iVal13
                  Base1.Fightr = Base1.Fightr - iVal13
               Else
                  iValu6 = guDA4.Torp
                  If guDA4.TorpNo = 0 Then iValu6 = 0
                  If iValu6 > 0 And iValu6 < 11 Then
                     If iVal13 > Base1.TorpStored(iValu6) Then iVal13 = Base1.TorpStored(iValu6)
                     guDA4.Tube = guDA4.Tube + iVal13
                     Base1.TorpStored(iValu6) = Base1.TorpStored(iValu6) - iVal13
                  End If
               End If
            End If
         End If
         XLoadBaseD giGa1102(giGa111A)
         If iVal12 > 0 Then
            gsG1B02 = " Blue 41"
            WarnBase giGa1146(giGa111A)
         End If
      Else
         guDA4.UnloadID = iValu11
         iVal13 = guFDA.CTaxFlag
         If iVal13 < 0 Then
            iVal13 = Abs(iVal13)
         Else
            iVal13 = 0
         End If
         If iVal13 > 0 Then
            If iVal13 > guDA4.Neut Then iVal13 = guDA4.Neut
            guDA4.Neut = guDA4.Neut - iVal13
            guDA4.UNe = iVal13
         End If
         iVal13 = guFDA.CTaxMode
         If iVal13 < 0 Then
            iVal13 = Abs(iVal13)
         Else
            iVal13 = 0
         End If
         If iVal13 > 0 Then
            If iVal13 > guDA4.Dura Then iVal13 = guDA4.Dura
            guDA4.Dura = guDA4.Dura - iVal13
            guDA4.UDu = iVal13
         End If
         iVal13 = guFDA.CTaxVal1
         If iVal13 < 0 Then
            iVal13 = Abs(iVal13)
         Else
            iVal13 = 0
         End If
         If iVal13 > 0 Then
            If iVal13 > guDA4.Trit Then iVal13 = guDA4.Trit
            guDA4.Trit = guDA4.Trit - iVal13
            guDA4.UTr = iVal13
         End If
         iVal13 = guFDA.CTaxVal2
         If iVal13 < 0 Then
            iVal13 = Abs(iVal13)
         Else
            iVal13 = 0
         End If
         If iVal13 > 0 Then
            If iVal13 > guDA4.Moly Then iVal13 = guDA4.Moly
            guDA4.Moly = guDA4.Moly - iVal13
            guDA4.UMo = iVal13
         End If
         iVal13 = guFDA.NTaxMode
         If iVal13 < 0 Then
            iVal13 = Abs(iVal13)
         Else
            iVal13 = 0
         End If
         If iVal13 > 0 Then
            If iVal13 > guDA4.Col Then iVal13 = guDA4.Col
            guDA4.Col = guDA4.Col - iVal13
            guDA4.UClan = iVal13
         End If
         iVal13 = guFDA.NTaxFlag
         If iVal13 < 0 Then
            iVal13 = Abs(iVal13)
         Else
            iVal13 = 0
         End If
         If iVal13 > 0 Then
            If iVal13 > guDA4.Supp Then iVal13 = guDA4.Supp
            guDA4.Supp = guDA4.Supp - iVal13
            guDA4.USu = iVal13
         End If
      End If
   End If
Return
End Sub

' Sub FillAutoT - Fill Auto T
Sub FillAutoT (pArgI4 As Integer)
    Dim u13A As Long
    Dim lValu1 As Long
    Dim lValu2 As Long
   iValu1 = optGreat.Value
   frmAuto.Enabled = False
   Sig 4
   If Stat(1) = 1 Then frmPlanet.cmdClose = True
   If Stat(4) = 1 Then frmPTrans.cmdClose = True
   If Stat(6) = 1 Then frmSbase.cmdClose = True
   If Stat(9) = 1 Then frmSurvey.cmdClose = True
   If Stat(12) = 1 Then frmMDetect.cmdClose = True
   If giGa111A > 0 Then
      If giGa1102(giGa111A) > 0 Then
         XLoadBaseD giGa1102(giGa111A)
         UpdPlanData2 giGa111A
         If giGa1146(giGa111A) > 0 Then
            WarnBase giGa1146(giGa111A)
         End If
      End If
      iValu2 = giGa111A
   End If
   lValu1 = numHappy.Value
   If lValu1 > 100 Then lValu1 = 100
   If lValu1 < -300 Then lValu1 = -300
   lValu2 = numSet.Value
   If lValu2 > 100 Then lValu2 = 100
   If lValu2 < 0 Then lValu2 = 0
   For iValu3 = 1 To 500
      If giGa1078(iValu3) = gi10EA Then
         If giGa1102(iValu3) > 0 Then
            giGa111A = iValu3
            ReadShipDt giGa1102(giGa111A)
            If pArgI4 = 0 Then
               If iValu1 Then
                  If Plan1.HappinessC > lValu1 Then
                     Plan1.CTax = lValu2
                  End If
               Else
                  If Plan1.HappinessC < lValu1 Then
                     Plan1.CTax = lValu2
                  End If
               End If
            Else
               If Plan1.Native > 0 And Plan1.NatRace > 0 Then
                  If iValu1 Then
                     If Plan1.HappinessN > lValu1 Then
                        Plan1.NTax = lValu2
                     End If
                  Else
                     If Plan1.HappinessN < lValu1 Then
                        Plan1.NTax = lValu2
                     End If
                  End If
               End If
            End If
            XLoadBaseD giGa1102(giGa111A)
         End If
      End If
   Next iValu3
   If iValu2 > 0 Then
      giGa111A = iValu2
      If giGa1102(giGa111A) > 0 Then
         ReadShipDt giGa1102(giGa111A)
         PrefDumpData giGa111A
         If giGa1146(giGa111A) > 0 Then
            PrepRace giGa1146(giGa111A)
         End If
      End If
   End If
   frmAuto.Enabled = True
End Sub

' Sub HasAuto - Has Auto
Sub HasAuto ()

   frmFcode.Tag = "AutoX"
   Ans = 0
   frmFcode.Show 1
   If Ans = 13 Then Exit Sub
   sText1$ = Left$(Trim(MsgTxt) + "AAA", 3)
   If Stat(1) = 1 Then frmPlanet.cmdClose = True
   If Stat(4) = 1 Then frmPTrans.cmdClose = True
   If Stat(6) = 1 Then frmSbase.cmdClose = True
   If Stat(9) = 1 Then frmSurvey.cmdClose = True
   If Stat(12) = 1 Then frmMDetect.cmdClose = True
   If giGa111A > 0 Then
      If giGa1102(giGa111A) > 0 Then
         XLoadBaseD giGa1102(giGa111A)
         UpdPlanData2 giGa111A
      End If
      If giGa1146(giGa111A) > 0 Then
         gsG1B02 = " Blue 42"
         WarnBase giGa1146(giGa111A)
      End If
    Dim u18C As Long
      iValu1 = giGa111A
   End If
   iValu2 = chkEXS.Value
   For iValu3 = 1 To 500
      If giGa1078(iValu3) = gi10EA Then
         If giGa1102(iValu3) > 0 Then
            giGa111A = iValu3
            ReadShipDt giGa1102(giGa111A)
            If iValu2 Then
               sTex2$ = LCase$(Plan1.FCode)
               iValu4 = 0
               Select Case sTex2$
                  Case "con", "dmp", "nuk", "att"
                     iValu4 = 1
                  Case "bum", "noc"
                     iValu4 = 1
                  Case "rmt", "smf", "lmf", "msc", "lwf"
                     iValu4 = 1
                  Case "hud", "bbt", "def"
                     iValu4 = 1
                  Case "acc", "req", "isf", "rmt", "lmf", "smf", "msc"
                     iValu4 = 1
               End Select
               If Left$(sTex2$ + "  ", 2) = "mf" Then iValu4 = 1
               If Left$(sTex2$ + "  ", 2) = "tm" Then iValu4 = 1
               If Left$(sTex2$ + "  ", 2) = "mk" Then iValu4 = 1
               If Left$(sTex2$ + "  ", 2) = "pb" Then iValu4 = 1
            End If
            If iValu4 = 0 Then
               Plan1.FCode = sText1$
               XLoadBaseD giGa1102(giGa111A)
            End If
         End If
      End If
   Next iValu3
   If iValu1 > 0 Then
      giGa111A = iValu1
      If giGa1102(giGa111A) > 0 Then
         ReadShipDt giGa1102(giGa111A)
         PrefDumpData giGa111A
         If giGa1146(giGa111A) > 0 Then
            PrepRace giGa1146(giGa111A)
         End If
      End If
   End If
   MsgTxt = "AAA"
End Sub

' Sub JobAuto - Job Auto
Sub JobAuto ()




   If Stat(1) = 1 Then frmPlanet.cmdClose = True
   If Stat(4) = 1 Then frmPTrans.cmdClose = True
   If Stat(5) = 1 Then frmShip.cmdClose = True
   If Stat(6) = 1 Then frmSbase.cmdClose = True
   If Stat(9) = 1 Then frmSurvey.cmdClose = True
   If Stat(12) = 1 Then frmMDetect.cmdClose = True
   frmFcode.Tag = "AutoX"
   Ans = 0
   frmFcode.Show 1
   If Ans = 13 Then Exit Sub
   sText1$ = Left(Trim(MsgTxt) + "   ", 3)
   iValu1 = giGa1118
   If iValu1 > 0 Then
      If giGa10EC(iValu1) > 0 Then
         ErrGhost giGa10EC(iValu1)
         UpdSbaseDat2 iValu1
      End If
   End If
   iValu2 = chkEXS.Value
   iValu3 = chkEXN.Value
   For iValu4 = 1 To 500
      If giGa10BE(iValu4) = gi10EA Then
         If giGa10EC(iValu4) > 0 Then
            giGa1118 = iValu4
            ReadSurf giGa10EC(iValu4)
            sTex2$ = LCase$(guDA4.FCode)
            iValu5 = 0
            If iValu2 Then
               If Left$(sTex2$, 2) = "md" Then iValu5 = 1
               If Left$(sTex2$, 2) = "mi" Then iValu5 = 1
               If Left$(sTex2$, 2) = "gs" Then iValu5 = 1
               If Left$(sTex2$, 2) = "ia" Then iValu5 = 1
               If Left$(sTex2$, 2) = "ta" Then iValu5 = 1
               If Left$(sTex2$, 2) = "gq" Then iValu5 = 1
               If Left$(sTex2$, 2) = "!!" Then iValu5 = 1
               If Left$(sTex2$, 1) = "!" Then iValu5 = 1
               If Left$(sTex2$, 1) = "j" Then
                  If InStr("0123456789", Mid$(sTex2$, 2, 1)) > 0 Then
                     If InStr("0123456789", Mid$(sTex2$, 3, 1)) > 0 Then
                         iValu5 = 1
                     End If
                  End If
               End If
               Select Case LCase(sTex2$)
                  Case "mkt", "msc", "ald", "alt"
                     iValu5 = 1
                  Case "alm", "ntp", "hyp", "nbr"
                     iValu5 = 1
                  Case "bjg", "ajg", "rjg", "bdm"
                     iValu5 = 1
                  Case "bum", "btm", "btf", "btt"
                     iValu5 = 1
                  Case "lfm", "pop", "trg", "cln", "suk"
                     iValu5 = 1
                  Case "egg", "bac", "tcc", "stb", "rdv"
                     iValu5 = 1
               End Select
            End If
            If iValu3 Then
               If InStr("0123456789", Mid$(sTex2$, 2, 1)) > 0 Then
                  If InStr("0123456789", Mid$(sTex2$, 3, 1)) > 0 Then
                     If InStr("0123456789", Mid$(sTex2$, 1, 1)) > 0 Then
                        iValu5 = 1
                     End If
                  End If
               End If
            End If
            If iValu5 = 0 Then
               guDA4.FCode = sText1$
               ErrGhost giGa10EC(iValu4)
            End If
         End If
      End If
   Next iValu4
   If iValu1 > 0 Then
      If giGa10EC(iValu1) > 0 Then
         giGa1118 = iValu1
         ReadSurf giGa10EC(iValu1)
         PrefReadData iValu1
      End If
   End If
   MsgTxt = "AAA"
End Sub

