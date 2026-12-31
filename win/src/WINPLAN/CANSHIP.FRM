VERSION 2.00
Begin Form frmCancelShip 
   BackColor       =   &H0080FFFF&
   BorderStyle     =   3
   Caption         =   "Warning"
   ClientHeight    =   2535
   ClientLeft      =   105
   ClientTop       =   405
   ClientWidth     =   4980
   ControlBox      =   0
   Height          =   2940
   Icon            =   CANSHIP.FRX:0000
   Left            =   45
   LinkTopic       =   "Form1"
   MaxButton       =   0
   MinButton       =   0
   ScaleMode       =   1
   Top             =   60
   Width           =   5100
   Begin CommandButton cmdBuild 
      Caption         =   "&Build Another Ship Instead"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   495
      Left            =   600
      TabIndex        =   2
      Top             =   1800
      Width           =   3735
   End
   Begin CommandButton cmdContinue 
      Caption         =   "&Continue Building Current Ship"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   495
      Left            =   600
      TabIndex        =   1
      Top             =   1080
      Width           =   3735
   End
   Begin Label lblShip 
      BackStyle       =   0
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FF0000&
      Height          =   255
      Left            =   240
      TabIndex        =   3
      Top             =   600
      Width           =   4455
   End
   Begin Label Label1 
      BackStyle       =   0
      Caption         =   "A ship is currently under construction at this starbase."
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FF0000&
      Height          =   255
      Left            =   240
      TabIndex        =   0
      Top             =   120
      Width           =   4575
   End
End
' --------------------------------------------------------------------------
' CANSHIP.FRM - Cancel starbase ship build order confirmation dialog
' --------------------------------------------------------------------------
Sub cmdBuild_Click ()
   Ans = 2
   Unload frmCancelShip
End Sub

Sub cmdContinue_Click ()
   Ans = 1
   Unload frmCancelShip
End Sub

Sub Form_KeyPress (KeyAscii As Integer)
   sTe1$ = LCase(Chr$(KeyAscii))
   If sTe1$ = "c" Then cmdContinue = True
   If sTe1$ = "b" Then cmdBuild = True
End Sub

Sub Form_Load ()
   lblShip.Caption = "Hull Type: " + gu11A6(giGa115C(Base1.BuildHull)).Nm
   frmCancelShip.Caption = "Warning"
End Sub

