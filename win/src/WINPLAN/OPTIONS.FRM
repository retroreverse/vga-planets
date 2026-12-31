VERSION 2.00
Begin Form frmOptions 
   BackColor       =   &H00C0C0C0&
   BorderStyle     =   1
   Caption         =   "Options and Settings"
   ClientHeight    =   5265
   ClientLeft      =   90
   ClientTop       =   390
   ClientWidth     =   8625
   ClipControls    =   0
   Height          =   5670
   Icon            =   OPTIONS.FRX:0000
   KeyPreview      =   -1
   Left            =   30
   LinkTopic       =   "Form1"
   MaxButton       =   0
   MinButton       =   0
   ScaleMode       =   3
   Top             =   45
   Width           =   8745
   Begin CommandButton cmdMapOptions 
      Caption         =   "Map Options"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "MS Sans Serif"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   495
      Left            =   5040
      TabIndex        =   38
      Top             =   4680
      Width           =   2295
   End
   Begin Frame Frame7 
      BackColor       =   &H00C0C0C0&
      Height          =   1215
      Left            =   5040
      TabIndex        =   36
      Top             =   3240
      Width           =   3495
      Begin SSCheck chkAutoExit 
         Caption         =   "Quick Exit Winplan"
         ForeColor       =   &H00000000&
         Height          =   195
         Left            =   120
         TabIndex        =   40
         Top             =   900
         Width           =   3195
      End
      Begin SSCheck chkBHelp 
         Caption         =   "Popup Help Labels"
         ForeColor       =   &H00000000&
         Height          =   255
         Left            =   120
         TabIndex        =   39
         Top             =   540
         Value           =   -1
         Width           =   3255
      End
      Begin SSCheck chkTranslate 
         Caption         =   "Translate ASCII ( German Letters )"
         ForeColor       =   &H00000000&
         Height          =   255
         Left            =   120
         TabIndex        =   37
         Top             =   180
         Value           =   -1
         Width           =   3255
      End
   End
   Begin Frame Frame5 
      BackColor       =   &H00C0C0C0&
      Height          =   1335
      Left            =   5040
      TabIndex        =   0
      Top             =   1920
      Width           =   3495
      Begin OptionButton optRN2 
         BackColor       =   &H00C0C0C0&
         Caption         =   "DO NOT OVERWRITE"
         Height          =   255
         Left            =   240
         TabIndex        =   1
         Top             =   960
         Width           =   2895
      End
      Begin OptionButton optRN1 
         BackColor       =   &H00C0C0C0&
         Caption         =   "Overwrite with data from host"
         Height          =   255
         Left            =   240
         TabIndex        =   2
         Top             =   600
         Value           =   -1
         Width           =   3015
      End
      Begin Label Label5 
         Alignment       =   2
         BackStyle       =   0
         Caption         =   "Race Names: RACE.NM"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "MS Sans Serif"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   255
         Left            =   120
         TabIndex        =   4
         Top             =   240
         Width           =   3015
      End
   End
   Begin Frame Frame4 
      BackColor       =   &H00C0C0C0&
      Height          =   3135
      Left            =   120
      TabIndex        =   28
      Top             =   1920
      Width           =   4815
      Begin HScrollBar hsbText 
         Height          =   255
         Index           =   0
         LargeChange     =   20
         Left            =   240
         Max             =   200
         Min             =   60
         SmallChange     =   10
         TabIndex        =   34
         Top             =   600
         Value           =   100
         Width           =   2655
      End
      Begin HScrollBar hsbText 
         Height          =   255
         Index           =   1
         LargeChange     =   20
         Left            =   240
         Max             =   200
         Min             =   60
         SmallChange     =   10
         TabIndex        =   33
         Top             =   960
         Value           =   100
         Width           =   2655
      End
      Begin HScrollBar hsbText 
         Height          =   255
         Index           =   2
         LargeChange     =   20
         Left            =   240
         Max             =   200
         Min             =   60
         SmallChange     =   10
         TabIndex        =   32
         Top             =   1320
         Value           =   100
         Width           =   2655
      End
      Begin HScrollBar hsbText 
         Height          =   255
         Index           =   3
         LargeChange     =   20
         Left            =   240
         Max             =   200
         Min             =   60
         SmallChange     =   10
         TabIndex        =   31
         Top             =   1680
         Value           =   100
         Width           =   2655
      End
      Begin HScrollBar hsbText 
         Height          =   255
         Index           =   4
         LargeChange     =   20
         Left            =   240
         Max             =   200
         Min             =   60
         SmallChange     =   10
         TabIndex        =   30
         Top             =   2040
         Value           =   100
         Width           =   2655
      End
      Begin HScrollBar hsbText 
         Height          =   255
         Index           =   5
         LargeChange     =   20
         Left            =   240
         Max             =   200
         Min             =   60
         SmallChange     =   10
         TabIndex        =   29
         Top             =   2400
         Value           =   100
         Width           =   2655
      End
      Begin Label lblText 
         BackColor       =   &H00C0C0C0&
         Caption         =   "Main Race "
         Height          =   255
         Index           =   0
         Left            =   3120
         TabIndex        =   5
         Top             =   600
         Width           =   1575
      End
      Begin Label lblText 
         BackColor       =   &H00C0C0C0&
         Caption         =   "Starchart Control"
         Height          =   255
         Index           =   1
         Left            =   3120
         TabIndex        =   6
         Top             =   2040
         Width           =   1575
      End
      Begin Label lblText 
         BackColor       =   &H00C0C0C0&
         Caption         =   "Starbase"
         Height          =   255
         Index           =   2
         Left            =   3120
         TabIndex        =   7
         Top             =   1680
         Width           =   1095
      End
      Begin Label lblText 
         BackColor       =   &H00C0C0C0&
         Caption         =   "Planet"
         Height          =   255
         Index           =   3
         Left            =   3120
         TabIndex        =   8
         Top             =   1320
         Width           =   975
      End
      Begin Label lblText 
         BackColor       =   &H00C0C0C0&
         Caption         =   "Ship"
         Height          =   255
         Index           =   4
         Left            =   3120
         TabIndex        =   9
         Top             =   960
         Width           =   1215
      End
      Begin Label lblText 
         BackColor       =   &H00C0C0C0&
         Caption         =   "Window Text Sizes"
         Height          =   255
         Index           =   5
         Left            =   600
         TabIndex        =   10
         Top             =   240
         Width           =   3615
      End
      Begin Shape Shape3 
         FillColor       =   &H0000FF00&
         FillStyle       =   7
         Height          =   2295
         Left            =   1035
         Top             =   480
         Width           =   255
      End
      Begin Label lblText 
         BackColor       =   &H00C0C0C0&
         Caption         =   "Large"
         Height          =   255
         Index           =   6
         Left            =   2400
         TabIndex        =   11
         Top             =   2760
         Width           =   735
      End
      Begin Label lblText 
         BackColor       =   &H00C0C0C0&
         Caption         =   "Small"
         Height          =   255
         Index           =   7
         Left            =   120
         TabIndex        =   12
         Top             =   2760
         Width           =   735
      End
      Begin Label lblText 
         BackColor       =   &H00C0C0C0&
         Caption         =   "Mineral Detect"
         Height          =   255
         Index           =   8
         Left            =   3120
         TabIndex        =   13
         Top             =   2400
         Width           =   1455
      End
   End
   Begin Frame Frame3 
      BackColor       =   &H00C0C0C0&
      Height          =   1695
      Left            =   120
      TabIndex        =   23
      Top             =   120
      Width           =   3375
      Begin HScrollBar hsbSpeed 
         Height          =   375
         LargeChange     =   100
         Left            =   240
         Max             =   1000
         Min             =   1
         SmallChange     =   10
         TabIndex        =   24
         Top             =   840
         Value           =   1
         Width           =   2775
      End
      Begin Label Label1 
         BackColor       =   &H00C0C0C0&
         Caption         =   "Graphics Server Speed"
         Height          =   255
         Left            =   360
         TabIndex        =   27
         Top             =   480
         Width           =   2535
      End
      Begin Label Label2 
         BackColor       =   &H00C0C0C0&
         Caption         =   "No Delay"
         Height          =   255
         Left            =   240
         TabIndex        =   26
         Top             =   1320
         Width           =   975
      End
      Begin Label Label3 
         BackColor       =   &H00C0C0C0&
         Caption         =   "Max Delay"
         Height          =   255
         Left            =   2040
         TabIndex        =   25
         Top             =   1320
         Width           =   975
      End
   End
   Begin Frame Frame1 
      BackColor       =   &H00C0C0C0&
      Height          =   1695
      Left            =   3600
      TabIndex        =   19
      Top             =   120
      Width           =   2295
      Begin SSCheck chkNOBmps 
         Caption         =   "&No BMPS"
         ForeColor       =   &H00000000&
         Height          =   255
         Left            =   240
         TabIndex        =   35
         Top             =   1320
         Width           =   1935
      End
      Begin SSCheck chkWAV 
         Caption         =   "WAV So&unds"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00000000&
         Height          =   255
         Left            =   240
         TabIndex        =   22
         Top             =   600
         Value           =   -1
         Width           =   1455
      End
      Begin SSCheck chkMIDI 
         Caption         =   "&MIDI"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00000000&
         Height          =   255
         Left            =   240
         TabIndex        =   21
         Top             =   960
         Value           =   -1
         Width           =   1455
      End
      Begin SSCheck chkDarkWin 
         Caption         =   "Dark Windows"
         ForeColor       =   &H00000000&
         Height          =   255
         Left            =   240
         TabIndex        =   20
         Top             =   240
         Width           =   1815
      End
   End
   Begin Frame Frame2 
      BackColor       =   &H00C0C0C0&
      Height          =   1695
      Left            =   6000
      TabIndex        =   14
      Top             =   120
      Width           =   2535
      Begin OptionButton optH 
         BackColor       =   &H00C0C0C0&
         Caption         =   "Horizontal"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "MS Sans Serif"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   255
         Left            =   360
         TabIndex        =   17
         Top             =   600
         Width           =   1575
      End
      Begin OptionButton optV 
         BackColor       =   &H00C0C0C0&
         Caption         =   "Vertical"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "MS Sans Serif"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   255
         Left            =   360
         TabIndex        =   16
         Top             =   960
         Width           =   1455
      End
      Begin SSCheck chkBarTop 
         Caption         =   "Always on top"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "MS Sans Serif"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00000000&
         Height          =   255
         Left            =   360
         TabIndex        =   15
         Top             =   1320
         Value           =   -1
         Width           =   1935
      End
      Begin Label Label4 
         AutoSize        =   -1
         BackColor       =   &H00C0C0C0&
         Caption         =   "Tool Bar"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "MS Sans Serif"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   240
         Left            =   600
         TabIndex        =   18
         Top             =   240
         Width           =   915
      End
   End
   Begin SSCommand cmdClose 
      Height          =   615
      Left            =   7560
      Picture         =   OPTIONS.FRX:0302
      TabIndex        =   3
      Top             =   4620
      Width           =   975
   End
End
' --------------------------------------------------------------------------
' OPTIONS.FRM - General audio, toolbar, and display options dialog
' --------------------------------------------------------------------------
DefInt A-Z
Dim mVarI1A As Integer
Dim mVarI01C As Integer
Sub chkAutoExit_Click (Value As Integer)
   giG1D9C = Value
End Sub

Sub chkBarTop_Click (Value As Integer)
   If mVarI01C Then Exit Sub
   giG16C4 = Value
   FixWinCap
   frmOptions.SetFocus
End Sub

Sub chkBHelp_Click (Value As Integer)
   If Value = False Then
      giG1D66 = 13
   Else
      giG1D66 = 0
   End If
   If giG1D66 = 13 Then
      frmbutbar.Tips1.Enabled = False
      frmPlanet.Tips1.Enabled = False
      frmSbase.Tips1.Enabled = False
      frmShip.Tips1.Enabled = False
      frmBuild.Tips1.Enabled = False
   Else
      frmbutbar.Tips1.Enabled = True
      frmPlanet.Tips1.Enabled = True
      frmSbase.Tips1.Enabled = True
      frmShip.Tips1.Enabled = True
      frmBuild.Tips1.Enabled = True
   End If
End Sub

Sub chkDarkWin_Click (Value As Integer)
   If mVarI01C Then Exit Sub
   giG16DE = Value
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
End Sub

Sub chkMIDI_Click (Value As Integer)
   giG14E2 = Value
End Sub

Sub chkNOBmps_Click (Value As Integer)
   giG1B06 = Value
End Sub

Sub chkShowMines_Click (pArgI01 As Integer)
   giG1B0E = pArgI01
End Sub

Sub chkTranslate_Click (Value As Integer)
   giG1B12 = Value
End Sub

Sub chkWAV_Click (Value As Integer)
   giG14E4 = Value
End Sub

Sub cmdClose_Click ()
   If Stat(7) = 1 Then gi1D92 = 1
   Unload frmOptions
End Sub

Sub cmdMapOptions_Click ()
   frmOptionMap.Show
End Sub

Sub Form_Activate ()


   mVarI01C = 1
   chkWAV.Value = giG14E4
   chkMIDI.Value = giG14E2
   chkNOBmps.Value = giG1B06
   chkTranslate.Value = giG1B12
   If giG1D9C <> 0 And giG1D9C <> -1 Then giG1D9C = 0
   chkAutoExit.Value = giG1D9C
   If giG1D66 = 13 Then
      chkBHelp.Value = False
   Else
      chkBHelp.Value = True
   End If
   hsbSpeed.Value = giG16C0
   If giG16C2 = 0 Then optH.Value = True
   If giG16C2 = 1 Then optV.Value = True
   chkBarTop.Value = giG16C4
   mVarI1A = 1
   For iVal1 = 0 To 5
      hsbText(iVal1).Value = giG16C8(iVal1 + 1)
   Next iVal1
   mVarI1A = 0
   If giG16DE <> 0 Then
      chkDarkWin.Value = True
   Else
      chkDarkWin.Value = False
   End If
   If giG1B00 Then
      optRN1 = True
   Else
      optRN2 = True
   End If
   mVarI01C = 0
   FormActive = 1
End Sub

Sub Form_KeyDown (KeyCode As Integer, Shift As Integer)


   If KeyCode = &H24 Then
     If frmRace.Visible = True Then frmRace.SetFocus
     If frmbutbar.Visible = True Then frmbutbar.SetFocus
     KeyCode = 0
   End If
   If KeyCode = &H1B Then
      cmdClose = True
   End If
End Sub

Sub Form_KeyPress (KeyAscii As Integer)
   sTex1$ = LCase(Chr$(KeyAscii))
   Select Case sTex1$
      Case "u"
         chkWAV.Value = Not (chkWAV.Value)
      Case "m"
         chkMIDI.Value = Not (chkMIDI.Value)
      Case "g"
         cmdClose = True
   End Select
End Sub

Sub Form_Load ()
   Top = frmRace.Top
   Left = frmRace.Left
End Sub

Sub hsbSpeed_Change ()
   If mVarI01C Then Exit Sub
   giG16C0 = hsbSpeed.Value
   frmRace.server.Interval = giG16C0
End Sub

Sub hsbText_Change (Index As Integer)
   If mVarI1A = 1 Then Exit Sub
   If mVarI01C Then Exit Sub
   iVal2 = Index + 1
   giG16C8(iVal2) = hsbText(Index).Value
   Select Case iVal2
      Case 1
         If frmRace.Visible = True Then frmRace.cmdResize = True
      Case 2
         If Stat(5) = 1 Then frmShip.cmdResize = True
      Case 3
         If Stat(1) = 1 Then frmPlanet.cmdResize = True
      Case 4
         If Stat(6) = 1 Then frmSbase.cmdResize = True
      Case 5
         If Stat(7) = 1 Then frmChartPan.cmdResize = True
      Case 6
         If Stat(12) = 1 Then frmMDetect.cmdResize = True
   End Select
End Sub

Sub optH_Click ()
   If mVarI01C Then Exit Sub
   giG16C2 = 0
   FixWinCap
End Sub

Sub optRN1_Click ()
   If mVarI01C Then Exit Sub
   If optRN1.Value = True Then
      giG1B00 = True
   Else
      giG1B00 = False
   End If
   sTex1$ = gs11F6 + "RN.DAT"
   iVal1 = FreeFile
   Open sTex1$ For Binary As #iVal1
      Put #iVal1, 1, giG1B00
   Close #iVal1
   Debug.Print sTex1$
End Sub

Sub optRN2_Click ()
   If mVarI01C Then Exit Sub
   If optRN1.Value = True Then
      giG1B00 = True
   Else
      giG1B00 = False
   End If
   DoEvents
   sTex1$ = gs11F6 + "RN.DAT"
   iVal1 = FreeFile
   Open sTex1$ For Binary As #iVal1
      Put #iVal1, 1, giG1B00
   Close #iVal1
End Sub

Sub optV_Click ()
   If mVarI01C Then Exit Sub
   giG16C2 = 1
   FixWinCap
End Sub

