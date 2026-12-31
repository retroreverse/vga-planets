VERSION 2.00
Begin Form frmColor 
   AutoRedraw      =   -1
   BackColor       =   &H00400000&
   Caption         =   "Colors"
   ClientHeight    =   4905
   ClientLeft      =   495
   ClientTop       =   645
   ClientWidth     =   7485
   FillStyle       =   0
   Height          =   5310
   Icon            =   COLOR.FRX:0000
   Left            =   435
   LinkTopic       =   "Form2"
   MaxButton       =   0
   ScaleMode       =   3
   Top             =   300
   Width           =   7605
   Begin SSPanel Panel3D1 
      Height          =   735
      Left            =   3960
      TabIndex        =   17
      Top             =   4080
      Width           =   2295
      Begin CheckBox chkClose 
         BackColor       =   &H00C0C0C0&
         Caption         =   "Close after pick"
         Height          =   255
         Left            =   240
         TabIndex        =   18
         Top             =   240
         Width           =   1815
      End
   End
   Begin TextBox txtColor 
      BackColor       =   &H00000000&
      ForeColor       =   &H0000FF00&
      Height          =   285
      Index           =   15
      Left            =   3960
      MaxLength       =   40
      TabIndex        =   16
      Top             =   3720
      Width           =   3375
   End
   Begin TextBox txtColor 
      BackColor       =   &H00000000&
      ForeColor       =   &H0000FF00&
      Height          =   285
      Index           =   14
      Left            =   3960
      MaxLength       =   40
      TabIndex        =   15
      Top             =   3480
      Width           =   3375
   End
   Begin TextBox txtColor 
      BackColor       =   &H00000000&
      ForeColor       =   &H0000FF00&
      Height          =   285
      Index           =   13
      Left            =   3960
      MaxLength       =   40
      TabIndex        =   14
      Top             =   3240
      Width           =   3375
   End
   Begin TextBox txtColor 
      BackColor       =   &H00000000&
      ForeColor       =   &H0000FF00&
      Height          =   285
      Index           =   12
      Left            =   3960
      MaxLength       =   40
      TabIndex        =   13
      Top             =   3000
      Width           =   3375
   End
   Begin TextBox txtColor 
      BackColor       =   &H00000000&
      ForeColor       =   &H0000FF00&
      Height          =   285
      Index           =   11
      Left            =   3960
      MaxLength       =   40
      TabIndex        =   12
      Top             =   2760
      Width           =   3375
   End
   Begin TextBox txtColor 
      BackColor       =   &H00000000&
      ForeColor       =   &H0000FF00&
      Height          =   285
      Index           =   10
      Left            =   3960
      MaxLength       =   40
      TabIndex        =   11
      Top             =   2520
      Width           =   3375
   End
   Begin TextBox txtColor 
      BackColor       =   &H00000000&
      ForeColor       =   &H0000FF00&
      Height          =   285
      Index           =   9
      Left            =   3960
      MaxLength       =   40
      TabIndex        =   10
      Top             =   2280
      Width           =   3375
   End
   Begin TextBox txtColor 
      BackColor       =   &H00000000&
      ForeColor       =   &H0000FF00&
      Height          =   285
      Index           =   8
      Left            =   3960
      MaxLength       =   40
      TabIndex        =   9
      Top             =   2040
      Width           =   3375
   End
   Begin TextBox txtColor 
      BackColor       =   &H00000000&
      ForeColor       =   &H0000FF00&
      Height          =   285
      Index           =   7
      Left            =   3960
      MaxLength       =   40
      TabIndex        =   8
      Top             =   1800
      Width           =   3375
   End
   Begin TextBox txtColor 
      BackColor       =   &H00000000&
      ForeColor       =   &H0000FF00&
      Height          =   285
      Index           =   6
      Left            =   3960
      MaxLength       =   40
      TabIndex        =   7
      Top             =   1560
      Width           =   3375
   End
   Begin TextBox txtColor 
      BackColor       =   &H00000000&
      ForeColor       =   &H0000FF00&
      Height          =   285
      Index           =   5
      Left            =   3960
      MaxLength       =   40
      TabIndex        =   6
      Top             =   1320
      Width           =   3375
   End
   Begin TextBox txtColor 
      BackColor       =   &H00000000&
      ForeColor       =   &H0000FF00&
      Height          =   285
      Index           =   4
      Left            =   3960
      MaxLength       =   40
      TabIndex        =   5
      Top             =   1080
      Width           =   3375
   End
   Begin TextBox txtColor 
      BackColor       =   &H00000000&
      ForeColor       =   &H0000FF00&
      Height          =   285
      Index           =   3
      Left            =   3960
      MaxLength       =   40
      TabIndex        =   4
      Top             =   840
      Width           =   3375
   End
   Begin TextBox txtColor 
      BackColor       =   &H00000000&
      ForeColor       =   &H0000FF00&
      Height          =   285
      Index           =   2
      Left            =   3960
      MaxLength       =   40
      TabIndex        =   3
      Top             =   600
      Width           =   3375
   End
   Begin TextBox txtColor 
      BackColor       =   &H00000000&
      ForeColor       =   &H0000FF00&
      Height          =   285
      Index           =   1
      Left            =   3960
      MaxLength       =   40
      TabIndex        =   2
      Top             =   360
      Width           =   3375
   End
   Begin TextBox txtColor 
      BackColor       =   &H00000000&
      ForeColor       =   &H0000FF00&
      Height          =   285
      Index           =   0
      Left            =   3960
      MaxLength       =   40
      TabIndex        =   1
      Top             =   120
      Width           =   3375
   End
   Begin SSCommand cmdClose 
      Height          =   615
      Left            =   6360
      Picture         =   COLOR.FRX:0302
      TabIndex        =   0
      Top             =   4200
      Width           =   975
   End
End
' --------------------------------------------------------------------------
' COLOR.FRM - Starmap color palette customization dialog
' --------------------------------------------------------------------------
Sub cmdClose_Click ()
   gi1D92 = 1
   If Stat(7) = 1 Then gi1D92 = 1
   frmColor.Hide
End Sub

Sub Form_Load ()
   Show
   vIte1 = txtColor(0).Height
   For vIt2 = 0 To 15
      FillColor = QBColor(vIt2)
      vIt3 = txtColor(vIt2).Top
      frmColor.Line (5, vIt3)-(259, vIt3 + vIte1), QBColor(15), B
      txtColor(vIt2).Text = gqG1B2C(vIt2)
   Next vIt2
   Stat(26) = 1
   chkClose.Value = giG1B58
   frmColor.Caption = "Colors"
End Sub

Sub Form_MouseDown (Button As Integer, Shift As Integer, X As Single, Y As Single)
   If X > 5 And X < 259 Then
      For vIte1 = 0 To 15
         If Y > txtColor(vIte1).Top Then
            If Y < txtColor(vIte1).Top + txtColor(vIte1).Height Then vIt2 = vIte1
         End If
      Next vIte1
      If Tag = "frmOptionMapX" And Stat(25) = 1 Then
        If vIt2 > 0 Then Sig 12
        Ans = vIt2
        frmOptionMap.cmdSetColor = True
      End If
      If Tag = "frmChartPanX" And Stat(7) = 1 Then
         If vIt2 > 0 Then Sig 13
         Ans = vIt2
         frmChartPan.cmdSetColor = True
      End If
      If chkClose.Value Then Unload frmColor
   End If
End Sub

Sub Form_Unload (Cancel As Integer)
   giG1B58 = chkClose.Value
   For vIte1 = 0 To 15
      gqG1B2C(vIte1) = txtColor(vIte1).Text
   Next vIte1
   Stat(26) = 0
   gi1D92 = 1
End Sub

