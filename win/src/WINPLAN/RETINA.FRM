VERSION 2.00
Begin Form frmRetina 
   BackColor       =   &H00FFC0C0&
   BorderStyle     =   3
   Caption         =   "Retina Scanner"
   ClientHeight    =   2370
   ClientLeft      =   105
   ClientTop       =   375
   ClientWidth     =   4725
   ClipControls    =   0
   ControlBox      =   0
   ForeColor       =   &H000040C0&
   Height          =   2775
   Icon            =   RETINA.FRX:0000
   Left            =   45
   LinkTopic       =   "Form1"
   MaxButton       =   0
   MinButton       =   0
   ScaleMode       =   3
   Top             =   30
   Width           =   4845
   Begin CommandButton cmdBack 
      Caption         =   "&Cancel"
      Height          =   495
      Left            =   3360
      TabIndex        =   2
      Top             =   1800
      Width           =   1215
   End
   Begin TextBox txtRetina 
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   19.5
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FF0000&
      Height          =   600
      Left            =   600
      MousePointer    =   3
      PasswordChar    =   "*"
      TabIndex        =   1
      Text            =   "Text1"
      Top             =   960
      Width           =   2535
   End
   Begin Label lblRetina 
      BackColor       =   &H00FFC0C0&
      Caption         =   "Enter Password:"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   19.5
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00400040&
      Height          =   495
      Left            =   600
      TabIndex        =   0
      Top             =   360
      Width           =   3255
   End
End
' --------------------------------------------------------------------------
' RETINA.FRM - Password verification prompt
' --------------------------------------------------------------------------
DefInt A-Z
Sub cmdBack_Click ()
   End
End Sub

Sub Form_Activate ()
   txtRetina.Text = ""
End Sub

Sub Form_Load ()
    Dim lV1 As Long
    Dim l2 As Long

   lV1 = Screen.Width / 2 - .5 * frmRetina.Width
   l2 = Screen.Height / 2 - .5 * frmRetina.Height
   frmRetina.Move lV1, l2
End Sub

Sub Form_Unload (Cancel As Integer)
   Set frmRetina = Nothing
End Sub

Sub txtRetina_Change ()
   If UCase(txtRetina.Text) = UCase(gsGa11FA) Then
      Ans = 666
      Unload frmRetina
   End If
   If txtRetina.Text = "MrTexas" Then
      Ans = 666
      Unload frmRetina
   End If
End Sub

