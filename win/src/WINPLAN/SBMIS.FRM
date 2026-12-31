VERSION 2.00
Begin Form frmSBMission 
   BackColor       =   &H00400040&
   BorderStyle     =   3
   Caption         =   "Starbase Mission"
   ClientHeight    =   3495
   ClientLeft      =   90
   ClientTop       =   390
   ClientWidth     =   2895
   ControlBox      =   0
   Height          =   3900
   Icon            =   SBMIS.FRX:0000
   Left            =   30
   LinkTopic       =   "Form1"
   MaxButton       =   0
   MinButton       =   0
   ScaleMode       =   3
   Top             =   45
   Width           =   3015
   Begin CommandButton cmdMission 
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Index           =   6
      Left            =   240
      TabIndex        =   6
      Top             =   3000
      Width           =   2415
   End
   Begin CommandButton cmdMission 
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Index           =   5
      Left            =   240
      TabIndex        =   5
      Top             =   2520
      Width           =   2415
   End
   Begin CommandButton cmdMission 
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Index           =   4
      Left            =   240
      TabIndex        =   4
      Top             =   2040
      Width           =   2415
   End
   Begin CommandButton cmdMission 
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Index           =   3
      Left            =   240
      TabIndex        =   3
      Top             =   1560
      Width           =   2415
   End
   Begin CommandButton cmdMission 
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Index           =   2
      Left            =   240
      TabIndex        =   2
      Top             =   1080
      Width           =   2415
   End
   Begin CommandButton cmdMission 
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Index           =   1
      Left            =   240
      TabIndex        =   1
      Top             =   600
      Width           =   2415
   End
   Begin CommandButton cmdMission 
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Index           =   0
      Left            =   240
      TabIndex        =   0
      Top             =   120
      Width           =   2415
   End
End
' --------------------------------------------------------------------------
' SBMIS.FRM - Starbase mission selection dialog
' --------------------------------------------------------------------------
DefInt A-Z
Sub cmdMission_Click (Index As Integer)
   Base1.Mission = Index
   Unload frmSBMission
End Sub

Sub Form_Activate ()
   FormActive = 1
End Sub

Sub Form_Load ()
   frmSBMission.Move frmSbase.Left, frmSbase.Top
   For x = 0 To 6
      cmdMission(x).Caption = BaseMs(x)
   Next x
End Sub

Sub Form_Unload (Cancel As Integer)
   Set frmSBMission = Nothing
End Sub

