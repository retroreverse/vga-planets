VERSION 2.00
Begin Form frmVScan 
   BackColor       =   &H00000000&
   BorderStyle     =   3
   Caption         =   "Deep Space Visual Scan"
   ClientHeight    =   3570
   ClientLeft      =   150
   ClientTop       =   435
   ClientWidth     =   4305
   ClipControls    =   0
   ControlBox      =   0
   FontBold        =   -1
   FontItalic      =   0
   FontName        =   "Times New Roman"
   FontSize        =   12
   FontStrikethru  =   0
   FontUnderline   =   0
   Height          =   3975
   Icon            =   VSCAN.FRX:0000
   KeyPreview      =   -1
   Left            =   90
   LinkTopic       =   "frmVScan"
   MaxButton       =   0
   MinButton       =   0
   ScaleMode       =   3
   Top             =   90
   Width           =   4425
   Begin SSCommand cmdUP 
      Height          =   465
      Left            =   1680
      Picture         =   VSCAN.FRX:0004
      TabIndex        =   15
      Top             =   2640
      Visible         =   0
      Width           =   495
   End
   Begin SSCommand cmdDATA 
      Caption         =   "DATA"
      Height          =   495
      Left            =   120
      Picture         =   VSCAN.FRX:0156
      TabIndex        =   14
      Top             =   3000
      Width           =   735
   End
   Begin CommandButton cmdCheck 
      Caption         =   "check"
      Height          =   195
      Left            =   2280
      TabIndex        =   13
      Top             =   0
      Visible         =   0
      Width           =   255
   End
   Begin SSCommand cmdClose 
      Height          =   555
      Left            =   3240
      Picture         =   VSCAN.FRX:015A
      TabIndex        =   12
      Top             =   2925
      Width           =   975
   End
   Begin CommandButton cmdRefresh 
      Caption         =   "Refresh"
      Enabled         =   0
      Height          =   195
      Left            =   2040
      TabIndex        =   10
      Top             =   0
      Visible         =   0
      Width           =   255
   End
   Begin Gauge gagHeading 
      Autosize        =   -1
      BackColor       =   &H000000FF&
      ForeColor       =   &H000000FF&
      Height          =   1140
      InnerBottom     =   5
      InnerLeft       =   5
      InnerRight      =   5
      InnerTop        =   5
      Left            =   2760
      Max             =   359
      NeedleWidth     =   3
      Picture         =   VSCAN.FRX:0364
      Style           =   3
      TabIndex        =   5
      Top             =   120
      Width           =   1440
   End
   Begin Shape ledNOTE 
      BorderColor     =   &H0000FF00&
      BorderWidth     =   3
      Height          =   495
      Left            =   2160
      Top             =   720
      Visible         =   0
      Width           =   495
   End
   Begin Image cmdNoteS 
      Height          =   480
      Left            =   2160
      Picture         =   VSCAN.FRX:241E
      Top             =   720
      Width           =   480
   End
   Begin Label lblIDnum 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FFFF&
      Height          =   255
      Left            =   120
      TabIndex        =   11
      Top             =   2625
      Width           =   1455
   End
   Begin Label lblRace 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Left            =   120
      TabIndex        =   9
      Top             =   1680
      Width           =   2775
   End
   Begin Label lblMass 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H000000FF&
      Height          =   255
      Left            =   2280
      TabIndex        =   8
      Top             =   2625
      Width           =   1815
   End
   Begin Label lblY 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   2160
      TabIndex        =   7
      Top             =   3240
      Width           =   975
   End
   Begin Label lblX 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   960
      TabIndex        =   6
      Top             =   3240
      Width           =   1095
   End
   Begin Label lblHeading 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   2160
      TabIndex        =   4
      Top             =   1350
      Width           =   2055
   End
   Begin Label lblWarp 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   3000
      TabIndex        =   3
      Top             =   1680
      Width           =   1215
   End
   Begin Label lblID 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Left            =   120
      TabIndex        =   2
      Top             =   2325
      Width           =   4095
   End
   Begin Label Label2 
      BackColor       =   &H00000000&
      Caption         =   "Name:"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FFFF&
      Height          =   255
      Left            =   120
      TabIndex        =   1
      Top             =   2040
      Width           =   735
   End
   Begin Label lblName 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FFFF&
      Height          =   255
      Left            =   960
      TabIndex        =   0
      Top             =   2040
      Width           =   3255
   End
   Begin Image imgShip 
      Height          =   1455
      Left            =   240
      Top             =   120
      Width           =   1695
   End
End
' --------------------------------------------------------------------------
' VSCAN.FRM - Enemy ship visual scan report dialog
' --------------------------------------------------------------------------
DefInt A-Z
Dim mVa1A As Integer
Dim mVa1C As Integer
Dim mVa1E As Integer
Sub cmdCheck_Click ()
   If mVa1A = giGa1118 Then
      mVa1C = 1
      Ans = mVa1A
      cmdRefresh = True
      mVa1C = 0
   End If
End Sub

Sub cmdClose_Click ()





   Px(8) = Left
   Py(8) = Top
   Stat(8) = 0
   Unload frmVScan
   If Stat(7) = 1 Then gi1D92 = 1
End Sub

Sub cmdDATA_Click ()
   If Len(Dir$(gsGa11F2 + "vship.exe")) > 0 Then
      sT1$ = gsGa11F2 + "vship " + Str$(mVa1E)
      iV1 = Shell(sT1$, 1)
   End If
End Sub

Sub cmdNoteS_Click ()
   If Stat(13) <> 1 Then
      frmNoteS.Show
      Stat(13) = 1
   Else
      frmNoteS.cmdSave = True
      frmNoteS.SetFocus
   End If
   frmNoteS.Tag = Str(mVa1A)
   frmNoteS.cmdLoad = True
End Sub

Sub cmdRefresh_Click ()
   ShowVScan
   frmVScan.Show
   frmVScan.SetFocus
End Sub

Sub cmdUP_Click ()
   iV1 = giGa1092(mVa1A)
   iV2 = giGa10A8(mVa1A)
   i3 = mVa1A
   i4 = 0
   While i4 = 0 And i5 < 500
      i5 = i5 + 1
      i3 = i3 + 1
      If i3 > 500 Then i3 = 1
      If iV1 = giGa1092(i3) Then
         If iV2 = giGa10A8(i3) Then
            If giGa10BE(i3) > 0 Then
               i4 = i3
            End If
         End If
      End If
   Wend
   Ans = i4
   ShowVScan
   Sig 14
End Sub

Sub Form_Activate ()
   ShowVScan
   FormActive = 1
End Sub

Sub Form_KeyDown (KeyCode As Integer, Shift As Integer)


   If KeyCode = &H24 Then
     If frmRace.Visible = True Then frmRace.SetFocus
     If frmbutbar.Visible = True Then frmbutbar.SetFocus
   End If
   If KeyCode = &H1B Then
      cmdClose = True
   End If
End Sub

Sub Form_KeyPress (KeyAscii As Integer)
   sT1$ = LCase(Chr$(KeyAscii))
   If sT1$ = "g" Then cmdClose = True
   If sT1$ = "'" Then
      If Stat(13) <> 1 Then
         frmNoteS.Show
         Stat(13) = 1
      Else
         frmNoteS.cmdSave = True
         frmNoteS.SetFocus
      End If
      frmNoteS.Tag = Str(mVa1A)
      frmNoteS.cmdLoad = True
   End If
End Sub

Sub Form_Load ()
   frmVScan.Move Px(8), Py(8)
End Sub

Sub Form_Unload (Cancel As Integer)
   Px(8) = Left
   Py(8) = Top
   Stat(8) = 0
End Sub

' Sub ShowVScan - Show VScan
Sub ShowVScan ()




   If Ans > 0 And Ans <= 500 Then
      iV1 = Ans
      mVa1A = Ans
   Else
      Exit Sub
   End If
   If giGa10BE(iV1) = gi10EA Then
      If giGa10EC(iV1) > 0 Then
         ReadUnitRec giGa10EC(iV1)
         XLoadHul guGaE12.Hull, 1
         mVa1E = guGaE12.Hull
         lblIDnum = "ID:" + Str(iV1)
         lblID.Caption = guGaE80.Nm
         lblRace = Tribe(giGa10BE(iV1), 1)
         lblMass.Caption = "MASS:" + ZFmt(Str(giGa10D4(iV1))) + " kt"
         lblName.Caption = guGaE12.Nm
         lblWarp.Caption = "Warp:" + Str(guGaE12.Warp)
         lblX.Caption = "X:" + ZFmt(Str(guGaE12.XPosn))
         lblY.Caption = "Y:" + ZFmt(Str(guGaE12.YPosn))
         iV2 = guGaE12.XPosn
         i3 = guGaE12.YPosn
         GoSub L_dfc
         If i4 > -1 Then
            lblHeading.Caption = "Heading:" + Str(i4)
            gagHeading.Visible = True
            i5 = i4 + 90
            If i5 > 359 Then i5 = i5 - 360
            gagHeading.Value = i5
         Else
            gagHeading.Visible = False
            lblHeading.Caption = "Heading: UNKNOWN"
         End If
         i6 = guGaE80.Pic
         If guGaE12.Hull = 104 Then i6 = 152
         If guGaE12.Hull = 105 Then i6 = 153
         sT1$ = gsGa11F2 + "bmp\vpl" + LTrim$(Str(i6)) + ".BMP"
         If giG1B06 = False Then imgShip = LoadPicture(sT1$)
         If giGa1118 > 0 Then
            If giGa10EC(giGa1118) > 0 Then
               XLoadHul guDA4.Hull, 1
            End If
         End If
      End If
   Else
      i7 = 0
      For i8 = 1 To giGa11DE
         If guGaF50(i8).ID = iV1 Then
            i7 = i8
            mVa1E = guGaF50(i8).Hull
         End If
      Next i8
      If i7 > 0 Then
         If mVa1C = 0 Then
            lblName.Caption = guGaF50(i7).Nm
            XLoadHul guGaF50(i7).Hull, 1
            lblIDnum = "ID:" + Str(iV1)
            lblID.Caption = guGaE80.Nm
            lblRace = Tribe(giGa10BE(iV1), 1)
            lblX.Caption = "X:" + ZFmt(Str(guGaF50(i7).XPosn))
            lblY.Caption = "Y:" + ZFmt(Str(guGaF50(i7).YPosn))
            iV2 = guGaF50(i7).XPosn
            i3 = guGaF50(i7).YPosn
         End If
         lblMass.Caption = "MASS:" + ZFmt(Str(giGa10D4(iV1))) + " kt"
         lblWarp.Caption = "Warp:" + Str(guGaF50(i7).Warp)
         If guGaF50(i7).Heading > -1 Then
            gagHeading.Visible = True
            lblHeading.Caption = "Heading:" + Str(guGaF50(i7).Heading)
            i5 = guGaF50(i7).Heading + 90
            If i5 > 359 Then i5 = i5 - 360
            gagHeading.Value = i5
         Else
            gagHeading.Visible = False
            lblHeading.Caption = "Heading: UNKNOWN"
         End If
         i6 = guGaE80.Pic
         If guGaF50(i7).Hull = 104 Then i6 = 152
         If guGaF50(i7).Hull = 105 Then i6 = 153
         sT1$ = gsGa11F2 + "bmp\vpl" + LTrim$(Str(i6)) + ".BMP"
         If giG1B06 = False And mVa1C = 0 Then imgShip = LoadPicture(sT1$)
         If giGa1118 > 0 Then
            If giGa10EC(giGa1118) > 0 Then
               XLoadHul guDA4.Hull, 1
            End If
         End If
      Else
         Stat(8) = 0
         Unload frmVScan
      End If
   End If
   l1& = mVa1A
   TraceObj 2, l1&, i9
   If i9 = 1 Then
      ledNOTE.Visible = True
   Else
      ledNOTE.Visible = False
   End If
   i9 = 0
   For iV1 = 1 To giG1D70
      If iV2 = giGa1092(iV1) Then
         If i3 = giGa10A8(iV1) Then
            If giGa10BE(iV1) > 0 Then
               i9 = i9 + 1
            End If
         End If
      End If
   Next iV1
   If i9 > 1 Then
      cmdUP.Visible = True
   Else
      cmdUP.Visible = False
   End If
Exit Sub

L_dfc:
   f1! = guGaE12.XDis
   f2! = guGaE12.YDis
   If Abs(f1!) >= 1 Then
      f3! = Atn((Abs(f2!) / Abs(f1!))) * 57.296
   Else
      f3! = 90
   End If
   If f1! >= 0 Then
      If f2! >= 0 Then
         i4 = 90 - f3!
      Else
         i4 = 90 + f3!
      End If
   Else
      If f2! >= 0 Then
         i4 = 270 + f3!
      Else
         i4 = 270 - f3!
      End If
   End If
   If guGaE12.XDis = 0 And guGaE12.YDis = 0 Then i4 = -1
Return
End Sub

