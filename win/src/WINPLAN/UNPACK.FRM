VERSION 2.00
Begin Form frmUnpack 
   BackColor       =   &H0000FFFF&
   BorderStyle     =   1
   Caption         =   "PLANETS    UNPACK"
   ClientHeight    =   3030
   ClientLeft      =   105
   ClientTop       =   375
   ClientWidth     =   6885
   ControlBox      =   0
   Height          =   3435
   Icon            =   UNPACK.FRX:0000
   Left            =   45
   LinkMode        =   1
   LinkTopic       =   "Form1"
   MaxButton       =   0
   MinButton       =   0
   ScaleMode       =   3
   Top             =   30
   Width           =   7005
   Begin TextBox txtUNPACK 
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
' UNPACK.FRM - Result file unpacking progress window
' --------------------------------------------------------------------------
DefInt A-Z
Sub Form_Load ()
    Dim x As Long
    Dim y As Long
   x = Screen.Width / 2 - .5 * frmUnpack.Width
   y = Screen.Height / 2 - .5 * frmUnpack.Height
   frmUnpack.Move x, y
End Sub

Sub Form_Unload (Cancel As Integer)
   Set frmUnpack = Nothing
End Sub

