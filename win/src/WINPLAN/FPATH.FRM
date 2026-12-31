VERSION 2.00
Begin Form frmFPath 
   BackColor       =   &H00C0C0C0&
   Caption         =   "Set Path"
   ClientHeight    =   3435
   ClientLeft      =   105
   ClientTop       =   390
   ClientWidth     =   6240
   ControlBox      =   0
   Height          =   3840
   Icon            =   FPATH.FRX:0000
   Left            =   45
   LinkTopic       =   "frmPath"
   MaxButton       =   0
   MinButton       =   0
   ScaleMode       =   3
   Top             =   45
   Width           =   6360
   Begin ListBox lstFiles 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   1605
      Left            =   4320
      TabIndex        =   7
      Top             =   120
      Width           =   1695
   End
   Begin CommandButton cmdHelp 
      Caption         =   "&Help"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Left            =   960
      TabIndex        =   2
      Top             =   3000
      Width           =   1095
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
      TabIndex        =   6
      Top             =   3000
      Width           =   1815
   End
   Begin CommandButton cmdOK 
      Caption         =   "&OK"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Left            =   4200
      TabIndex        =   5
      Top             =   3000
      Width           =   1815
   End
   Begin DriveListBox Drive1 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FFFF&
      Height          =   345
      Left            =   120
      TabIndex        =   1
      Top             =   2520
      Width           =   1935
   End
   Begin DirListBox Dir1 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FFFF&
      Height          =   2325
      Left            =   120
      TabIndex        =   0
      Top             =   120
      Width           =   4095
   End
   Begin Label lblTRN 
      Alignment       =   2
      BackColor       =   &H0000FF00&
      BorderStyle     =   1
      Caption         =   "TRN Files Found"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Left            =   4200
      TabIndex        =   4
      Top             =   2520
      Width           =   1815
   End
   Begin Label lblRST 
      Alignment       =   2
      BackColor       =   &H0000FF00&
      BorderStyle     =   1
      Caption         =   "RST Files Found"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Left            =   2160
      TabIndex        =   3
      Top             =   2520
      Width           =   1815
   End
End
' --------------------------------------------------------------------------
' FPATH.FRM - Game file path browser dialog
' --------------------------------------------------------------------------
DefInt A-Z
Dim aa As Integer
' Sub BrowseDr - Browse Dr
Sub BrowseDr ()


   s1$ = Dir1.Path
   If Right$(s1$, 1) <> "\" Then s1$ = s1$ + "\"
   s2$ = s1$ + "*.RST"
   If Len(Dir$(s2$)) > 0 Then
      lblRST.Visible = True
   Else
      lblRST.Visible = False
   End If
   s2$ = s1$ + "*.TRN"
   If Len(Dir$(s2$)) > 0 Then
      lblTRN.Visible = True
   Else
      lblTRN.Visible = False
   End If
   lstFiles.Clear
   If aa = 1 Then
      s2$ = s1$ + "*.RST"
   Else
      s2$ = s1$ + "*.TRN"
   End If
   s3$ = Dir$(s2$)
   While Len(s3$) > 0
      lstFiles.AddItem s3$
      s3$ = Dir$
   Wend
End Sub

Sub cmdCancel_Click ()
   Ans = 0
   frmFPath.Hide
End Sub

Sub cmdHelp_Click ()
   DoHp Game_List
End Sub

Sub cmdOK_Click ()
   MsgTxt = Dir1.Path
   Ans = -13
   frmFPath.Hide
End Sub

Sub Dir1_Change ()
   BrowseDr
End Sub

Sub Drive1_Change ()
   Dir1.Path = Drive1.Drive
End Sub

Sub Form_Load ()
   frmFPath.Move frmGLIST.Left, frmGLIST.Top
   If Ans = 1 Then
      frmFPath.Caption = "Set RST (Result) Path"
      aa = 1
   Else
      frmFPath.Caption = "Set TRN (Turn) Path"
      aa = 0
   End If
   BrowseDr
   frmFPath.Caption = "Set Path"
End Sub

