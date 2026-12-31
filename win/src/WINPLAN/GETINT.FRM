VERSION 2.00
Begin Form frmGetInt 
   BackColor       =   &H00FF8080&
   BorderStyle     =   3
   Caption         =   "Enter Data"
   ClientHeight    =   1575
   ClientLeft      =   60
   ClientTop       =   390
   ClientWidth     =   6885
   ClipControls    =   0
   ControlBox      =   0
   Height          =   1980
   Icon            =   GETINT.FRX:0000
   Left            =   0
   LinkTopic       =   "Form2"
   MaxButton       =   0
   MinButton       =   0
   ScaleMode       =   3
   Top             =   45
   Width           =   7005
   Begin silgEdit number 
      BackColor       =   &H00404040&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   15.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H000000FF&
      Height          =   495
      Justification   =   GETINT.FRX:0004
      Left            =   1800
      TabIndex        =   1
      Top             =   840
      Width           =   3255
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
      Top             =   840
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
' GETINT.FRM - Generic integer input prompt dialog
' --------------------------------------------------------------------------
Sub cmdEnter_Click ()
    NumV = number.Value
    frmGetInt.Hide
End Sub

Sub Form_Activate ()
  lblText.Caption = MsgTxt
  number.SetFocus
  number.Value = 0
End Sub

Sub Form_Load ()
   frmGetInt.Caption = "Enter Data"
End Sub

Sub number_KeyDown (KeyCode As Integer, Shift As Integer)
   If number.Value > 32000 Then number.Value = 32000
   If number.Value < -32000 Then number.Value = -32000
   If KeyCode = 13 Or KeyCode = &H1B Then
      If number.Value > 32000 Then number.Value = 32000
      If number.Value < -32000 Then number.Value = -32000
      NumV = number.Value
      frmGetInt.Hide
   End If
End Sub

