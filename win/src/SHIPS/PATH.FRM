VERSION 2.00
Begin Form frmPath 
   BackColor       =   &H00808080&
   Caption         =   "PATH"
   ClientHeight    =   4200
   ClientLeft      =   225
   ClientTop       =   405
   ClientWidth     =   6885
   ControlBox      =   0
   Height          =   4605
   Left            =   165
   LinkTopic       =   "Form2"
   MaxButton       =   0
   MinButton       =   0
   ScaleMode       =   1
   Top             =   60
   Width           =   7005
   Begin CommandButton cmdOK 
      Caption         =   "OK"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   495
      Left            =   3840
      TabIndex        =   5
      Top             =   3600
      Width           =   2895
   End
   Begin CommandButton cmdCancel 
      Caption         =   "Cancel"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   495
      Left            =   240
      TabIndex        =   4
      Top             =   3600
      Width           =   3375
   End
   Begin FileListBox File1 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   13.5
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H000000FF&
      Height          =   630
      Left            =   3840
      Pattern         =   "vpl*.bmp"
      TabIndex        =   3
      Top             =   2760
      Width           =   2895
   End
   Begin DirListBox Dir1 
      BackColor       =   &H00000000&
      ForeColor       =   &H0000FFFF&
      Height          =   2730
      Left            =   240
      TabIndex        =   1
      Top             =   720
      Width           =   3375
   End
   Begin DriveListBox Drive1 
      BackColor       =   &H00000000&
      ForeColor       =   &H0000FFFF&
      Height          =   315
      Left            =   3840
      TabIndex        =   0
      Top             =   720
      Width           =   2895
   End
   Begin Label lblMess 
      Alignment       =   2
      BackColor       =   &H00404040&
      Caption         =   "Label1"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   375
      Left            =   240
      TabIndex        =   2
      Top             =   120
      Width           =   6375
   End
End
' --------------------------------------------------------------------------
' PATH.FRM - Data directory browser dialog
' --------------------------------------------------------------------------
Sub cmdCancel_Click ()
  End
End Sub

Sub cmdOK_Click ()
    ' Remember the directory that was picked

   DataFileDir = Dir1.List(Dir1.ListIndex)
   frmPath.Hide
    Dim M As Variant
   N = Chr(10)
   M = "The current directory is: "
   M = M & N & CurDir
   MsgBox M
End Sub

Sub Dir1_Change ()
   D$ = Drive1.List(Drive1.ListIndex)
   D$ = Dir1.List(Dir1.ListIndex)
   File1.Path = D$
End Sub

' Sub DirFromDrive - Dir From Drive
Sub DirFromDrive ()
   Dir1.Path = Drive1.List(Drive1.ListIndex)
End Sub

Sub Drive1_Change ()

   Dir1.Path = Drive1.List(Drive1.ListIndex)
End Sub

