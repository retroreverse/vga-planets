VERSION 2.00
Begin Form frmWarning 
   BackColor       =   &H00FF0000&
   BorderStyle     =   3
   Caption         =   "Warning"
   ClientHeight    =   3615
   ClientLeft      =   1440
   ClientTop       =   1155
   ClientWidth     =   6885
   ClipControls    =   0
   Height          =   4020
   Icon            =   WARNING.FRX:0000
   Left            =   1380
   LinkTopic       =   "Form1"
   MaxButton       =   0
   MinButton       =   0
   ScaleMode       =   3
   Top             =   810
   Width           =   7005
   Begin CommandButton cmdClose 
      Caption         =   "&Close"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   495
      Left            =   2400
      TabIndex        =   1
      Top             =   3000
      Width           =   1815
   End
   Begin Label lblText 
      BackColor       =   &H00C0C0C0&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   2655
      Left            =   240
      TabIndex        =   0
      Top             =   120
      Width           =   6495
   End
End
' --------------------------------------------------------------------------
' WARNING.FRM - Modal warning message dialog
' --------------------------------------------------------------------------
Sub cmdClose_Click ()
   Unload frmWarning
End Sub

Sub Form_Activate ()
   lblText.Caption = MsgTxt
   FormActive = 1
End Sub

