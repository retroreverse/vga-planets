VERSION 2.00
Begin Form StatusDlg 
   AutoRedraw      =   -1  'True
   BorderStyle     =   1  'Fixed Single
   Caption         =   "StatusDlg"
   ClientLeft      =   2520
   ClientTop       =   4620
   ClientWidth     =   4860
   ClientHeight    =   1935
   ControlBox      =   0   'False
   Height          =   2340
   Left            =   2460
   LinkMode        =   1  'Source
   LinkTopic       =   "Form2"
   MaxButton       =   0   'False
   MinButton       =   0   'False
   ScaleHeight     =   1935
   ScaleWidth      =   4860
   Top             =   4275
   Width           =   4980
   Begin PictureBox Picture2 
      ForeColor       =   &H00000000&
      Height          =   255
      Left            =   120
      ScaleHeight     =   225
      ScaleWidth      =   4545
      TabIndex        =   1
      Top             =   1440
      Width           =   4575
   End
   Begin PictureBox Picture1 
      AutoRedraw      =   -1  'True
      BorderStyle     =   0  'None
      Height          =   255
      Left            =   120
      ScaleHeight     =   255
      ScaleWidth      =   4455
      TabIndex        =   0
      Top             =   2400
      Width           =   4455
   End
   Begin Label Label1 
      Height          =   495
      Left            =   240
      TabIndex        =   2
      Top             =   240
      Width           =   4455
   End
   Begin Label Label2 
      Height          =   495
      Left            =   240
      TabIndex        =   3
      Top             =   720
      Width           =   4335
   End
   Begin Label total 
      Caption         =   "Total"
      Height          =   255
      Left            =   120
      TabIndex        =   4
      Top             =   1920
      Visible         =   0   'False
      Width           =   855
   End
End
' --------------------------------------------------------------------------
' STATUS.FRM - File copy progress bar dialog
' --------------------------------------------------------------------------

