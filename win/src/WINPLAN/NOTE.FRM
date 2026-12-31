VERSION 2.00
Begin Form frmNote 
   BackColor       =   &H00808080&
   BorderStyle     =   1
   Caption         =   "Notes"
   ClientHeight    =   3630
   ClientLeft      =   75
   ClientTop       =   375
   ClientWidth     =   4560
   ClipControls    =   0
   Height          =   4035
   Icon            =   NOTE.FRX:0000
   KeyPreview      =   -1
   Left            =   15
   LinkTopic       =   "Form1"
   MaxButton       =   0
   MinButton       =   0
   ScaleMode       =   3
   Top             =   30
   Width           =   4680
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
      Justification   =   NOTE.FRX:0302
      Left            =   2280
      TabIndex        =   7
      Text            =   " 1"
      Top             =   3240
      Width           =   615
   End
   Begin CommandButton cmdClear2 
      Caption         =   "Clear &2"
      Height          =   375
      Left            =   1020
      TabIndex        =   6
      Top             =   3180
      Width           =   855
   End
   Begin CommandButton cmdLoadP 
      Caption         =   "LoadP"
      Enabled         =   0
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   6
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   255
      Left            =   4080
      TabIndex        =   5
      Top             =   3240
      Visible         =   0
      Width           =   495
   End
   Begin CommandButton cmdSave 
      Caption         =   "Save"
      Enabled         =   0
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   6
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   255
      Left            =   4080
      TabIndex        =   4
      Top             =   3180
      Visible         =   0
      Width           =   495
   End
   Begin TextBox txtNote2 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FFFF&
      Height          =   1395
      Left            =   120
      MaxLength       =   100
      MultiLine       =   -1
      TabIndex        =   3
      Top             =   1680
      Width           =   4335
   End
   Begin CommandButton cmdClose 
      Caption         =   "&Close"
      Height          =   375
      Left            =   3120
      TabIndex        =   2
      Top             =   3180
      Width           =   1215
   End
   Begin CommandButton cmdClear1 
      Caption         =   "Clear &1"
      Height          =   375
      Left            =   60
      TabIndex        =   1
      Top             =   3180
      Width           =   855
   End
   Begin TextBox txtNote 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   1455
      Left            =   120
      MaxLength       =   100
      MultiLine       =   -1
      TabIndex        =   0
      Top             =   120
      Width           =   4335
   End
End
' --------------------------------------------------------------------------
' NOTE.FRM - Planet notes editor dialog
' --------------------------------------------------------------------------
DefInt A-Z
Dim mVarI1A As Integer
Sub cmdClear1_Click ()
   txtNote.Text = ""
End Sub

Sub cmdClear2_Click ()
   txtNote2.Text = ""
End Sub

Sub cmdClose_Click ()
   SaveNote
   Stat(3) = 0
   Unload frmNote
   If Stat(7) = 1 Then gi1D92 = 1
End Sub

Sub cmdLoadP_Click ()
   frmNote.Show
   iVal1 = 0
   sTex1$ = frmNote.Tag
   If sTex1$ <> "" Then iVal1 = Val(sTex1$)
   If iVal1 = 0 Then
      mVarI1A = giGa111A
   Else
      mVarI1A = iVal1
   End If
   frmNote.Caption = "Planet: " + SClip(mVarI1A) + " (" + Str(mVarI1A) + " )"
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
   frmNote.Move Px(3), Py(3)
End Sub

Sub Form_Unload (Cancel As Integer)
   SaveNote
   Px(3) = Left
   Py(3) = Top
   Stat(3) = 0
End Sub

Sub txtNumber_Change ()
   If Ans = -1 Then Exit Sub
    Dim lVal1 As Long
   lVal1 = txtNumber.Value
   If lVal1 > 0 And lVal1 < 501 Then
      SaveNote
      mVarI1A = lVal1
      frmNote.Caption = "Planet: " + SClip(mVarI1A) + " (" + Str(mVarI1A) + " )"
      LoadNote
   End If
End Sub

' Sub LoadNote - Load Note
Sub LoadNote ()
    Dim lVa2 As Long
    Dim lVal1 As Long
   lVal1 = mVarI1A
   lVa2 = (lVal1 - 1) * 200 + 1
   sTex1$ = String(100, 32)
   Get giG128A(3), lVa2, sTex1$
   sTex1$ = RTrim$(sTex1$)
   txtNote.Text = sTex1$
   lVa2 = lVa2 + 100
   sTex1$ = String(100, 32)
   Get giG128A(3), lVa2, sTex1$
   sTex1$ = RTrim$(sTex1$)
   txtNote2.Text = sTex1$
End Sub

' Sub SaveNote - Save Note
Sub SaveNote ()
    Dim lVa2 As Long
    Dim lVal1 As Long
   lVal1 = mVarI1A
   lVa2 = (lVal1 - 1) * 200 + 1
   sTex1$ = txtNote.Text
   sTex1$ = sTex1$ + String$(100, 32)
   sTex1$ = Left$(sTex1$, 100)
   Put giG128A(3), lVa2, sTex1$
   sTe2$ = sTex1$
   lVa2 = lVa2 + 100
   sTex1$ = txtNote2.Text
   sTex1$ = sTex1$ + String$(100, 32)
   sTex1$ = Left$(sTex1$, 100)
   Put giG128A(3), lVa2, sTex1$
   sTe2$ = sTe2$ + sTex1$
   sTe2$ = Trim$(sTe2$)
   If Len(sTe2$) = 0 Then
      iVal1 = False
      Mid$(gqG170E, lVal1, 1) = "."
   Else
      iVal1 = True
      Mid$(gqG170E, lVal1, 1) = "X"
   End If
   If lVal1 = giGa111A Then
      If Stat(1) = 1 Then
         frmPlanet.ledNOTE.Visible = iVal1
      End If
      If Stat(6) = 1 Then
         frmSbase.ledNOTE.Visible = iVal1
      End If
   End If
End Sub

