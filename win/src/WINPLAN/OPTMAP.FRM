VERSION 2.00
Begin Form frmOptionMap 
   BackColor       =   &H00C0C0C0&
   Caption         =   "Map Options"
   ClientHeight    =   4905
   ClientLeft      =   1530
   ClientTop       =   660
   ClientWidth     =   5010
   Height          =   5310
   Icon            =   OPTMAP.FRX:0000
   Left            =   1470
   LinkTopic       =   "Form1"
   ScaleMode       =   1
   Top             =   315
   Width           =   5130
   Begin CommandButton cmdSetColor 
      Caption         =   "set"
      Height          =   255
      Left            =   -120
      TabIndex        =   17
      Top             =   5160
      Visible         =   0
      Width           =   375
   End
   Begin Frame Frame1 
      BackColor       =   &H00C0C0C0&
      Height          =   3615
      Left            =   240
      TabIndex        =   15
      Top             =   1200
      Width           =   3495
      Begin Label Label1 
         BackColor       =   &H00C0C0C0&
         Caption         =   "Enemy Ship Mapping Colors"
         Height          =   255
         Left            =   240
         TabIndex        =   4
         Top             =   240
         Width           =   2895
      End
      Begin Label lblRace 
         BackColor       =   &H00400000&
         Height          =   255
         Index           =   10
         Left            =   240
         TabIndex        =   5
         Top             =   2760
         Width           =   3015
      End
      Begin Label lblRace 
         BackColor       =   &H00400000&
         Height          =   255
         Index           =   9
         Left            =   240
         TabIndex        =   6
         Top             =   2520
         Width           =   3015
      End
      Begin Label lblRace 
         BackColor       =   &H00400000&
         Height          =   255
         Index           =   8
         Left            =   240
         TabIndex        =   7
         Top             =   2280
         Width           =   3015
      End
      Begin Label lblRace 
         BackColor       =   &H00400000&
         Height          =   255
         Index           =   7
         Left            =   240
         TabIndex        =   8
         Top             =   2040
         Width           =   3015
      End
      Begin Label lblRace 
         BackColor       =   &H00400000&
         Height          =   255
         Index           =   6
         Left            =   240
         TabIndex        =   9
         Top             =   1800
         Width           =   3015
      End
      Begin Label lblRace 
         BackColor       =   &H00400000&
         Height          =   255
         Index           =   5
         Left            =   240
         TabIndex        =   10
         Top             =   1560
         Width           =   3015
      End
      Begin Label lblRace 
         BackColor       =   &H00400000&
         Height          =   255
         Index           =   4
         Left            =   240
         TabIndex        =   11
         Top             =   1320
         Width           =   3015
      End
      Begin Label lblRace 
         BackColor       =   &H00400000&
         Height          =   255
         Index           =   3
         Left            =   240
         TabIndex        =   12
         Top             =   1080
         Width           =   3015
      End
      Begin Label lblRace 
         BackColor       =   &H00400000&
         Height          =   255
         Index           =   2
         Left            =   240
         TabIndex        =   13
         Top             =   840
         Width           =   3015
      End
      Begin Label lblRace 
         BackColor       =   &H00400000&
         Height          =   255
         Index           =   1
         Left            =   240
         TabIndex        =   14
         Top             =   600
         Width           =   3015
      End
      Begin Label lblRace 
         BackColor       =   &H00400000&
         Height          =   255
         Index           =   11
         Left            =   240
         TabIndex        =   16
         Top             =   3000
         Width           =   3015
      End
   End
   Begin SSCommand cmdClose 
      Height          =   615
      Left            =   3840
      Picture         =   OPTMAP.FRX:0302
      TabIndex        =   3
      Top             =   4200
      Width           =   975
   End
   Begin Frame Frame6 
      BackColor       =   &H00C0C0C0&
      Height          =   975
      Left            =   240
      TabIndex        =   0
      Top             =   120
      Width           =   3375
      Begin SSCheck chkShowMines 
         Caption         =   "Ship Map Shows Mines / Ions"
         ForeColor       =   &H00000000&
         Height          =   255
         Left            =   120
         TabIndex        =   2
         Top             =   240
         Value           =   -1
         Width           =   3135
      End
      Begin SSCheck chkFillMines 
         Caption         =   "Color In Mines / Ions "
         ForeColor       =   &H00000000&
         Height          =   255
         Left            =   120
         TabIndex        =   1
         Top             =   600
         Value           =   -1
         Width           =   3135
      End
   End
End
' --------------------------------------------------------------------------
' OPTMAP.FRM - Starmap overlay and grid display options dialog
' --------------------------------------------------------------------------
DefInt A-Z
Dim mVarI0000001A As Integer
Sub chkFillMines_Click (Value As Integer)
   giG1B0C = Value
End Sub

Sub chkShowMines_Click (Value As Integer)
   giG1B0E = Value
End Sub

Sub cmdClose_Click ()
   If Stat(7) = 1 Then gi1D92 = 1
   Unload frmOptionMap
End Sub

Sub cmdSetColor_Click ()
   If Ans >= 0 And Ans <= 15 And mVarI0000001A > 0 Then
      lblRace(mVarI0000001A).ForeColor = QBColor(Ans)
      giG1B14(mVarI0000001A) = Ans
   End If
End Sub

Sub Form_Activate ()
   FormActive = 1
End Sub

Sub Form_Load ()
   If giG1B0C Then
      chkFillMines.Value = True
   Else
      chkFillMines.Value = False
   End If
   If giG1B0E Then
      chkShowMines.Value = True
   Else
      chkShowMines.Value = False
   End If
   For iValue0001 = 1 To 11
      lblRace(iValue0001).Caption = Tribe(iValue0001, 1)
      lblRace(iValue0001).ForeColor = QBColor(giG1B14(iValue0001))
   Next iValue0001
   Stat(25) = 1
End Sub

Sub Form_Unload (Cancel As Integer)
   Stat(25) = 0
End Sub

Sub lblRace_Click (Index As Integer)
   frmColor.Show
   frmColor.Tag = "frmOptionMapX"
   mVarI0000001A = Index
End Sub

