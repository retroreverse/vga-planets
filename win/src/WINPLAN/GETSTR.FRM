VERSION 2.00
Begin Form frmGetStr 
   BackColor       =   &H00FF8080&
   BorderStyle     =   3
   Caption         =   "Enter Data"
   ClientHeight    =   1665
   ClientLeft      =   105
   ClientTop       =   420
   ClientWidth     =   6885
   ControlBox      =   0
   Height          =   2070
   Icon            =   GETSTR.FRX:0000
   Left            =   45
   LinkTopic       =   "Form1"
   MaxButton       =   0
   MinButton       =   0
   ScaleMode       =   3
   Top             =   75
   Width           =   7005
   Begin sitxEdit txtText 
      BackColor       =   &H00404040&
      CharacterTable  =   GETSTR.FRX:004A
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FFFF&
      Height          =   495
      Justification   =   GETSTR.FRX:0004
      Left            =   480
      Mask            =   GETSTR.FRX:004C
      TabIndex        =   1
      Top             =   840
      Width           =   4815
   End
   Begin CommandButton cmdCancel 
      Caption         =   "&Cancel"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Left            =   5520
      TabIndex        =   3
      Top             =   600
      Width           =   1095
   End
   Begin CommandButton cmdEnter 
      Caption         =   "&Enter"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   495
      Left            =   5520
      TabIndex        =   2
      Top             =   1080
      Width           =   1095
   End
   Begin Label lblText 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   375
      Left            =   120
      TabIndex        =   0
      Top             =   120
      Width           =   6615
   End
End
' --------------------------------------------------------------------------
' GETSTR.FRM - Generic string input prompt dialog
' --------------------------------------------------------------------------
Sub cmdCancel_Click ()
   MsgTxt = DefText
   Unload frmGetStr
End Sub

Sub cmdEnter_Click ()
   MsgTxt = txtText.Text
   Unload frmGetStr
End Sub

Sub Form_Activate ()
   lblText = MsgTxt
   txtText.Text = DefText
   txtText.MaxCharacters = Ans
   txtText.SetFocus
End Sub

Sub Form_Load ()
    Dim x As Long
    Dim y As Long
   x = Screen.Width / 2 - frmGetStr.Width / 2
   y = Screen.Height / 2 - frmGetStr.Height / 2
   frmGetStr.Move x, y
   frmGetStr.Caption = "Enter Data"
End Sub

Sub txtText_GotFocus ()
   txtText.SelStart = 0
   txtText.SelLength = Len(txtText.Text)
End Sub

Sub txtText_KeyPress (KeyAscii As Integer)
   If KeyAscii = 13 Then cmdEnter = True
End Sub

