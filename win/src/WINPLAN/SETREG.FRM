VERSION 2.00
Begin Form frmSetReg 
   BackColor       =   &H00C0C0C0&
   BorderStyle     =   1
   Caption         =   "Activate Program"
   ClientHeight    =   5265
   ClientLeft      =   90
   ClientTop       =   360
   ClientWidth     =   8100
   ClipControls    =   0
   Height          =   5670
   Icon            =   SETREG.FRX:0000
   Left            =   30
   LinkTopic       =   "Form1"
   MaxButton       =   0
   MinButton       =   0
   ScaleMode       =   3
   Top             =   15
   Width           =   8220
   Begin TextBox txtName 
      BackColor       =   &H00000000&
      ForeColor       =   &H0000FF00&
      Height          =   285
      Left            =   1440
      MaxLength       =   50
      TabIndex        =   1
      Top             =   600
      Width           =   6135
   End
   Begin TextBox txtAddress 
      BackColor       =   &H00000000&
      ForeColor       =   &H0000FF00&
      Height          =   285
      Left            =   1440
      MaxLength       =   50
      TabIndex        =   2
      Top             =   960
      Width           =   6135
   End
   Begin TextBox txtActivate 
      BackColor       =   &H00000000&
      ForeColor       =   &H0000FF00&
      Height          =   285
      Left            =   3360
      TabIndex        =   3
      Top             =   1320
      Width           =   3975
   End
   Begin CommandButton cmdActivate 
      Caption         =   "Activate Program"
      Enabled         =   0
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   495
      Left            =   4200
      TabIndex        =   4
      Top             =   1920
      Width           =   3375
   End
   Begin CommandButton cmdExit 
      Caption         =   "&Exit"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   495
      Left            =   1080
      TabIndex        =   12
      Top             =   1920
      Width           =   1695
   End
   Begin Shape Shape2 
      FillColor       =   &H0000FF00&
      FillStyle       =   7
      Height          =   735
      Left            =   3960
      Top             =   1800
      Width           =   3855
   End
   Begin Shape Shape1 
      FillColor       =   &H00FF0000&
      FillStyle       =   7
      Height          =   735
      Left            =   720
      Top             =   1800
      Width           =   2415
   End
   Begin Label Label9 
      BackStyle       =   0
      Caption         =   " Activation Code (from disk label) :"
      Height          =   255
      Left            =   360
      TabIndex        =   11
      Top             =   1320
      Width           =   2895
   End
   Begin Label Label8 
      BackStyle       =   0
      Caption         =   "Address:"
      Height          =   255
      Left            =   360
      TabIndex        =   10
      Top             =   960
      Width           =   1095
   End
   Begin Label Label7 
      BackStyle       =   0
      Caption         =   "Name:"
      Height          =   255
      Left            =   360
      TabIndex        =   9
      Top             =   600
      Width           =   975
   End
   Begin Label Label6 
      BackStyle       =   0
      Caption         =   "  This program can also be installed on several computers for use by ONE user, such as a home system, notebook and work computer as long as only one system is used during a remote game turn."
      Height          =   1575
      Left            =   5040
      TabIndex        =   8
      Top             =   2640
      Width           =   2895
   End
   Begin Label Label5 
      BackStyle       =   0
      Caption         =   "This program can be installed on only one computer system for several players sharing the the same program."
      Height          =   1215
      Left            =   240
      TabIndex        =   7
      Top             =   2760
      Width           =   2415
   End
   Begin Label Label4 
      BackStyle       =   0
      Caption         =   "Registration Information:"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Left            =   600
      TabIndex        =   6
      Top             =   120
      Width           =   3375
   End
   Begin Label Label3 
      BackStyle       =   0
      Caption         =   "A message from Tim."
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   255
      Left            =   3000
      TabIndex        =   5
      Top             =   4320
      Width           =   2175
   End
   Begin Image Image1 
      Height          =   1575
      Left            =   3000
      Top             =   2640
      Width           =   1815
   End
   Begin Label Label2 
      BackStyle       =   0
      Caption         =   "Please do not give your registered game file REG.KEY to other people or your race will be destroyed by the Tim Continuum."
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   495
      Left            =   360
      TabIndex        =   0
      Top             =   4680
      Width           =   7575
   End
End
' --------------------------------------------------------------------------
' SETREG.FRM - Registration key entry dialog
' --------------------------------------------------------------------------
Sub cmdActivate_Click ()
    Dim lV1 As Long
    Dim lV3 As Long
    Dim lV2 As Long
   sTe1$ = gsGa11F2 + "REG.KEY"
   vIt1 = FreeFile
   sTe2$ = Trim(txtName.Text)
   sTe3$ = Trim(txtAddress.Text)
   Open sTe1$ For Binary As #vIt1
      sTe2$ = Left$(sTe2$ + String$(50, 32), 50)
      sTe3$ = Left$(sTe3$ + String$(50, 32), 50)
      lV1 = 6667
      For lV2 = 1 To 50
         lV3 = Asc(Mid$(sTe2$, lV2, 1)) + 13
         If lV3 > 255 Then lV3 = lV3 - 256
         Mid$(sTe2$, lV2, 1) = Chr$(lV3)
         lV1 = lV1 + lV3
      Next lV2
      For lV2 = 1 To 50
         lV3 = Asc(Mid$(sTe3$, lV2, 1)) + 13
         If lV3 > 255 Then lV3 = lV3 - 256
         Mid$(sTe3$, lV2, 1) = Chr$(lV3)
         lV1 = lV1 + lV3
      Next lV2
      Put #vIt1, 1, sTe2$
      Put #vIt1, 51, sTe3$
      Put #vIt1, 173, lV1
      lV3 = 13
      Put #vIt1, 151, lV3
   Close #vIt1
   Unload frmSetReg
End Sub

Sub cmdExit_Click ()
   End
End Sub

Sub Form_Load ()
   sTe1$ = gsGa11F2 + "bmp\vpl205.bmp"
   Image1.Picture = LoadPicture(sTe1$)
   frmSetReg.Top = Screen.Height / 2 - frmSetReg.Height / 2
   frmSetReg.Left = Screen.Width / 2 - frmSetReg.Width / 2
   DoEvents
End Sub

Sub Form_Unload (Cancel As Integer)
   If cmdActivate.Enabled = False Then End
   Set frmSetReg = Nothing
End Sub

Sub txtActivate_Change ()
   sTe1$ = UCase(Trim$(txtActivate.Text))
   If sTe1$ = "REG776161313A" Or sTe1$ = "776161313A" Then
      cmdActivate.Enabled = True
      cmdActivate.SetFocus
   Else
      cmdActivate.Enabled = False
   End If
End Sub

Sub txtAddress_KeyPress (KeyAscii As Integer)
   If vIt1 = 13 Then txtActivate.SetFocus
End Sub

Sub txtName_KeyPress (KeyAscii As Integer)
   If KeyAscii = 13 Then txtAddress.SetFocus
End Sub

