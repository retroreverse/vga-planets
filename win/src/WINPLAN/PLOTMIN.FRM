VERSION 2.00
Begin Form frmPlotMineral 
   BackColor       =   &H00400000&
   BorderStyle     =   3
   Caption         =   "Plot Minerals"
   ClientHeight    =   2640
   ClientLeft      =   45
   ClientTop       =   375
   ClientWidth     =   5025
   ClipControls    =   0
   ControlBox      =   0
   Height          =   3045
   Icon            =   PLOTMIN.FRX:0000
   KeyPreview      =   -1
   Left            =   -15
   LinkTopic       =   "Form1"
   MaxButton       =   0
   MinButton       =   0
   ScaleMode       =   3
   Top             =   30
   Width           =   5145
   Begin CommandButton cmdHelp 
      Caption         =   "&Help"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Left            =   3600
      TabIndex        =   20
      Top             =   1320
      Width           =   1215
   End
   Begin CommandButton cmdOK 
      Caption         =   "&OK"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   495
      Left            =   3480
      TabIndex        =   21
      Top             =   2040
      Width           =   1455
   End
   Begin SSPanel Panel3D2 
      BevelInner      =   2
      ForeColor       =   &H00FFFFFF&
      Height          =   975
      Left            =   3480
      TabIndex        =   23
      Top             =   120
      Width           =   1455
      Begin SSOption optBoth 
         Caption         =   "Both"
         ForeColor       =   &H00000000&
         Height          =   255
         Left            =   120
         TabIndex        =   19
         TabStop         =   0
         Top             =   600
         Width           =   1215
      End
      Begin SSOption optGround 
         Caption         =   "Ground"
         ForeColor       =   &H00000000&
         Height          =   255
         Left            =   120
         TabIndex        =   18
         TabStop         =   0
         Top             =   360
         Width           =   1215
      End
      Begin SSOption optSurface 
         Caption         =   "Surface"
         ForeColor       =   &H00000000&
         Height          =   255
         Left            =   120
         TabIndex        =   17
         Top             =   120
         Value           =   -1
         Width           =   1215
      End
   End
   Begin SSPanel Panel3D1 
      BevelInner      =   2
      ForeColor       =   &H00FFFFFF&
      Height          =   2415
      Left            =   120
      TabIndex        =   0
      Top             =   120
      Width           =   3255
      Begin SSCheck chkT 
         ForeColor       =   &H00000000&
         Height          =   255
         Index           =   7
         Left            =   1800
         TabIndex        =   16
         Top             =   1920
         Value           =   -1
         Width           =   1335
      End
      Begin SSCheck chkT 
         ForeColor       =   &H00000000&
         Height          =   255
         Index           =   6
         Left            =   1800
         TabIndex        =   15
         Top             =   1680
         Value           =   -1
         Width           =   1335
      End
      Begin SSCheck chkT 
         ForeColor       =   &H00000000&
         Height          =   255
         Index           =   5
         Left            =   1800
         TabIndex        =   14
         Top             =   1440
         Value           =   -1
         Width           =   1335
      End
      Begin SSCheck chkT 
         ForeColor       =   &H00000000&
         Height          =   255
         Index           =   4
         Left            =   1800
         TabIndex        =   13
         Top             =   1200
         Value           =   -1
         Width           =   1335
      End
      Begin SSCheck chkT 
         ForeColor       =   &H00000000&
         Height          =   255
         Index           =   3
         Left            =   1800
         TabIndex        =   12
         Top             =   960
         Value           =   -1
         Width           =   1335
      End
      Begin SSOption optE 
         Caption         =   "None"
         ForeColor       =   &H00000000&
         Height          =   255
         Index           =   9
         Left            =   120
         TabIndex        =   11
         Top             =   2040
         Value           =   -1
         Width           =   1215
      End
      Begin SSCheck chkT 
         ForeColor       =   &H00000000&
         Height          =   255
         Index           =   2
         Left            =   1800
         TabIndex        =   10
         Top             =   720
         Width           =   1335
      End
      Begin SSCheck chkT 
         ForeColor       =   &H00000000&
         Height          =   255
         Index           =   1
         Left            =   1800
         TabIndex        =   9
         Top             =   480
         Width           =   1335
      End
      Begin SSOption optE 
         Caption         =   "Natives"
         ForeColor       =   &H00000000&
         Height          =   255
         Index           =   8
         Left            =   120
         TabIndex        =   8
         TabStop         =   0
         Top             =   1800
         Width           =   1335
      End
      Begin SSOption optE 
         Caption         =   "Colonists"
         ForeColor       =   &H00000000&
         Height          =   255
         Index           =   7
         Left            =   120
         TabIndex        =   7
         TabStop         =   0
         Top             =   1560
         Width           =   1335
      End
      Begin SSOption optE 
         Caption         =   "Supplies"
         ForeColor       =   &H00000000&
         Height          =   255
         Index           =   6
         Left            =   120
         TabIndex        =   6
         TabStop         =   0
         Top             =   1320
         Width           =   1095
      End
      Begin SSOption optE 
         Caption         =   "Credits"
         ForeColor       =   &H00000000&
         Height          =   255
         Index           =   5
         Left            =   120
         TabIndex        =   5
         TabStop         =   0
         Top             =   1080
         Width           =   1215
      End
      Begin SSOption optE 
         Caption         =   "Molybdenum"
         ForeColor       =   &H00000000&
         Height          =   255
         Index           =   4
         Left            =   120
         TabIndex        =   4
         TabStop         =   0
         Top             =   840
         Width           =   1335
      End
      Begin SSOption optE 
         Caption         =   "Tritanium"
         ForeColor       =   &H00000000&
         Height          =   255
         Index           =   3
         Left            =   120
         TabIndex        =   3
         TabStop         =   0
         Top             =   600
         Width           =   1335
      End
      Begin SSOption optE 
         Caption         =   "Duranium"
         ForeColor       =   &H00000000&
         Height          =   255
         Index           =   2
         Left            =   120
         TabIndex        =   2
         TabStop         =   0
         Top             =   360
         Width           =   1335
      End
      Begin SSOption optE 
         Caption         =   "Neutronium"
         ForeColor       =   &H00000000&
         Height          =   255
         Index           =   1
         Left            =   120
         TabIndex        =   1
         TabStop         =   0
         Top             =   120
         Width           =   1335
      End
      Begin Label Label1 
         BackColor       =   &H00C0C0C0&
         Caption         =   "Trigger Levels"
         ForeColor       =   &H00FF0000&
         Height          =   255
         Left            =   1800
         TabIndex        =   22
         Top             =   240
         Width           =   1335
      End
   End
End
' --------------------------------------------------------------------------
' PLOTMIN.FRM - Planet mineral bar chart display
' --------------------------------------------------------------------------
DefInt A-Z
Sub cmdHelp_Click ()
   DoHp Minerals
End Sub

Sub cmdOK_Click ()
   If optSurface.Value = True Then giG14E0 = 1
   If optGround.Value = True Then giG14E0 = 2
   If optBoth.Value = True Then giG14E0 = 3
   For iV1 = 1 To 7
      If chkT(iV1).Value = False Then glG14C8(iV1) = 0
   Next iV1
   ShowMinPlot
   Unload frmPlotMineral
End Sub

Sub Form_Activate ()
   FormActive = 1
End Sub

Sub Form_KeyPress (KeyAscii As Integer)
   sT1$ = LCase(Chr$(KeyAscii))
   If sT1$ = "h" Then cmdHelp = True
   If sT1$ = "o" Then cmdOK = True
End Sub

Sub Form_Load ()
   If giG14DE = 0 Then giG14DE = 9
   UpdMinBars Int(giG14DE)
   iV1 = Screen.Width / 2
   If frmChartPan.Left > iV1 Then
      iV2 = frmChartPan.Left - frmPlotMineral.Width
   Else
      iV2 = frmChartPan.Left + frmChartPan.Width
   End If
End Sub

Sub Form_Unload (Cancel As Integer)
   Set frmPlotMineral = Nothing
End Sub

Sub optE_Click (Index As Integer, Value As Integer)
   If Ans = -99 Then Exit Sub
   UpdMinBars Index
End Sub

' Sub ShowMinPlot - Show Min Plot
Sub ShowMinPlot ()
    Dim l1 As Long
   For iV1 = 1 To 500
      If giGa1078(iV1) = gi10EA Then
         ReadShipMod giGa1102(iV1)
         l1 = 0
         Select Case giG14DE
            Case 1
               Select Case giG14E0
                  Case 1
                     l1 = guGaC10.Neut
                  Case 2
                     l1 = guGaC10.GNeu
                  Case 3
                     l1 = guGaC10.Neut + guGaC10.GNeu
               End Select
               frmChartPan.lblPlot = "Neutronium"
            Case 2
               Select Case giG14E0
                  Case 1
                     l1 = guGaC10.Dura
                  Case 2
                     l1 = guGaC10.GDur
                  Case 3
                     l1 = guGaC10.Dura + guGaC10.GDur
               End Select
               frmChartPan.lblPlot = "Duranium"
            Case 3
               Select Case giG14E0
                  Case 1
                     l1 = guGaC10.Trit
                  Case 2
                     l1 = guGaC10.GTri
                  Case 3
                     l1 = guGaC10.Trit + guGaC10.GTri
               End Select
               frmChartPan.lblPlot = "Tritanium"
            Case 4
               Select Case giG14E0
                  Case 1
                     l1 = guGaC10.Moly
                  Case 2
                     l1 = guGaC10.GMol
                  Case 3
                     l1 = guGaC10.Moly + guGaC10.GMol
               End Select
               frmChartPan.lblPlot = "Molybdenum"
            Case 5
               l1 = guGaC10.Money
               frmChartPan.lblPlot = "Credits"
            Case 6
               l1 = guGaC10.Supp
               frmChartPan.lblPlot = "Supplies"
            Case 7
               l1 = guGaC10.Clan
               frmChartPan.lblPlot = "Colonists"
            Case 8
               l1 = guGaC10.Native
               frmChartPan.lblPlot = "Natives"
            Case 9
               frmChartPan.lblPlot = ""
         End Select
         glG14B2(iV1) = l1
      End If
   Next iV1
End Sub

' Sub UpdMinBars - Upd Min Bars
Sub UpdMinBars (pi1 As Integer)


   If pi1% > 0 And pi1% < 9 Then
      For iV2 = 1 To 7
         If glG14C8(iV2) > 0 Then chkT(iV2).Value = True
      Next iV2
      Ans = -99
      optE(pi1%).Value = True
      Ans = 0
   End If
   Select Case giG14E0
      Case 1
         optSurface.Value = True
      Case 2
         optGround.Value = True
      Case 3
         optBoth.Value = True
   End Select
   Select Case pi1%
      Case 1, 2, 3, 4, 6
         glG14C8(1) = 50
         glG14C8(2) = 100
         glG14C8(3) = 500
         glG14C8(4) = 1000
         glG14C8(5) = 5000
         glG14C8(6) = 10000
         glG14C8(7) = 20000
         sT1$ = " kt"
      Case 5
         glG14C8(1) = 100
         glG14C8(2) = 200
         glG14C8(3) = 1000
         glG14C8(4) = 5000
         glG14C8(5) = 10000
         glG14C8(6) = 20000
         glG14C8(7) = 50000
         sT1$ = " credits"
      Case 7, 8
         glG14C8(1) = 10
         glG14C8(2) = 50
         glG14C8(3) = 100
         glG14C8(4) = 1000
         glG14C8(5) = 2500
         glG14C8(6) = 5000
         glG14C8(7) = 9000
         sT1$ = " clans"
   End Select
   Select Case pi1%
      Case 1, 2, 3, 4, 9
         optGround.Enabled = True
         optBoth.Enabled = True
      Case 5, 6, 7, 8
         optSurface.Value = True
         optGround.Enabled = False
         optBoth.Enabled = False
   End Select
   giG14DE = pi1%
   If giG14DE > 0 And giG14DE < 9 Then
      For iV2 = 1 To 7
         chkT(iV2).Caption = Str(glG14C8(iV2)) + sT1$
      Next iV2
   Else
      For iV2 = 1 To 7
         chkT(iV2).Caption = ""
      Next iV2
   End If
End Sub

