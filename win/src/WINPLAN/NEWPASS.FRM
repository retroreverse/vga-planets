VERSION 2.00
Begin Form frmNewPass 
   BackColor       =   &H00C0C0C0&
   BorderStyle     =   3
   Caption         =   "New Password"
   ClientHeight    =   2460
   ClientLeft      =   90
   ClientTop       =   375
   ClientWidth     =   4050
   ControlBox      =   0
   Height          =   2865
   Icon            =   NEWPASS.FRX:0000
   Left            =   30
   LinkTopic       =   "Form1"
   MaxButton       =   0
   MinButton       =   0
   ScaleMode       =   3
   Top             =   30
   Width           =   4170
   Begin CommandButton cmdOK 
      Caption         =   "&OK"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   15
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   495
      Left            =   720
      TabIndex        =   4
      Top             =   1320
      Width           =   2535
   End
   Begin CommandButton cmdNoPassword 
      Caption         =   "&No Password"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Left            =   240
      TabIndex        =   3
      Top             =   1920
      Width           =   1695
   End
   Begin TextBox txtPassword 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   15.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   495
      Left            =   480
      MaxLength       =   10
      TabIndex        =   2
      Top             =   720
      Width           =   3015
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
      Left            =   2160
      TabIndex        =   1
      Top             =   1920
      Width           =   1695
   End
   Begin Label lblPassword 
      BackStyle       =   0
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Left            =   120
      TabIndex        =   0
      Top             =   240
      Width           =   3735
   End
End
' --------------------------------------------------------------------------
' NEWPASS.FRM - Player password change dialog
' --------------------------------------------------------------------------
DefInt A-Z
Dim mVa1A As Integer
Dim mVa1C As String
Dim mu20 As Long
Sub cmdCancel_Click ()
   Ans = 0
   frmNewPass.Hide
End Sub

Sub cmdNoPassword_Click ()
   mVa1C = "NOPASSWORD"
   SaveNewPassword
   Ans = 2
   frmNewPass.Hide
End Sub

Sub cmdOK_Click ()
   If mVa1A = 2 Then
      If mVa1C = txtPassword Then
         SaveNewPassword
         Ans = 1
         frmNewPass.Hide
      Else
         lblPassword = "Enter New Password"
         mVa1A = 1
         txtPassword = ""
      End If
   Else
      If mVa1A = 1 Then
         mVa1C = txtPassword
         lblPassword = "Confirm NEW Password"
         mVa1A = 2
         txtPassword = ""
         txtPassword.SetFocus
      End If
   End If
End Sub

Sub Form_Load ()
   lblPassword = "Enter New Password"
   mVa1A = 1
   frmNewPass.Move frmRace.Left, frmRace.Top
   If Left < 0 Then Left = 0
   If Top < 0 Then Top = 0
End Sub

Sub txtPassword_KeyPress (KeyAscii As Integer)
   If KeyAscii > 205 Then KeyAscii = 0
   If KeyAscii = 13 Then cmdOK = True
End Sub

' Sub SaveNewPassword - Save New Password
Sub SaveNewPassword ()
    Dim q1 As String * 1
   sT1$ = Left$(mVa1C + String$(10, 0), 10)
   i1 = FreeFile
   i2 = 13
   Open gs11F6 + "GEN" + LTrim$(Str$(gi10EA)) + ".DAT" For Binary As #i1
      Put #i1, 142, i2
      For i3 = 1 To 10
         i4 = Asc(Mid(sT1$, i3, 1)) + 50
         If i4 < 256 Then
            q1 = Chr$(i4)
         Else
            ListErrM "Password Encode Error!"
         End If
         Put #i1, 143 + i3, q1
      Next i3
   Close #i1
End Sub

