VERSION 2.00
Begin Form frmNoteS 
   BackColor       =   &H00808080&
   BorderStyle     =   3
   Caption         =   "Ship Notes"
   ClientHeight    =   2640
   ClientLeft      =   60
   ClientTop       =   360
   ClientWidth     =   4515
   Height          =   3045
   Icon            =   NOTES.FRX:0000
   KeyPreview      =   -1
   Left            =   0
   LinkTopic       =   "Form1"
   MaxButton       =   0
   MinButton       =   0
   ScaleMode       =   3
   Top             =   15
   Width           =   4635
   Begin silgEdit txtNumber 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H000000FF&
      Height          =   255
      Justification   =   NOTES.FRX:0302
      Left            =   2040
      TabIndex        =   5
      Text            =   " 1"
      Top             =   2280
      Width           =   615
   End
   Begin CommandButton cmdSave 
      Caption         =   "Save"
      Height          =   195
      Left            =   3960
      TabIndex        =   4
      Top             =   2520
      Visible         =   0
      Width           =   615
   End
   Begin CommandButton cmdLoad 
      Caption         =   "Load"
      Height          =   195
      Left            =   0
      TabIndex        =   3
      Top             =   2520
      Visible         =   0
      Width           =   615
   End
   Begin TextBox txtNote 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FFFF&
      Height          =   1935
      Left            =   240
      MultiLine       =   -1
      TabIndex        =   2
      Top             =   120
      Width           =   4095
   End
   Begin CommandButton cmdClear 
      Caption         =   "C&lear"
      Height          =   375
      Left            =   240
      TabIndex        =   1
      Top             =   2160
      Width           =   1335
   End
   Begin CommandButton cmdClose 
      Caption         =   "&Close"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Left            =   3120
      TabIndex        =   0
      Top             =   2160
      Width           =   1215
   End
End
' --------------------------------------------------------------------------
' NOTES.FRM - Starship notes editor dialog
' --------------------------------------------------------------------------
Dim mVarI1A As Integer
Sub cmdClear_Click ()
   txtNote.Text = ""
End Sub

Sub cmdClose_Click ()
   SaveNote
   Stat(13) = 0
   If Stat(7) = 1 Then gi1D92 = 1
   Unload frmNoteS
End Sub

Sub cmdLoad_Click ()
   If Stat(13) <> 1 Then frmNoteS.Show
   Stat(13) = 1
   vIte1 = 0
   sTex1$ = frmNoteS.Tag
   If sTex1$ <> "" Then vIte1 = Val(sTex1$)
   frmNoteS.Tag = ""
   If vIte1 = 0 Then
      mVarI1A = giGa1118
   Else
      mVarI1A = vIte1
   End If
   frmNoteS.Caption = "Ship: ID " + Str(mVarI1A)
   LoadNote
   Ans = -1
   txtNumber.Value = mVarI1A
   Ans = 0
End Sub

Sub cmdSave_Click ()
    SaveNote
End Sub

Sub Form_Activate ()
   FormActive = 1
End Sub

Sub Form_Load ()
   frmNoteS.Move Px(13), Py(13)
   Ans = 0
   frmNoteS.Show
   txtNote.SetFocus
End Sub

Sub Form_Unload (Cancel As Integer)
   SaveNote
   Px(13) = Left
   Py(13) = Top
   Stat(13) = 0
End Sub

Sub txtNumber_Change ()
   If Ans = -1 Then Exit Sub
    Dim lVal1 As Long
   lVal1 = txtNumber.Value
   If lVal1 > 0 And lVal1 < 501 Then
      SaveNote
      mVarI1A = lVal1
      frmNoteS.Caption = "Ship: ID " + Str(mVarI1A)
      LoadNote
   End If
End Sub

' Sub LoadNote - Load Note
Sub LoadNote ()
    Dim lVa2 As Long
    Dim lVal1 As Long
   lVal1 = mVarI1A
   lVa2 = (lVal1 - 1) * 200 + 100001
   sTex1$ = String(200, 32)
   Get giG128A(3), lVa2, sTex1$
   sTex1$ = RTrim$(sTex1$)
   txtNote.Text = sTex1$
End Sub

' Sub SaveNote - Save Note
Sub SaveNote ()
    Dim lVa2 As Long
    Dim lVal1 As Long
   lVal1 = mVarI1A
   lVa2 = (lVal1 - 1) * 200 + 100001
   sTex1$ = txtNote.Text
   sTex1$ = sTex1$ + String$(200, 32)
   sTex1$ = Left$(sTex1$, 200)
   Put giG128A(3), lVa2, sTex1$
   sTex1$ = Trim$(sTex1$)
   If Len(sTex1$) = 0 Then
      vIte1 = False
   Else
      vIte1 = True
   End If
   If lVal1 = giGa1118 Then
      If Stat(5) = 1 Then
         frmShip.ledNOTE.Visible = vIte1
      End If
   End If
End Sub

