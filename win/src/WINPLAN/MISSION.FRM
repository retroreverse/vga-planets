VERSION 2.00
Begin Form frmMIssion 
   BackColor       =   &H00FF0000&
   BorderStyle     =   3
   Caption         =   "Ship Mission"
   ClientHeight    =   6510
   ClientLeft      =   60
   ClientTop       =   375
   ClientWidth     =   8190
   ClipControls    =   0
   ControlBox      =   0
   Height          =   6915
   Icon            =   MISSION.FRX:0000
   Left            =   0
   LinkTopic       =   "Form1"
   MaxButton       =   0
   MinButton       =   0
   ScaleMode       =   3
   Top             =   30
   Width           =   8310
   Begin ListBox lstMissions 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FFFF&
      Height          =   3405
      Left            =   3840
      TabIndex        =   23
      Top             =   120
      Width           =   4215
   End
   Begin CommandButton cmdExt 
      Caption         =   "Extended Missions"
      Height          =   375
      Left            =   360
      TabIndex        =   22
      Top             =   6000
      Width           =   2895
   End
   Begin Frame Frame1 
      BackColor       =   &H00800000&
      ForeColor       =   &H00000000&
      Height          =   1695
      Left            =   3840
      TabIndex        =   16
      Top             =   4680
      Width           =   4215
      Begin silgEdit numMission1 
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   12
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   375
         Justification   =   MISSION.FRX:0004
         Left            =   2040
         TabIndex        =   18
         Text            =   " 20"
         Top             =   240
         Width           =   735
      End
      Begin silgEdit numMission2 
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   12
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   375
         Justification   =   MISSION.FRX:004A
         Left            =   2040
         TabIndex        =   19
         Text            =   " 0"
         Top             =   720
         Width           =   735
      End
      Begin silgEdit numMission3 
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   12
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   375
         Justification   =   MISSION.FRX:0090
         Left            =   2040
         TabIndex        =   20
         Text            =   " 0"
         Top             =   1200
         Width           =   735
      End
      Begin CommandButton cmdOK 
         Caption         =   "OK"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   375
         Left            =   3240
         TabIndex        =   17
         Top             =   1200
         Width           =   855
      End
      Begin Label Label4 
         Alignment       =   1
         BackStyle       =   0
         Caption         =   "M.I.T."
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   15
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H000000FF&
         Height          =   495
         Left            =   3000
         TabIndex        =   26
         Top             =   240
         Width           =   1095
      End
      Begin Label lblT 
         BackColor       =   &H0000FF00&
         BackStyle       =   0
         Caption         =   "Tow Number"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H000000FF&
         Height          =   375
         Left            =   120
         TabIndex        =   25
         Top             =   1200
         Width           =   1815
      End
      Begin Label lblI 
         BackColor       =   &H0000FF00&
         BackStyle       =   0
         Caption         =   "Intercept Number"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H000000FF&
         Height          =   375
         Left            =   120
         TabIndex        =   24
         Top             =   720
         Width           =   1815
      End
      Begin Label Label1 
         BackColor       =   &H00008000&
         BackStyle       =   0
         Caption         =   "Mission Number"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H000000FF&
         Height          =   375
         Left            =   120
         TabIndex        =   21
         Top             =   240
         Width           =   1815
      End
   End
   Begin CommandButton cmdMIssion 
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Index           =   14
      Left            =   120
      TabIndex        =   14
      Top             =   5160
      Width           =   3450
   End
   Begin CommandButton cmdMIssion 
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Index           =   13
      Left            =   120
      TabIndex        =   13
      Top             =   4800
      Width           =   3450
   End
   Begin CommandButton cmdMIssion 
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Index           =   12
      Left            =   120
      TabIndex        =   12
      Top             =   4440
      Width           =   3450
   End
   Begin CommandButton cmdMIssion 
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Index           =   11
      Left            =   120
      TabIndex        =   11
      Top             =   4080
      Width           =   3450
   End
   Begin CommandButton cmdMIssion 
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Index           =   10
      Left            =   120
      TabIndex        =   10
      Top             =   3720
      Width           =   3450
   End
   Begin CommandButton cmdMIssion 
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Index           =   9
      Left            =   120
      TabIndex        =   9
      Top             =   3360
      Width           =   3450
   End
   Begin CommandButton cmdMIssion 
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Index           =   8
      Left            =   120
      TabIndex        =   8
      Top             =   3000
      Width           =   3450
   End
   Begin CommandButton cmdMIssion 
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Index           =   7
      Left            =   120
      TabIndex        =   7
      Top             =   2640
      Width           =   3450
   End
   Begin CommandButton cmdMIssion 
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Index           =   6
      Left            =   120
      TabIndex        =   6
      Top             =   2280
      Width           =   3450
   End
   Begin CommandButton cmdMIssion 
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Index           =   5
      Left            =   120
      TabIndex        =   5
      Top             =   1920
      Width           =   3450
   End
   Begin CommandButton cmdMIssion 
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Index           =   4
      Left            =   120
      TabIndex        =   4
      Top             =   1560
      Width           =   3450
   End
   Begin CommandButton cmdMIssion 
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Index           =   3
      Left            =   120
      TabIndex        =   3
      Top             =   1200
      Width           =   3450
   End
   Begin CommandButton cmdMIssion 
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Index           =   15
      Left            =   120
      TabIndex        =   15
      Top             =   5520
      Width           =   3450
   End
   Begin CommandButton cmdMIssion 
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Index           =   2
      Left            =   120
      TabIndex        =   2
      Top             =   840
      Width           =   3450
   End
   Begin CommandButton cmdMIssion 
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Index           =   1
      Left            =   120
      TabIndex        =   1
      Top             =   480
      Width           =   3450
   End
   Begin CommandButton cmdMIssion 
      Caption         =   "No Mission"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Index           =   0
      Left            =   120
      TabIndex        =   0
      Top             =   120
      Width           =   3450
   End
   Begin Label ledTow 
      Alignment       =   2
      BackColor       =   &H0000FF00&
      Caption         =   "Tow Number Required"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Left            =   3840
      TabIndex        =   28
      Top             =   4200
      Visible         =   0
      Width           =   4215
   End
   Begin Label ledIntercept 
      Alignment       =   2
      BackColor       =   &H0000FF00&
      Caption         =   "Intercept Required"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Left            =   3840
      TabIndex        =   27
      Top             =   3720
      Visible         =   0
      Width           =   4215
   End
End
' --------------------------------------------------------------------------
' MISSION.FRM - Starship mission selection dialog
' --------------------------------------------------------------------------
DefInt A-Z
Sub cmdExt_Click ()
   If Width = 3825 Then
      Frame1.Enabled = True
      lstMissions.Enabled = True
      frmMIssion.Width = 8310
      InitMissionList
   Else
      Width = 3825
      Frame1.Enabled = False
      lstMissions.Enabled = False
   End If
End Sub

Sub cmdMIssion_Click (Index As Integer)
   Ans = Index
   frmMIssion.Hide
End Sub

Sub cmdOK_Click ()
   If numMission1.Value > 999 Then numMission1.Value = 999
   If numMission1.Value < 20 Then numMission1.Value = 20
   If numMission2.Value > 500 Then numMission2.Value = 500
   If numMission3.Value > 500 Then numMission3.Value = 500
   If numMission2.Value < 0 Then numMission2.Value = 0
   If numMission3.Value < 0 Then numMission3.Value = 0
   Ans = numMission1.Value
   NumV = numMission2.Value
   W2 = numMission3.Value
   frmMIssion.Hide
End Sub

Sub Form_Activate ()
   ShowMisDesc
   FormActive = 1
End Sub

Sub Form_Load ()
   frmMIssion.Width = 3825
End Sub

Sub lstMissions_Click ()
   x$ = lstMissions.List(lstMissions.ListIndex)
   l = lstMissions.ItemData(lstMissions.ListIndex)
   If (l And 1) Then
      ledIntercept.Visible = True
      lblI.BackStyle = 1
   Else
      ledIntercept.Visible = False
      lblI.BackStyle = 0
   End If
   If (l And 2) Then
      ledTow.Visible = True
      lblT.BackStyle = 1
   Else
      ledTow.Visible = False
      lblT.BackStyle = 0
   End If
   If Len(x$) > 3 Then
      For y = 1 To 3
         c$ = Mid$(x$, y, 1)
         If InStr("0123456789", c$) Then
            f$ = f$ + c$
         End If
       Next y
       d = Val(f$)
       If d >= 20 And d < 1000 Then
          numMission1.Value = d
       End If
    End If
End Sub

' Sub InitMissionList - Init Mission List
Sub InitMissionList ()
    Dim b As Long
    Dim e As Long

   ReDim flg(11) As Integer
   lstMissions.Clear
   x$ = gs11F6 + "MISSION.INI"
   If Len(Dir$(x$)) > 0 Then
      y = FreeFile
      Open x$ For Binary As #y
         b = LOF(y)
         c$ = String$(b, 0)
         Get #y, 1, c$
      Close #y
      d = 0
      For e = 1 To b
         f$ = Mid$(c$, e, 1)
         If f$ = "*" Then
            d = d Or 1
            f$ = " "
         End If
         If f$ = "#" Then
            d = d Or 2
            f$ = " "
         End If
         If f$ = Chr$(13) Then GoSub L_3da
         If f$ <> Chr$(13) And f$ <> Chr$(10) Then
            g$ = g$ + f$
         End If
      Next e
      If Len(g$) > 0 Then GoSub L_3da
   End If
   Exit Sub

L_3da:
   h = 1
   If Len(g$) > 0 Then
      For i = 1 To 11
         flg(i) = 0
      Next i
      For i = 1 To Len(g$)
         j$ = Mid$(g$, i, 1)
         If h = 2 Then
            If Val(j$) > 0 Then flg(Val(j$)) = 1
            If LCase(j$) = "a" Then flg(10) = 1
            If LCase(j$) = "b" Then flg(11) = 1
         End If
         If h = 1 Then
            If j$ = "/" Then
               h = 2
            Else
               k$ = k$ + j$
            End If
         End If
      Next i
      If h = 1 Or flg(gi10EA) = 1 Then
         lstMissions.AddItem k$
         lstMissions.ItemData(lstMissions.NewIndex) = d
      End If
      d = 0
      g$ = ""
      k$ = ""
   End If
Return
End Sub

' Sub ShowMisDesc - Show Mis Desc
Sub ShowMisDesc ()
















   For l = 0 To 15
      cmdMIssion(l).Caption = ShpOrd(l)
   Next l
   If guDA4.TorpNo > 0 Then
     cmdMIssion(3).Enabled = True
   Else
     cmdMIssion(3).Enabled = False
   End If
   If IsCloak(guDA4.Hull) Then
      cmdMIssion(10).Enabled = True
      cmdMIssion(10).Visible = True
   Else
      cmdMIssion(10).Enabled = False
      cmdMIssion(10).Visible = False
   End If
   cmdMIssion(9).Enabled = True
   y = 0
   Select Case gi1B5A(gi10EA)
      Case 4
         If guDA4.BeamNo = 0 Then y = 1
      Case 7
         If guDA4.TorpNo = 0 Then y = 1
      Case 9, 11
         If guDA4.Bays = 0 Then y = 1
   End Select
   If y = 1 Then cmdMIssion(9).Enabled = False
   InitMissionList
End Sub

