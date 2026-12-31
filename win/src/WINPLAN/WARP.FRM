VERSION 2.00
Begin Form frmWarp 
   BackColor       =   &H00FF0000&
   BorderStyle     =   3
   Caption         =   "WarpSpeed"
   ClientHeight    =   3810
   ClientLeft      =   75
   ClientTop       =   405
   ClientWidth     =   2010
   ControlBox      =   0
   Height          =   4215
   Icon            =   WARP.FRX:0000
   KeyPreview      =   -1
   Left            =   15
   LinkTopic       =   "Form1"
   MaxButton       =   0
   MinButton       =   0
   ScaleMode       =   3
   Top             =   60
   Width           =   2130
   Begin CommandButton cmdWarp 
      Caption         =   "Warp &9"
      Height          =   375
      Index           =   9
      Left            =   120
      TabIndex        =   9
      Top             =   3360
      Width           =   1815
   End
   Begin CommandButton cmdWarp 
      Caption         =   "Warp &8"
      Height          =   375
      Index           =   8
      Left            =   120
      TabIndex        =   8
      Top             =   3000
      Width           =   1815
   End
   Begin CommandButton cmdWarp 
      Caption         =   "Warp &7"
      Height          =   375
      Index           =   7
      Left            =   120
      TabIndex        =   7
      Top             =   2640
      Width           =   1815
   End
   Begin CommandButton cmdWarp 
      Caption         =   "Warp &6"
      Height          =   375
      Index           =   6
      Left            =   120
      TabIndex        =   6
      Top             =   2280
      Width           =   1815
   End
   Begin CommandButton cmdWarp 
      Caption         =   "Warp &5"
      Height          =   375
      Index           =   5
      Left            =   120
      TabIndex        =   5
      Top             =   1920
      Width           =   1815
   End
   Begin CommandButton cmdWarp 
      Caption         =   "Warp &4"
      Height          =   375
      Index           =   4
      Left            =   120
      TabIndex        =   4
      Top             =   1560
      Width           =   1815
   End
   Begin CommandButton cmdWarp 
      Caption         =   "Warp &3"
      Height          =   375
      Index           =   3
      Left            =   120
      TabIndex        =   3
      Top             =   1200
      Width           =   1815
   End
   Begin CommandButton cmdWarp 
      Caption         =   "Warp &2"
      Height          =   375
      Index           =   2
      Left            =   120
      TabIndex        =   2
      Top             =   840
      Width           =   1815
   End
   Begin CommandButton cmdWarp 
      Caption         =   "Warp &1"
      Height          =   375
      Index           =   1
      Left            =   120
      TabIndex        =   1
      Top             =   480
      Width           =   1815
   End
   Begin CommandButton cmdWarp 
      BackColor       =   &H000000FF&
      Caption         =   "Warp &0"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   8.25
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Index           =   0
      Left            =   120
      TabIndex        =   0
      Top             =   120
      Width           =   1815
   End
End
' --------------------------------------------------------------------------
' WARP.FRM - Starship warp speed selector dialog
' --------------------------------------------------------------------------
Sub cmdWarp_Click (Index As Integer)
   Ans = Index
   Sig 3
   Unload frmWarp
End Sub

Sub Form_Activate ()
   frmWarp.Move frmShip.Left + 4000, frmShip.Top
   FormActive = 1
End Sub

Sub Form_KeyPress (KeyAscii As Integer)
   x$ = LCase(Chr$(KeyAscii))
   Select Case x$
      Case "0"
         cmdWarp(0) = True
      Case "1"
         cmdWarp(1) = True
      Case "2"
         cmdWarp(2) = True
      Case "3"
         cmdWarp(3) = True
      Case "4"
         cmdWarp(4) = True
      Case "5"
         cmdWarp(5) = True
      Case "6"
         cmdWarp(6) = True
      Case "7"
         cmdWarp(7) = True
      Case "8"
         cmdWarp(8) = True
      Case "9"
         cmdWarp(9) = True
   End Select
End Sub

