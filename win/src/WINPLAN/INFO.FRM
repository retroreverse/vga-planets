VERSION 2.00
Begin Form frmINFO 
   BackColor       =   &H00C0C0C0&
   BorderStyle     =   1
   Caption         =   "Cargo Transfers"
   ClientHeight    =   3495
   ClientLeft      =   3150
   ClientTop       =   645
   ClientWidth     =   3945
   ControlBox      =   0
   Height          =   3900
   Icon            =   INFO.FRX:0000
   KeyPreview      =   -1
   Left            =   3090
   LinkTopic       =   "Form1"
   MaxButton       =   0
   MinButton       =   0
   ScaleMode       =   1
   Top             =   300
   Width           =   4065
   Begin CommandButton cmdGrab 
      Caption         =   "grab"
      Height          =   255
      Left            =   3360
      TabIndex        =   7
      Top             =   960
      Visible         =   0
      Width           =   495
   End
   Begin SSCommand cmdClose 
      Height          =   470
      Left            =   3120
      Picture         =   INFO.FRX:0302
      TabIndex        =   1
      Tag             =   "Goodbye"
      Top             =   3000
      Width           =   735
   End
   Begin Label lblTarget 
      BackStyle       =   0
      Caption         =   " "
      Height          =   255
      Left            =   120
      TabIndex        =   15
      Top             =   2640
      Width           =   3735
   End
   Begin Label lblC 
      BackStyle       =   0
      Caption         =   " "
      Height          =   255
      Left            =   1680
      TabIndex        =   14
      Top             =   2280
      Width           =   1455
   End
   Begin Label lblS 
      BackStyle       =   0
      Caption         =   " "
      Height          =   255
      Left            =   1680
      TabIndex        =   13
      Top             =   1920
      Width           =   1455
   End
   Begin Label lblM 
      BackStyle       =   0
      Caption         =   " "
      Height          =   255
      Left            =   1680
      TabIndex        =   12
      Top             =   1560
      Width           =   1455
   End
   Begin Label lblT 
      BackStyle       =   0
      Caption         =   " "
      Height          =   255
      Left            =   1680
      TabIndex        =   11
      Top             =   1200
      Width           =   1455
   End
   Begin Label lblD 
      BackStyle       =   0
      Caption         =   " "
      Height          =   255
      Left            =   1680
      TabIndex        =   10
      Top             =   840
      Width           =   1455
   End
   Begin Label lblN 
      BackStyle       =   0
      Height          =   255
      Left            =   1680
      TabIndex        =   9
      Top             =   480
      Width           =   1455
   End
   Begin Label lblStatus 
      BackStyle       =   0
      Height          =   255
      Left            =   120
      TabIndex        =   8
      Top             =   120
      Width           =   3735
   End
   Begin Label Label 
      BackStyle       =   0
      Caption         =   "Colonists"
      Height          =   255
      Index           =   5
      Left            =   120
      TabIndex        =   6
      Top             =   2280
      Width           =   1455
   End
   Begin Label Label 
      BackStyle       =   0
      Caption         =   "Supplies"
      Height          =   255
      Index           =   4
      Left            =   120
      TabIndex        =   5
      Top             =   1920
      Width           =   1335
   End
   Begin Label Label 
      BackStyle       =   0
      Caption         =   "Molybdenum"
      Height          =   255
      Index           =   3
      Left            =   120
      TabIndex        =   4
      Top             =   1560
      Width           =   1335
   End
   Begin Label Label 
      BackStyle       =   0
      Caption         =   "Tritanium"
      Height          =   255
      Index           =   2
      Left            =   120
      TabIndex        =   3
      Top             =   1200
      Width           =   1335
   End
   Begin Label Label 
      BackStyle       =   0
      Caption         =   "Duranium"
      Height          =   255
      Index           =   1
      Left            =   120
      TabIndex        =   2
      Top             =   840
      Width           =   1335
   End
   Begin Label Label 
      BackStyle       =   0
      Caption         =   "Neutronium"
      Height          =   255
      Index           =   0
      Left            =   120
      TabIndex        =   0
      Top             =   480
      Width           =   1335
   End
End
' --------------------------------------------------------------------------
' INFO.FRM - About / registration information dialog
' --------------------------------------------------------------------------
Sub cmdClose_Click ()
   frmINFO.Hide
End Sub

Sub cmdGrab_Click ()
   If guDA4.TransShipID > 0 Then
      lblStatus = "Ship to ship transfer"
      lblTarget = "Ship #" + Str$(guDA4.ID) + " to Ship #" + Str$(guDA4.TransShipID)
      lblN = guDA4.XferNe
      lblD = guDA4.XferDu
      lblT = guDA4.XferTr
      lblM = guDA4.XferMo
      lblS = guDA4.XferSu
      lblC = guDA4.XferCo
   Else
      If guDA4.UnloadID > 0 Then
         lblStatus = "Ship to planet transfer"
         lblTarget = "Ship #" + Str$(guDA4.ID) + " to Planet #" + Str$(guDA4.UnloadID)
         lblN = guDA4.UNe
         lblD = guDA4.UDu
         lblT = guDA4.UTr
         lblM = guDA4.UMo
         lblS = guDA4.USu
         lblC = guDA4.UClan
      Else
         lblStatus = "No transfers are active"
         lblN = " 0"
         lblD = " 0"
         lblT = " 0"
         lblM = " 0"
         lblS = " 0"
         lblC = " 0"
      End If
   End If
End Sub

Sub Form_KeyPress (KeyAscii As Integer)
   s1$ = LCase(Chr$(KeyAscii))
   If s1$ = "g" Then cmdClose = True
End Sub

Sub Form_Load ()
   Left = frmShip.Left + 3090
   Top = frmShip.Top + 300
End Sub

