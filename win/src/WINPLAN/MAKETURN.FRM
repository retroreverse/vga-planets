VERSION 2.00
Begin Form frmMakeTurn 
   BackColor       =   &H0000FF00&
   BorderStyle     =   1
   Caption         =   "PLANETS     MAKETURN"
   ClientHeight    =   3015
   ClientLeft      =   90
   ClientTop       =   345
   ClientWidth     =   6885
   ControlBox      =   0
   Height          =   3420
   Icon            =   MAKETURN.FRX:0000
   Left            =   30
   MaxButton       =   0
   MinButton       =   0
   ScaleMode       =   3
   Top             =   0
   Width           =   7005
   Begin TextBox txtMaketurn 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   2775
      Left            =   360
      MultiLine       =   -1
      TabIndex        =   0
      Top             =   120
      Width           =   6255
   End
End
' --------------------------------------------------------------------------
' MAKETURN.FRM - Turn file compilation progress window
' --------------------------------------------------------------------------
Sub Form_Load ()
    Dim x As Long
    Dim y As Long
   x = Screen.Width / 2 - .5 * frmMakeTurn.Width
   y = Screen.Height / 2 - .5 * frmMakeTurn.Height
   frmMakeTurn.Move x, y
End Sub

Sub Form_Unload (Cancel As Integer)
   Set frmMakeTurn = Nothing
End Sub

