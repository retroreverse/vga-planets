VERSION 2.00
Begin Form frmErr 
   BackColor       =   &H000000FF&
   BorderStyle     =   1
   Caption         =   "ERROR!"
   ClientHeight    =   2550
   ClientLeft      =   150
   ClientTop       =   435
   ClientWidth     =   5805
   ClipControls    =   0
   Height          =   2955
   Icon            =   ERR.FRX:0000
   Left            =   90
   LinkTopic       =   "Form4"
   ScaleMode       =   1
   Top             =   90
   Width           =   5925
   Begin CommandButton cmdBye 
      Caption         =   "Bye"
      Height          =   735
      Left            =   2040
      TabIndex        =   1
      Top             =   1320
      Width           =   1455
   End
   Begin Label lblErr 
      BackColor       =   &H000000FF&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00000000&
      Height          =   615
      Left            =   240
      TabIndex        =   0
      Top             =   240
      Width           =   5415
   End
End
' --------------------------------------------------------------------------
' ERR.FRM - Runtime error display dialog
' --------------------------------------------------------------------------
DefInt A-Z
Sub cmdBye_Click ()
   frmErr.Hide
   Unload frmErr
   End
End Sub

Sub Form_Load ()
   frmErr.Move 2000, 2000
End Sub

