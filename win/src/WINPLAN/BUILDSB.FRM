VERSION 2.00
Begin Form frmBuildSB 
   BackColor       =   &H00800000&
   BorderStyle     =   3
   Caption         =   "Build StarBase"
   ClientHeight    =   1680
   ClientLeft      =   105
   ClientTop       =   495
   ClientWidth     =   3570
   ClipControls    =   0
   ControlBox      =   0
   Height          =   2085
   Icon            =   BUILDSB.FRX:0000
   KeyPreview      =   -1
   Left            =   45
   LinkTopic       =   "Form1"
   MaxButton       =   0
   MinButton       =   0
   ScaleMode       =   3
   Top             =   150
   Width           =   3690
   Begin CommandButton cmdBegin 
      Caption         =   "&Begin Construction"
      Height          =   375
      Left            =   120
      TabIndex        =   5
      Top             =   1200
      Width           =   2175
   End
   Begin CommandButton cmdClose 
      Caption         =   "&Cancel"
      Height          =   375
      Left            =   2400
      TabIndex        =   0
      Top             =   1200
      Width           =   975
   End
   Begin Label Label8 
      BackColor       =   &H00800000&
      Caption         =   "340 Kilotons"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   1560
      TabIndex        =   9
      Top             =   840
      Width           =   1815
   End
   Begin Label Label7 
      BackColor       =   &H00800000&
      Caption         =   "402 Kilotons"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   1560
      TabIndex        =   8
      Top             =   600
      Width           =   1815
   End
   Begin Label Label6 
      BackColor       =   &H00800000&
      Caption         =   "120 Kilotons"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   1560
      TabIndex        =   7
      Top             =   360
      Width           =   1815
   End
   Begin Label Label5 
      BackColor       =   &H00800000&
      Caption         =   "900 Megacredits"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   1560
      TabIndex        =   6
      Top             =   120
      Width           =   1815
   End
   Begin Label Label4 
      BackColor       =   &H00800000&
      Caption         =   "Molybdenum:"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Left            =   120
      TabIndex        =   4
      Top             =   840
      Width           =   1455
   End
   Begin Label Label3 
      BackColor       =   &H00800000&
      Caption         =   "Tritanium:"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Left            =   120
      TabIndex        =   3
      Top             =   600
      Width           =   1455
   End
   Begin Label Label2 
      BackColor       =   &H00800000&
      Caption         =   "Duranium:"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Left            =   120
      TabIndex        =   2
      Top             =   360
      Width           =   1455
   End
   Begin Label Label1 
      BackColor       =   &H00800000&
      Caption         =   "Cost:"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Left            =   120
      TabIndex        =   1
      Top             =   120
      Width           =   1455
   End
End
' --------------------------------------------------------------------------
' BUILDSB.FRM - Starbase construction dialog
' --------------------------------------------------------------------------
DefInt A-Z
Sub cmdBegin_Click ()
   If Stat(14) <> 0 Then
      Unload frmMakeShip
      Stat(14) = 0
   End If
   If Plan1.Money >= 900 Then
      If Plan1.Trit >= 402 Then
         If Plan1.Dura >= 120 Then
            If Plan1.Moly >= 340 Then
               Sig 7
               Plan1.BuildBase = 1
               Plan1.Money = Plan1.Money - 900
               Plan1.Trit = Plan1.Trit - 402
               Plan1.Dura = Plan1.Dura - 120
               Plan1.Moly = Plan1.Moly - 340
            End If
         End If
      End If
   End If
   Unload frmBuildSB
End Sub

Sub cmdClose_Click ()
   Unload frmBuildSB
   If Stat(7) = 1 Then gi1D92 = 1
End Sub

Sub Form_Activate ()
   If Stat(14) <> 0 Then
      Unload frmMakeShip
      Stat(14) = 0
   End If
   x = 0
   If Plan1.Money >= 900 Then
      If Plan1.Trit >= 402 Then
         If Plan1.Dura >= 120 Then
            If Plan1.Moly >= 340 Then
               x = 1
            End If
         End If
      End If
   End If
   If x = 0 Then
      cmdBegin.Enabled = False
   Else
      cmdBegin.Enabled = True
   End If
   FormActive = 1
End Sub

Sub Form_KeyPress (KeyAscii As Integer)
   s1$ = LCase(Chr$(KeyAscii))
   Select Case s1$
      Case "b"
         cmdBegin = True
      Case "c"
         cmdClose = True
   End Select
End Sub

Sub Form_Load ()
   frmBuildSB.Caption = "Build StarBase"
End Sub

Sub Form_Unload (Cancel As Integer)
   Set frmBuildSB = Nothing
End Sub

