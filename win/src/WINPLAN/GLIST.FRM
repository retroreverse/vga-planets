VERSION 2.00
Begin Form frmGLIST 
   BackColor       =   &H00C0C0C0&
   BorderStyle     =   3
   Caption         =   "Game List  V3.52.007"
   ClientHeight    =   4920
   ClientLeft      =   4050
   ClientTop       =   1620
   ClientWidth     =   7560
   ControlBox      =   0
   Height          =   5325
   Icon            =   GLIST.FRX:0000
   KeyPreview      =   -1
   Left            =   3990
   LinkTopic       =   "Form1"
   MaxButton       =   0
   MinButton       =   0
   ScaleMode       =   3
   Top             =   1275
   Width           =   7680
   Begin CommandButton cmdScan 
      Caption         =   "Scan For New Files"
      Height          =   315
      Left            =   3600
      TabIndex        =   10
      Top             =   2880
      Width           =   3855
   End
   Begin sivbLB cmdGame 
      Alignment       =   1
      BackColor       =   &H00C0C0C0&
      BackgroundStyle =   1
      BorderEffect    =   1
      BorderStyle     =   1
      Caption         =   "Game 1"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Index           =   1
      LabelStyle      =   0
      Left            =   120
      TabIndex        =   25
      Top             =   120
      Width           =   1575
      WordWrap        =   0
   End
   Begin sivbLB cmdGame 
      Alignment       =   1
      BackColor       =   &H00C0C0C0&
      BackgroundStyle =   1
      BorderEffect    =   1
      BorderStyle     =   1
      Caption         =   "Game 2"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Index           =   2
      LabelStyle      =   0
      Left            =   120
      TabIndex        =   26
      Top             =   600
      Width           =   1575
      WordWrap        =   0
   End
   Begin sivbLB cmdGame 
      Alignment       =   1
      BackColor       =   &H00C0C0C0&
      BackgroundStyle =   1
      BorderEffect    =   1
      BorderStyle     =   1
      Caption         =   "Game 3"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Index           =   3
      LabelStyle      =   0
      Left            =   120
      TabIndex        =   27
      Top             =   1080
      Width           =   1575
      WordWrap        =   0
   End
   Begin sivbLB cmdGame 
      Alignment       =   1
      BackColor       =   &H00C0C0C0&
      BackgroundStyle =   1
      BorderEffect    =   1
      BorderStyle     =   1
      Caption         =   "Game 4"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Index           =   4
      LabelStyle      =   0
      Left            =   120
      TabIndex        =   28
      Top             =   1560
      Width           =   1575
      WordWrap        =   0
   End
   Begin sivbLB cmdGame 
      Alignment       =   1
      BackColor       =   &H00C0C0C0&
      BackgroundStyle =   1
      BorderEffect    =   1
      BorderStyle     =   1
      Caption         =   "Game 5"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Index           =   5
      LabelStyle      =   0
      Left            =   3960
      TabIndex        =   29
      Top             =   120
      Width           =   1575
      WordWrap        =   0
   End
   Begin sivbLB cmdGame 
      Alignment       =   1
      BackColor       =   &H00C0C0C0&
      BackgroundStyle =   1
      BorderEffect    =   1
      BorderStyle     =   1
      Caption         =   "Game 6"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Index           =   6
      LabelStyle      =   0
      Left            =   3960
      TabIndex        =   30
      Top             =   600
      Width           =   1575
      WordWrap        =   0
   End
   Begin sivbLB cmdGame 
      Alignment       =   1
      BackColor       =   &H00C0C0C0&
      BackgroundStyle =   1
      BorderEffect    =   1
      BorderStyle     =   1
      Caption         =   "Game 7"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Index           =   7
      LabelStyle      =   0
      Left            =   3960
      TabIndex        =   31
      Top             =   1080
      Width           =   1575
      WordWrap        =   0
   End
   Begin sivbLB cmdGame 
      Alignment       =   1
      BackColor       =   &H00C0C0C0&
      BackgroundStyle =   1
      BorderEffect    =   1
      BorderStyle     =   1
      Caption         =   "Game 8"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Index           =   8
      LabelStyle      =   0
      Left            =   3960
      TabIndex        =   32
      Top             =   1560
      Width           =   1575
      WordWrap        =   0
   End
   Begin sivbLB cmdTRN 
      Alignment       =   1
      BackColor       =   &H00C0C0C0&
      BackgroundStyle =   1
      BorderEffect    =   1
      BorderStyle     =   1
      Caption         =   "&TRN Upload Path"
      Height          =   255
      LabelStyle      =   0
      Left            =   120
      TabIndex        =   33
      Top             =   2520
      Width           =   2295
      WordWrap        =   0
   End
   Begin sivbLB cmdRST 
      Alignment       =   1
      BackColor       =   &H00C0C0C0&
      BackgroundStyle =   1
      BorderEffect    =   1
      BorderStyle     =   1
      Caption         =   "&RST Download Path"
      Height          =   255
      LabelStyle      =   0
      Left            =   120
      TabIndex        =   34
      Top             =   2160
      Width           =   2295
      WordWrap        =   0
   End
   Begin SSCommand cmdMatch 
      Height          =   615
      Left            =   7200
      Picture         =   GLIST.FRX:0004
      TabIndex        =   44
      Top             =   2160
      Width           =   375
   End
   Begin CommandButton cmdDel 
      Caption         =   "&Clear"
      Height          =   375
      Left            =   5640
      TabIndex        =   43
      Top             =   3960
      Visible         =   0
      Width           =   855
   End
   Begin CommandButton cmdHelp 
      Caption         =   "&Help"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Left            =   6600
      TabIndex        =   0
      Top             =   3960
      Width           =   855
   End
   Begin CommandButton cmdExit 
      Caption         =   "&EXIT"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Left            =   5640
      TabIndex        =   1
      Top             =   4440
      Width           =   1815
   End
   Begin CommandButton cmdUnpack 
      Caption         =   "&UNPACK   RST(s)"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Left            =   3600
      TabIndex        =   2
      Top             =   4440
      Width           =   1935
   End
   Begin CommandButton cmdPlay 
      Caption         =   "&Play Current"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Left            =   3600
      TabIndex        =   3
      Top             =   3960
      Width           =   1935
   End
   Begin TextBox txtGame 
      BackColor       =   &H00000000&
      ForeColor       =   &H0000FF00&
      Height          =   285
      Index           =   8
      Left            =   5640
      MaxLength       =   20
      TabIndex        =   4
      Text            =   "Game 8"
      Top             =   1680
      Width           =   1455
   End
   Begin TextBox txtGame 
      BackColor       =   &H00000000&
      ForeColor       =   &H0000FF00&
      Height          =   285
      Index           =   7
      Left            =   5640
      MaxLength       =   20
      TabIndex        =   5
      Text            =   "Game 7"
      Top             =   1200
      Width           =   1455
   End
   Begin TextBox txtGame 
      BackColor       =   &H00000000&
      ForeColor       =   &H0000FF00&
      Height          =   285
      Index           =   6
      Left            =   5640
      MaxLength       =   20
      TabIndex        =   6
      Text            =   "Game 6"
      Top             =   720
      Width           =   1455
   End
   Begin TextBox txtGame 
      BackColor       =   &H00000000&
      ForeColor       =   &H0000FF00&
      Height          =   285
      Index           =   5
      Left            =   5640
      MaxLength       =   20
      TabIndex        =   40
      Text            =   "Game 5"
      Top             =   240
      Width           =   1455
   End
   Begin TextBox txtGame 
      BackColor       =   &H00000000&
      ForeColor       =   &H0000FF00&
      Height          =   285
      Index           =   4
      Left            =   1800
      MaxLength       =   20
      TabIndex        =   39
      Text            =   "Game 4"
      Top             =   1680
      Width           =   1455
   End
   Begin TextBox txtGame 
      BackColor       =   &H00000000&
      ForeColor       =   &H0000FF00&
      Height          =   285
      Index           =   3
      Left            =   1800
      MaxLength       =   20
      TabIndex        =   38
      Text            =   "Game 3"
      Top             =   1200
      Width           =   1455
   End
   Begin TextBox txtGame 
      BackColor       =   &H00000000&
      ForeColor       =   &H0000FF00&
      Height          =   285
      Index           =   2
      Left            =   1800
      MaxLength       =   20
      TabIndex        =   37
      Text            =   "Game 2"
      Top             =   720
      Width           =   1455
   End
   Begin TextBox txtGame 
      BackColor       =   &H00000000&
      ForeColor       =   &H0000FF00&
      Height          =   285
      Index           =   1
      Left            =   1800
      MaxLength       =   20
      TabIndex        =   36
      Text            =   "Game 1"
      Top             =   240
      Width           =   1455
   End
   Begin SSPanel panRace 
      Height          =   1935
      Left            =   120
      TabIndex        =   12
      Top             =   2880
      Width           =   3255
      Begin SSCheck chkPlayer 
         Caption         =   "Player 11"
         Font3D          =   1
         Height          =   255
         Index           =   11
         Left            =   1680
         TabIndex        =   23
         Top             =   1320
         Width           =   1500
      End
      Begin SSCheck chkPlayer 
         Caption         =   "Player 6"
         Font3D          =   1
         Height          =   255
         Index           =   6
         Left            =   120
         TabIndex        =   22
         Top             =   1560
         Width           =   1500
      End
      Begin SSCheck chkPlayer 
         Caption         =   "Player 5"
         Font3D          =   1
         Height          =   255
         Index           =   5
         Left            =   120
         TabIndex        =   21
         Top             =   1320
         Width           =   1500
      End
      Begin SSCheck chkPlayer 
         Caption         =   "Player 10"
         Font3D          =   1
         Height          =   255
         Index           =   10
         Left            =   1680
         TabIndex        =   20
         Top             =   1080
         Width           =   1500
      End
      Begin SSCheck chkPlayer 
         Caption         =   "Player 9"
         Font3D          =   1
         Height          =   255
         Index           =   9
         Left            =   1680
         TabIndex        =   19
         Top             =   840
         Width           =   1500
      End
      Begin SSCheck chkPlayer 
         Caption         =   "Player 8"
         Font3D          =   1
         ForeColor       =   &H00000000&
         Height          =   255
         Index           =   8
         Left            =   1680
         TabIndex        =   18
         Top             =   600
         Width           =   1500
      End
      Begin SSCheck chkPlayer 
         Caption         =   "Player 7"
         Font3D          =   1
         Height          =   255
         Index           =   7
         Left            =   1680
         TabIndex        =   17
         Top             =   360
         Width           =   1500
      End
      Begin SSCheck chkPlayer 
         Caption         =   "Player 4"
         Font3D          =   1
         Height          =   255
         Index           =   4
         Left            =   120
         TabIndex        =   16
         Top             =   1080
         Width           =   1500
      End
      Begin SSCheck chkPlayer 
         Caption         =   "Player 3"
         Font3D          =   1
         Height          =   255
         Index           =   3
         Left            =   120
         TabIndex        =   15
         Top             =   840
         Width           =   1500
      End
      Begin SSCheck chkPlayer 
         Caption         =   "Player 2"
         Font3D          =   1
         Height          =   255
         Index           =   2
         Left            =   120
         TabIndex        =   14
         Top             =   600
         Width           =   1500
      End
      Begin SSCheck chkPlayer 
         Caption         =   "Player 1"
         Font3D          =   1
         ForeColor       =   &H00000000&
         Height          =   255
         Index           =   1
         Left            =   120
         TabIndex        =   13
         Top             =   360
         Width           =   1500
      End
      Begin Label Label13 
         Alignment       =   2
         BackStyle       =   0
         Caption         =   "Races being played"
         Height          =   255
         Left            =   120
         TabIndex        =   24
         Top             =   120
         Width           =   3015
      End
   End
   Begin Shape ledUnpack 
      BackColor       =   &H0000FF00&
      BorderColor     =   &H0000FF00&
      BorderWidth     =   2
      Height          =   480
      Left            =   3540
      Top             =   4395
      Width           =   2055
   End
   Begin Label lblRSTPath 
      BackStyle       =   0
      BorderStyle     =   1
      Height          =   255
      Left            =   2640
      TabIndex        =   41
      Top             =   2160
      Width           =   4455
   End
   Begin Label lblTRNPath 
      BackStyle       =   0
      BorderStyle     =   1
      Height          =   255
      Left            =   2640
      TabIndex        =   42
      Top             =   2520
      Width           =   4455
   End
   Begin Line Line2 
      BorderColor     =   &H00FF0000&
      X1              =   48
      X2              =   512
      Y1              =   136
      Y2              =   136
   End
   Begin Line Line1 
      BorderColor     =   &H00FF0000&
      X1              =   256
      X2              =   256
      Y1              =   0
      Y2              =   136
   End
   Begin Label lblTime 
      Alignment       =   2
      BackColor       =   &H00C0C0C0&
      BorderStyle     =   1
      ForeColor       =   &H00000000&
      Height          =   255
      Left            =   6360
      TabIndex        =   7
      Top             =   3600
      Width           =   1095
   End
   Begin Label lblDate 
      Alignment       =   2
      BackColor       =   &H00C0C0C0&
      BorderStyle     =   1
      ForeColor       =   &H00000000&
      Height          =   255
      Left            =   4920
      TabIndex        =   8
      Top             =   3600
      Width           =   1335
   End
   Begin Label Label1 
      BackStyle       =   0
      Caption         =   "Newest RST "
      Height          =   255
      Left            =   3600
      TabIndex        =   9
      Top             =   3600
      Width           =   1215
   End
   Begin Label lblStatus 
      Alignment       =   2
      BackColor       =   &H00C0C0C0&
      BorderStyle     =   1
      ForeColor       =   &H00000000&
      Height          =   255
      Left            =   4320
      TabIndex        =   35
      Top             =   3240
      Width           =   3135
   End
   Begin Label Label12 
      BackStyle       =   0
      Caption         =   "Status:"
      Height          =   255
      Left            =   3600
      TabIndex        =   11
      Top             =   3240
      Width           =   615
   End
End
' --------------------------------------------------------------------------
' GLIST.FRM - Game directory slot selector, RST scanner, and launcher
' --------------------------------------------------------------------------
DefInt A-Z
Dim mVarI01A(11) As Integer
Dim mVarI30(11) As Integer
Dim mVarI046(11) As Integer
Dim mVarQ05E(11) As String * 18
Dim mVarQ76(11) As String * 18
' Sub BuildSlots - Build Slots
Sub BuildSlots ()
   For iValu1 = 1 To 8
      sText1$ = gsGa11F2 + "VPWORK" + Trim(Str(iValu1))
      If Len(Dir$(sText1$, 16)) = 0 Then MkDir sText1$
   Next iValu1
   sText1$ = gsGa11F2 + "GAMESTAT.DAT"
   If Len(Dir$(sText1$)) = 0 Then
      guGaA74.Active = 0
      For iValu1 = 1 To 11
         guGaA74.UPRace(iValu1) = 0
      Next iValu1
      guGaA74.TRNPath = String(80, 32)
      guGaA74.RSTPath = String(80, 32)
      guGaA74.Password = String(20, 32)
      guGaA74.UsePassed = 0
      iValu2 = FreeFile
      Open sText1$ For Binary As #iValu2
         For iValu1 = 1 To 8
            iValu3 = (iValu1 - 1) * 206 + 1
            guGaA74.Password = "Game " + Str$(iValu1)
            Put #iValu2, iValu3, guGaA74
         Next iValu1
      Close #iValu2
   End If
End Sub

Sub chkPlayer_Click (Index As Integer, Value As Integer)
   guGaA74.UPRace(Index) = Value
   If NumV <> 777 Then ShowRstIn
End Sub

Sub cmdDel_Click ()


   sText1$ = "Are you sure that you want to clear game slot" + Str(giG14FA) + Chr$(13)
   sText1$ = sText1$ + " ( All auto task commands and notes will be lost )"
   sText2$ = "Clear Slot"
   iValu1 = 36
   iValu2 = MsgBox(sText1$, iValu1, sText2$)
   If iValu2 <> 6 Then
      Exit Sub
   End If
   iValu3 = 0
   If giG14FA > 0 Then
      gs11F6 = gsGa11F2 + "vpwork" + Trim(Str(giG14FA)) + "\"
      sText3$ = Dir$(gs11F6 + "*.*")
      While Len(sText3$) > 0
         sText4$ = ""
         If Len(sText3$) > 3 Then
            sText4$ = UCase$(Right$(sText3$, 3))
         End If
         If sText4$ = "INI" Or sText4$ = "BAT" Or sText4$ = "PIF" Or sText4$ = "EXE" Then
            iValu3 = 1
         Else
            sText5$ = gs11F6 + sText3$
            Kill sText5$
         End If
         sText3$ = Dir$
      Wend
      If Len(Dir$(gs11F6 + "raw!", 16)) > 0 Then
         sText6$ = gs11F6 + "raw!\"
         sText3$ = Dir$(sText6$ + "*.*")
         While Len(sText3$) > 0
            sText5$ = sText6$ + sText3$
            Kill sText5$
            sText3$ = Dir$
         Wend
      End If
   End If
   If iValu3 = 1 Then
      sText1$ = "*.BAT, *.EXE, *.PIF and/or *.INI files found in slot " + Str$(giG14FA) + Chr$(13)
      sText1$ = sText1$ + "These files were not deleted." + Chr$(13)
      sText1$ = sText1$ + "All game data has been deleted."
      sText2$ = "BAT, EXE, PIF, INI files saved"
      iValu1 = 64
      iValu2 = MsgBox(sText1$, iValu1, sText2$)
   Else
      sText1$ = UCase$(gs11F6) + " has been cleared of all game data"
      iValu2 = MsgBox(sText1$, 64, "Clear Slot")
   End If
   ScanRst
   ShowRstIn
End Sub

Sub cmdExit_Click ()



   Unload frmGLIST
   frmBye.Show
   If frmBye.Tag = "X" Then End
   frmBye.Tag = "Done"
   If frmBye.Tag = "X" Then End
End Sub

Sub cmdGame_Click (Index As Integer)
   HideSlot Index
End Sub

Sub cmdHelp_Click ()
   DoHp Game_List
End Sub

' Sub cmdListDirGame - cmd List Dir Game
Sub cmdListDirGame ()
    ' no action

End Sub

Sub cmdMatch_Click ()
   If giG14FA > 0 Then
      guGaA74.RSTPath = guGaA74.TRNPath
      lblTRNPath = guGaA74.RSTPath
      ScanRst
      ShowRstIn
   End If
End Sub

Sub cmdPlay_Click ()

   If giG14FA > 0 And giG14FA < 9 Then
      gs11F6 = gsGa11F2 + "vpwork" + Trim(Str(giG14FA)) + "\"
      LoadReg
      ReadStat giG14FA
      sText1$ = Tribe(1, 0)
      ReadSnookr
      frmRacePick.Show
      frmRacePick.cmdLoadRaces.Value = True
      frmGLIST.Hide
   End If
End Sub

' Sub cmdReadGameSlot - cmd Read Game Slot
Sub cmdReadGameSlot ()
    ' no action

End Sub

Sub cmdRST_Click ()
   Ans = 1
   frmFPath.Show 1
   Unload frmFPath
   If Ans = -13 Then
      guGaA74.TRNPath = MsgTxt
   End If
   lblRSTPath = guGaA74.TRNPath
   ScanRst
   ShowRstIn
End Sub

Sub cmdScan_Click ()


   If giG14FA > 0 Then
      ScanRst
      ShowRstIn
   End If
End Sub

Sub cmdTRN_Click ()
   Ans = 0
   frmFPath.Show 1
   Unload frmFPath
   If Ans = -13 Then
      guGaA74.RSTPath = MsgTxt
   End If
   lblTRNPath = guGaA74.RSTPath
   ScanRst
   ShowRstIn
End Sub

Sub cmdUnpack_Click ()




















   If giG14FA = 0 Then Exit Sub
   frmGLIST.Enabled = False
   Sig 4
   ScanRst
    Dim uE0 As String * 18
   sText1$ = gsGa11F2 + "vpwork" + Trim(Str(giG14FA)) + "\"
   Debug.Print "Work area " & Str$(giG14FA)
   sText2$ = sText1$ + "UNPROC1.BAT"
   If Len(Dir$(sText2$)) > 0 Then
      iValu1% = Shell(sText2$)
      While GetModuleUsage(iValu1%) > 0
         iValu2% = DoEvents()
      Wend
   End If
   sText2$ = gsGa11F2 + "TCPROC.BAT"
   If Len(Dir$(sText2$)) > 0 Then
      iValu1% = Shell(sText2$)
      While GetModuleUsage(iValu1%) > 0
         iValu2% = DoEvents()
      Wend
   End If
   sText2$ = gsGa11F2 + "TCPROC.EXE"
   If Len(Dir$(sText2$)) > 0 Then
      sText2$ = sText2$ + " " + sText1$
      iValu1% = Shell(sText2$)
      While GetModuleUsage(iValu1%) > 0
         iValu2% = DoEvents()
      Wend
   End If
   ScanRst
   ShowRstIn
   For iValu3 = 1 To 11
      MapWorkSlotR giG14FA, sText3$, iValu4, iValu3
      If iValu4 = 0 Or sText3$ <> gqG14E8 Then
         KillOldData sText1$, iValu3
      End If
   Next iValu3
   sText4$ = gsGa11F2 + "VPWORK" + Trim(Str(giG14FA)) + "\RN.DAT"
   Debug.Print sText4$
   If Len(Dir$(sText4$)) > 0 Then
      iValu5 = FreeFile
      Open sText4$ For Binary As #iValu5
         Get #iValu5, 1, giG1B00
      Close #iValu5
   Else
      giG1B00 = True
   End If
   For iValu3 = 1 To 11
      sText5$ = Trim(guGaA74.TRNPath)
      If Right$(sText5$, 1) <> "\" Then sText5$ = sText5$ + "\"
      sText5$ = sText5$ + "PLAYER" + Trim(Str(iValu3)) + ".RST"
      OpenGenStamp sText5$, sText3$, iValu4, iValu6
      If iValu4 > 0 Then
         If gqG14E8 = sText3$ And iValu3 = iValu6 Then
            If chkPlayer(iValu3).Value = True Then
               sText6$ = gsGa11F2 + "vpwork" + Trim(Str(giG14FA)) + "\"
               sText7$ = Trim(guGaA74.TRNPath)
               If Right$(sText7$, 1) <> "\" Then sText7$ = sText7$ + "\"
               UnpRst sText7$, sText6$, iValu3
               sText8$ = Trim(guGaA74.RSTPath)
               If Right$(sText8$, 1) <> "\" Then sText8$ = sText8$ + "\"
               sText8$ = sText8$ + "PLAYER" + Trim$(Str$(iValu3)) + ".TRN"
               If Len(Dir$(sText8$)) > 0 Then Kill sText8$
            End If
         Else
            If Len(Dir$(sText5$)) = 0 Then Kill sText5$
         End If
      End If
   Next iValu3
   ScanRst
   ShowRstIn
   SaveSnooker
   sText1$ = gsGa11F2 + "vpwork" + Trim(Str(giG14FA)) + "\"
   sText2$ = sText1$ + "UNPROC2.BAT"
   If Len(Dir$(sText2$)) > 0 Then
      iValu1% = Shell(sText2$)
      While GetModuleUsage(iValu1%) > 0
         iValu2% = DoEvents()
      Wend
   End If
   frmGLIST.Enabled = True
   frmGLIST.SetFocus
   sText9$ = Tribe(1, 0)
   Unload frmUnpack
End Sub

Sub Form_Activate ()
   If giG14FA > 0 Then
      ScanRst
      ShowRstIn
   End If
End Sub

Sub Form_GotFocus ()
   If giG14FA > 0 Then
      ScanRst
      ShowRstIn
   End If
End Sub

Sub Form_KeyDown (KeyCode As Integer, Shift As Integer)
    If Shift = 4 Then
       If KeyCode >= 49 And KeyCode <= 56 Then
          iValu3 = KeyCode - 48
          HideSlot iValu3
       End If
       sText1$ = LCase(Chr$(KeyCode))
       Select Case sText1$
          Case "r"
             Ans = 1
             frmFPath.Show 1
             Unload frmFPath
             If Ans = -13 Then
                guGaA74.TRNPath = MsgTxt
             End If
             lblRSTPath = guGaA74.TRNPath
             ScanRst
             ShowRstIn
          Case "t"
             Ans = 0
             frmFPath.Show 1
             Unload frmFPath
             If Ans = -13 Then
                guGaA74.RSTPath = MsgTxt
             End If
             lblTRNPath = guGaA74.RSTPath
             ScanRst
             ShowRstIn
      End Select
   End If
End Sub

Sub Form_Load ()
    Dim lValu1 As Long
    Dim lValu2 As Long
   lValu1 = Screen.Width / 2 - .5 * frmGLIST.Width
   lValu2 = Screen.Height / 2 - .5 * frmGLIST.Height
   frmGLIST.Move lValu1, lValu2
   BuildSlots
   LoadGameSlots
   If giG14FA > 0 And giG14FA <= 8 Then
      InitSlot giG14FA
   End If
End Sub

Sub Form_Unload (Cancel As Integer)



   If giG14FA > 0 And giG14FA < 9 Then ReadStat giG14FA
End Sub

' Sub ShowRstIn - Show Rst In
Sub ShowRstIn ()












   For iValu1 = 1 To 11
      sText1$ = Trim(guGaA74.TRNPath)
      If Right$(sText1$, 1) <> "\" Then sText1$ = sText1$ + "\"
      sText1$ = sText1$ + "PLAYER" + Trim(Str(iValu1)) + ".RST"
      If mVarI01A(iValu1) = 1 And guGaA74.UPRace(iValu1) = True Then
         OpenGenStamp sText1$, sText2$, iValu2, iValu3
         If iValu2 > 0 Then
            mVarQ05E(iValu1) = sText2$
            If iValu3 = iValu1 Then mVarI30(iValu1) = 1
         End If
      Else
         mVarI30(iValu1) = 0
      End If
      mVarI046(iValu1) = 0
      MapWorkSlotR giG14FA, sText2$, iValu2, iValu1
      mVarQ76(iValu1) = sText2$
      If iValu2 > 0 Then mVarI046(iValu1) = 1
   Next iValu1
   iValu4 = 0
   For iValu1 = 1 To 11
      If mVarI30(iValu1) = 1 Then
         If iValu4 > 0 Then
            sText3$ = mVarQ05E(iValu1)
            IsNewDat sText3$, sText4$, iValu5
            If iValu5 = 1 Then
               iValu4 = iValu1
               sText4$ = sText3$
            End If
         Else
            sText4$ = mVarQ05E(iValu1)
            iValu4 = iValu1
         End If
      End If
   Next iValu1
   iValu6 = iValu4
   iValu4 = 0
   For iValu1 = 1 To 11
      If mVarI046(iValu1) = 1 Then
         If iValu4 > 0 Then
            sText3$ = mVarQ76(iValu1)
            IsNewDat sText3$, sText4$, iValu5
            If iValu5 = 1 Then
               iValu4 = iValu1
               sText4$ = sText3$
            End If
         Else
            sText4$ = mVarQ76(iValu1)
            iValu4 = iValu1
         End If
      End If
   Next iValu1
   iVal7 = iValu4
   If iVal7 > 0 And iValu6 > 0 Then
      IsNewDat mVarQ05E(iValu6), mVarQ76(iVal7), iValu5
      If iValu5 = 3 Then
         lblStatus = "RST file(s)date are current"
         gqG14E8 = mVarQ05E(iValu6)
      End If
      If iValu5 = 2 Then
         lblStatus = "Stale RST files(s) found"
         gqG14E8 = mVarQ76(iVal7)
      End If
      If iValu5 = 1 Then
         lblStatus = "NEW RST File(s) Found"
         gqG14E8 = mVarQ05E(iValu6)
      End If
   End If
   If iVal7 > 0 And iValu6 = 0 Then
      lblStatus = "No new RST file(s) found"
      iValu4 = 0
      For iVal8 = 1 To 11
         If chkPlayer(iVal8).Value <> 0 Then iValu4 = 1
      Next iVal8
      If iValu4 = 0 Then lblStatus = "No Race(s) Selected"
      gqG14E8 = mVarQ76(iVal7)
   End If
   If iVal7 = 0 And iValu6 > 0 Then
      lblStatus = "RST File(s) Found"
      gqG14E8 = mVarQ05E(iValu6)
   End If
   If iVal7 = 0 And iValu6 = 0 Then
      lblStatus = "Nothing usable found"
   End If
   If iVal7 > 0 Then
      cmdPlay.Visible = True
   Else
      cmdPlay.Visible = False
   End If
   If iValu6 > 0 Then
      ledUnpack.Visible = True
   Else
      ledUnpack.Visible = False
   End If
   If iValu6 > 0 Then SaveSnooker
   ScanHost
   lblDate = Left$(gqG14E8, 10)
   lblTime = Right$(gqG14E8, 8)
End Sub

' Sub ScanRst - Scan Rst
Sub ScanRst ()
   On Error GoTo L_1c5a
   NumV = 777
    Dim sText2 As String
   For iValu1 = 1 To 11
      mVarI01A(iValu1) = 0
      sText1$ = Trim(guGaA74.TRNPath)
      If Right$(sText1$, 1) <> "\" Then sText1$ = sText1$ + "\"
      sText1$ = sText1$ + "PLAYER" + Trim(Str(iValu1)) + ".RST"
      If Len(Dir$(sText1$)) > 0 Then
         mVarI01A(iValu1) = 1
         TestZipPk sText1$, iValu1
         If chkPlayer(iValu1).ForeColor <> &HFF00& Then
            chkPlayer(iValu1).ForeColor = &HFF00&
         End If
      Else
         If mVarI046(iValu1) = 1 Then
            If chkPlayer(iValu1).ForeColor <> &H0& Then
               chkPlayer(iValu1).ForeColor = &H0&
            End If
         Else
            If chkPlayer(iValu1).ForeColor <> &HC0C0C0& Then
               chkPlayer(iValu1).ForeColor = &HC0C0C0&
            End If
         End If
      End If
      If chkPlayer(iValu1).Value <> guGaA74.UPRace(iValu1) Then
         chkPlayer(iValu1).Value = guGaA74.UPRace(iValu1)
      End If
   Next iValu1
   NumV = 0
   Exit Sub

L_1c5a:  ' error handler
   Select Case Err
      Case 53: sText2 = "ERROR 53: That file doesn't exist."
      Case 68: sText2 = "ERROR 68: Drive " & iValu2 & ": not available."
      Case 76: sText2 = "ERROR 76: That path doesn't exist."
      Case 71: sText2 = "ERROR 71: Device Unavailable (Missing floppy?)"
      Case Else: sText2 = "ERROR " & Err & " occurred."
   End Select
   MsgBox sText2
   guGaA74.TRNPath = String$(80, 32)
   guGaA74.RSTPath = String$(80, 32)
   guGaA74.Active = 0
   Resume Next
End Sub

Sub Timer1_Timer ()
    ' no action







End Sub

' Sub HideSlot - Hide Slot
Sub HideSlot (pArgI01 As Integer)


   If giG14FA > 0 Then
      cmdGame(giG14FA).BorderEffect = 1
      cmdGame(giG14FA).BackColor = QBColor(7)
      ReadStat giG14FA
   End If
   InitSlot pArgI01
   giG14FA = pArgI01
   cmdGame(giG14FA).BorderEffect = 2
   cmdGame(giG14FA).BackColor = QBColor(10)
   lblRSTPath = guGaA74.TRNPath
   lblTRNPath = guGaA74.RSTPath
   ScanHost
   ScanRst
   ShowRstIn
   cmdRST.Visible = True
   cmdTRN.Visible = True
   lblRSTPath.Visible = True
   lblTRNPath.Visible = True
   panRace.Visible = True
   ScanRst
   ShowRstIn
   cmdDel.Visible = True
End Sub

' Sub InitSlot - Init Slot
Sub InitSlot (pArgI02 As Integer)
   iValu1 = FreeFile
   sText1$ = gsGa11F2 + "GAMESTAT.DAT"
   Open sText1$ For Binary As #iValu1
      iValu3 = (pArgI02% - 1) * 206 + 1
      Get #iValu1, iValu3, guGaA74
   Close #iValu1
End Sub

' Sub LoadGameSlots - Load Game Slots
Sub LoadGameSlots ()




   iValu1 = FreeFile
   sText1$ = gsGa11F2 + "GAMESTAT.DAT"
   Open sText1$ For Binary As #iValu1
      For iValu2 = 1 To 8
         iValu3 = (iValu2 - 1) * 206 + 1
         Get #iValu1, iValu3, guGaA74
         txtGame(iValu2).Text = Trim(guGaA74.Password)
      Next iValu2
   Close #iValu1
   cmdRST.Visible = False
   cmdTRN.Visible = False
   lblRSTPath.Visible = False
   lblTRNPath.Visible = False
   panRace.Visible = False
   cmdPlay.Visible = False
   ledUnpack.Visible = False
   If giG14FA > 0 And giG14FA <= 8 Then
      InitSlot giG14FA
      cmdGame(giG14FA).BorderEffect = 1
      cmdGame(giG14FA).BackColor = QBColor(7)
      cmdGame(giG14FA).BorderEffect = 2
      cmdGame(giG14FA).BackColor = QBColor(10)
      lblRSTPath = guGaA74.TRNPath
      lblTRNPath = guGaA74.RSTPath
      cmdRST.Visible = True
      cmdTRN.Visible = True
      lblRSTPath.Visible = True
      lblTRNPath.Visible = True
      panRace.Visible = True
      ScanHost
      ScanRst
      ShowRstIn
   End If
End Sub

' Sub ReadStat - Read Stat
Sub ReadStat (pArgI01 As Integer)
   guGaA74.Password = txtGame(pArgI01)
   For iValu2 = 1 To 11
      guGaA74.UPRace(iValu2) = chkPlayer(iValu2).Value
   Next iValu2
   iValu3 = FreeFile
   sText1$ = gsGa11F2 + "GAMESTAT.DAT"
   Open sText1$ For Binary As #iValu3
      iValu4 = (pArgI01% - 1) * 206 + 1
      Put #iValu3, iValu4, guGaA74
      Put #iValu3, 1650, pArgI01
   Close #iValu3
End Sub

' Sub ScanHost - Scan Host
Sub ScanHost ()









   If guGaA74.UsePassed = 1 Then
      sText1$ = Trim(guGaA74.TRNPath)
      If Right$(sText1$, 1) <> "\" Then sText1$ = sText1$ + "\"
      iValu1 = 0
      sText2$ = sText1$ + "BDATA.HST"
      If Len(Dir$(sText2$)) = 0 Then iValu1 = 1
      sText2$ = sText1$ + "SHIP.HST"
      If Len(Dir$(sText2$)) = 0 Then iValu1 = 1
      sText2$ = sText1$ + "PDATA.HST"
      If Len(Dir$(sText2$)) = 0 Then iValu1 = 1
      If iValu1 = 1 Then
         guGaA74.UsePassed = 0
         MsgTxt = "Local Game Universe Not Found at" + Chr$(13)
         MsgTxt = MsgTxt + "Selected Path, choose new path" + Chr$(13)
         MsgTxt = MsgTxt + "or use MASTER program to create universe"
         frmWarning.Show 1
      End If
   End If
   If guGaA74.UsePassed = 1 Then
      guGaA74.RSTPath = guGaA74.TRNPath
   Else
   End If
End Sub

' Sub TestZipPk - Test Zip Pk
Sub TestZipPk (pArgS1 As String, pArgI01 As Integer)
    Dim u1B0 As Integer
    Static mVarI1B2(1 To 11) As Integer













   If mVarI1B2(pArgI01%) = 1 Then Exit Sub
   iValu2 = FreeFile
   Open pArgS1$ For Binary As #iValu2
      sText2$ = "XX"
      Get #iValu2, 1, sText2$
   Close #iValu2
   If sText2$ = "PK" Then
      sText3$ = Trim$(guGaA74.TRNPath)
      If Right$(sText3$, 1) <> "\" Then sText3$ = sText3$ + "\"
      sText4$ = sText3$ + "temp" + Trim$(Str$(pArgI01)) + ".zip"
      If Len(Dir$(sText4$)) > 0 Then
         Kill sText4$
      End If
      Name pArgS1$ As sText4$
      sText5$ = "PKUNZIP -o " + sText4$ + " " + sText3$
      If Len(Dir$(sText4$)) > 0 Then
         iValu3% = Shell(sText5$)
         While GetModuleUsage(iValu3%) > 0
            iValu4% = DoEvents()
         Wend
      End If
      If Len(Dir$(sText4$)) > 0 Then
         Kill sText4$
      End If
   End If
   mVarI1B2(pArgI01) = 0
End Sub

