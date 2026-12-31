VERSION 2.00
Begin Form frmSendMess 
   BackColor       =   &H00C0C0C0&
   BorderStyle     =   3
   Caption         =   "Send Messages"
   ClientHeight    =   4920
   ClientLeft      =   3345
   ClientTop       =   2100
   ClientWidth     =   7830
   Height          =   5325
   Icon            =   SENDMESS.FRX:0000
   KeyPreview      =   -1
   Left            =   3285
   LinkTopic       =   "Form1"
   MaxButton       =   0
   MinButton       =   0
   ScaleMode       =   3
   Top             =   1755
   Width           =   7950
   Begin TextBox txtMess 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Courier New"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   3675
      Left            =   2220
      MaxLength       =   600
      MultiLine       =   -1
      TabIndex        =   24
      Text            =   "123456789012345678901234567890123456789012345"
      Top             =   120
      Visible         =   0
      Width           =   5595
   End
   Begin CommandButton cmdAll 
      Caption         =   "All Others"
      Height          =   300
      Left            =   240
      TabIndex        =   23
      Top             =   4560
      Width           =   1815
   End
   Begin CommandButton cmdSend 
      Caption         =   "SEND"
      Height          =   375
      Left            =   3840
      TabIndex        =   22
      Top             =   4320
      Width           =   1095
   End
   Begin CommandButton cmdPaste 
      Caption         =   "Paste"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Left            =   3840
      TabIndex        =   14
      Top             =   3840
      Width           =   1095
   End
   Begin CommandButton cmdCopy 
      Caption         =   "Copy"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Left            =   5040
      TabIndex        =   15
      Top             =   3840
      Width           =   975
   End
   Begin CommandButton cmdLoad 
      Caption         =   "load"
      Height          =   195
      Left            =   2280
      TabIndex        =   21
      Top             =   4800
      Visible         =   0
      Width           =   375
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
      Left            =   6720
      TabIndex        =   18
      Top             =   4320
      Width           =   975
   End
   Begin SSCommand cmdDown 
      Height          =   495
      Left            =   3240
      Picture         =   SENDMESS.FRX:0302
      TabIndex        =   13
      Top             =   3840
      Width           =   495
   End
   Begin SSCommand cmdUp 
      Height          =   495
      Left            =   2280
      Picture         =   SENDMESS.FRX:0604
      TabIndex        =   12
      Top             =   3840
      Width           =   495
   End
   Begin CommandButton cmdDel 
      Caption         =   "Delete Message"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Left            =   5040
      TabIndex        =   17
      Top             =   4320
      Width           =   1575
   End
   Begin CommandButton cmdNew 
      Caption         =   "New Message"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Left            =   6120
      TabIndex        =   16
      Top             =   3840
      Width           =   1575
   End
   Begin SSPanel Panel3D1 
      BevelInner      =   1
      BevelOuter      =   1
      ForeColor       =   &H00C0C0C0&
      Height          =   4455
      Left            =   120
      TabIndex        =   19
      Top             =   120
      Width           =   2055
      Begin sivbLB cmdR 
         Alignment       =   1
         BackColor       =   &H00808080&
         BackgroundStyle =   1
         BorderEffect    =   1
         BorderStyle     =   1
         ChiselColor     =   &H00FF0000&
         ChiselText      =   1
         Height          =   255
         Index           =   12
         LabelStyle      =   0
         Left            =   120
         TabIndex        =   11
         Top             =   4080
         Width           =   1800
         WordWrap        =   0
      End
      Begin sivbLB cmdR 
         Alignment       =   1
         BackColor       =   &H00808080&
         BackgroundStyle =   1
         BorderEffect    =   1
         BorderStyle     =   1
         ChiselColor     =   &H00FF0000&
         ChiselText      =   1
         Height          =   255
         Index           =   11
         LabelStyle      =   0
         Left            =   120
         TabIndex        =   10
         Top             =   3720
         Width           =   1800
         WordWrap        =   0
      End
      Begin sivbLB cmdR 
         Alignment       =   1
         BackColor       =   &H00808080&
         BackgroundStyle =   1
         BorderEffect    =   1
         BorderStyle     =   1
         ChiselColor     =   &H00FF0000&
         ChiselText      =   1
         Height          =   255
         Index           =   10
         LabelStyle      =   0
         Left            =   120
         TabIndex        =   9
         Top             =   3360
         Width           =   1800
         WordWrap        =   0
      End
      Begin sivbLB cmdR 
         Alignment       =   1
         BackColor       =   &H00808080&
         BackgroundStyle =   1
         BorderEffect    =   1
         BorderStyle     =   1
         ChiselColor     =   &H00FF0000&
         ChiselText      =   1
         Height          =   255
         Index           =   9
         LabelStyle      =   0
         Left            =   120
         TabIndex        =   8
         Top             =   3000
         Width           =   1800
         WordWrap        =   0
      End
      Begin sivbLB cmdR 
         Alignment       =   1
         BackColor       =   &H00808080&
         BackgroundStyle =   1
         BorderEffect    =   1
         BorderStyle     =   1
         ChiselColor     =   &H00FF0000&
         ChiselText      =   1
         Height          =   255
         Index           =   8
         LabelStyle      =   0
         Left            =   120
         TabIndex        =   7
         Top             =   2640
         Width           =   1800
         WordWrap        =   0
      End
      Begin sivbLB cmdR 
         Alignment       =   1
         BackColor       =   &H00808080&
         BackgroundStyle =   1
         BorderEffect    =   1
         BorderStyle     =   1
         ChiselColor     =   &H00FF0000&
         ChiselText      =   1
         Height          =   255
         Index           =   7
         LabelStyle      =   0
         Left            =   120
         TabIndex        =   6
         Top             =   2280
         Width           =   1800
         WordWrap        =   0
      End
      Begin sivbLB cmdR 
         Alignment       =   1
         BackColor       =   &H00808080&
         BackgroundStyle =   1
         BorderEffect    =   1
         BorderStyle     =   1
         ChiselColor     =   &H00FF0000&
         ChiselText      =   1
         Height          =   255
         Index           =   6
         LabelStyle      =   0
         Left            =   120
         TabIndex        =   5
         Top             =   1920
         Width           =   1800
         WordWrap        =   0
      End
      Begin sivbLB cmdR 
         Alignment       =   1
         BackColor       =   &H00808080&
         BackgroundStyle =   1
         BorderEffect    =   1
         BorderStyle     =   1
         ChiselColor     =   &H00FF0000&
         ChiselText      =   1
         Height          =   255
         Index           =   5
         LabelStyle      =   0
         Left            =   120
         TabIndex        =   4
         Top             =   1560
         Width           =   1800
         WordWrap        =   0
      End
      Begin sivbLB cmdR 
         Alignment       =   1
         BackColor       =   &H00808080&
         BackgroundStyle =   1
         BorderEffect    =   1
         BorderStyle     =   1
         ChiselColor     =   &H00FF0000&
         ChiselText      =   1
         Height          =   255
         Index           =   4
         LabelStyle      =   0
         Left            =   120
         TabIndex        =   3
         Top             =   1200
         Width           =   1800
         WordWrap        =   0
      End
      Begin sivbLB cmdR 
         Alignment       =   1
         BackColor       =   &H00808080&
         BackgroundStyle =   1
         BorderEffect    =   1
         BorderStyle     =   1
         ChiselColor     =   &H00FF0000&
         ChiselText      =   1
         Height          =   255
         Index           =   3
         LabelStyle      =   0
         Left            =   120
         TabIndex        =   2
         Top             =   840
         Width           =   1800
         WordWrap        =   0
      End
      Begin sivbLB cmdR 
         Alignment       =   1
         BackColor       =   &H00808080&
         BackgroundStyle =   1
         BorderEffect    =   1
         BorderStyle     =   1
         ChiselColor     =   &H00FF0000&
         ChiselText      =   1
         Height          =   255
         Index           =   2
         LabelStyle      =   0
         Left            =   120
         TabIndex        =   1
         Top             =   480
         Width           =   1800
         WordWrap        =   0
      End
      Begin sivbLB cmdR 
         Alignment       =   1
         BackColor       =   &H00808080&
         BackgroundStyle =   1
         BorderEffect    =   1
         BorderStyle     =   1
         ChiselColor     =   &H00FF0000&
         ChiselText      =   1
         Height          =   255
         Index           =   1
         LabelStyle      =   0
         Left            =   120
         TabIndex        =   0
         Top             =   120
         Width           =   1800
         WordWrap        =   0
      End
   End
   Begin Label lblNumber 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H000000FF&
      Height          =   255
      Left            =   2400
      TabIndex        =   20
      Top             =   4440
      Width           =   1215
   End
End
' --------------------------------------------------------------------------
' SENDMESS.FRM - Subspace message composer and outbox
' --------------------------------------------------------------------------
DefInt A-Z
Dim mVarI01A As Integer
Dim mVarI001C As Integer
Dim mVarI01E(12) As Integer








Dim mVarI034 As Integer
Sub cmdAll_Click ()
   For iValue1 = 1 To 11
      If iValue1 <> gi10EA Then cmdR_Click iValue1
   Next iValue1
End Sub

Sub cmdClose_Click ()
   Stat(17) = -1
   If mVarI001C > 0 Then RefreshOutbx
   If Stat(7) = 1 Then gi1D92 = 1
   frmSendMess.Hide
End Sub

Sub cmdCopy_Click ()



   sText1$ = txtMess.Text
   If sText1$ <> "" Then
      Clipboard.SetText sText1$
      Sig 13
   End If
End Sub

Sub cmdDel_Click ()
   Sig 8
    Dim lValu2 As Long
    Dim lValu1 As Long
    Dim qBuf01 As String * 1
   lValu1 = mVarI001C
   iValue1 = FreeFile
   sText1$ = "MESS35" + Trim(Str(gi10EA)) + ".DAT"
   Open gs11F6 + sText1$ For Binary As #iValue1
      lValu2 = 21 + (lValu1 - 1) * 616
      qBuf01 = "0"
      Put #iValue1, lValu2, qBuf01
   Close #iValue1
   SendOut
   LoadOutboxMs
   ScanOutput
   If txtMess.Visible = True Then txtMess.SetFocus
   iValu2 = 0
   For iValu3 = 1 To 11
      If mVarI01E(iValu3) > 0 Then iValu2 = 1
   Next iValu3
   If iValu2 > 0 And mVarI001C > 0 Then
      cmdSend.Enabled = True
   Else
      cmdSend.Enabled = False
   End If
End Sub

Sub cmdDown_Click ()
   If mVarI001C > 1 Then
      If mVarI001C > 0 Then RefreshOutbx
      mVarI001C = mVarI001C - 1
      LoadOutboxMs
      ScanOutput
   End If
   txtMess.SetFocus
   iValue1 = 0
   For iValu2 = 1 To 11
      If mVarI01E(iValu2) > 0 Then iValue1 = 1
   Next iValu2
   If iValue1 > 0 And mVarI001C > 0 Then
      cmdSend.Enabled = True
   Else
      cmdSend.Enabled = False
   End If
End Sub

Sub cmdLoad_Click ()















   cmdNew = True
   sText1$ = MsgTxt
   iValue1 = Len(MsgTxt)
   If iValue1 > 600 Then sText1$ = Left$(sText1$, 600)
   sText1$ = RTrim$(sText1$)
   mVarI034 = 1
   txtMess.Text = sText1$
   mVarI034 = 0
   If Ans > 0 And Ans < 13 Then mVarI01E(Ans) = 1
   ScanOutput
End Sub

Sub cmdNew_Click ()



   Sig 12
   If mVarI001C > 0 Then RefreshOutbx
   mVarI01A = mVarI01A + 1
   mVarI001C = mVarI01A
   mVarI034 = 1
   txtMess.Text = String$(600, 32)
   For iValue1 = 1 To 12
      mVarI01E(iValue1) = 0
   Next iValue1
   txtMess.Text = String$(600, 32)
   RefreshOutbx
   txtMess.Text = ""
   ScanOutput
   txtMess.SetFocus
   mVarI034 = 0
   iValu2 = 0
   For iValue1 = 1 To 11
      If mVarI01E(iValue1) > 0 Then iValu2 = 1
   Next iValue1
   If iValu2 > 0 And mVarI001C > 0 Then
      cmdSend.Enabled = True
   Else
      cmdSend.Enabled = False
   End If
End Sub

Sub cmdPaste_Click ()
   sText1$ = Clipboard.GetText()
   sText2$ = txtMess.Text
   iValue1 = Len(sText2$)
   iValu2 = txtMess.SelStart
   If iValue1 > 0 Then
      sText3$ = Left(sText2$, iValu2)
      sText4$ = Right$(sText2$, iValue1 - iValu2)
   End If
   sText2$ = sText3$ + sText1$ + sText4$
   If Len(sText2$) > 600 Then sText2$ = Left$(sText2$, 600)
   txtMess.Text = sText2$
End Sub

Sub cmdSend_Click ()






   iValue1 = 0
   For iValu2 = 1 To 11
      If mVarI01E(iValu2) > 0 Then iValue1 = 1
   Next iValu2
   If iValue1 > 0 And mVarI001C > 0 Then Sig 16
   sText1$ = txtMess.Text
   For iValu2 = 1 To Len(sText1$)
      iValu3 = Asc(Mid$(sText1$, iValu2, 1)) + 13
      If iValu3 > 255 Then iValu3 = 255
      Mid$(sText1$, iValu2, 1) = Chr$(iValu3)
   Next iValu2
   SumTurnC sText1$, 39
   For iValu2 = 1 To Len(sText1$)
      iValu3 = Asc(Mid$(sText1$, iValu2, 1)) - 13
      If iValu3 < 0 Then iValu3 = 0
      Mid$(sText1$, iValu2, 1) = Chr$(iValu3)
   Next iValu2
   For iValu2 = 1 To Len(sText1$)
      iValu3 = Asc(Mid$(sText1$, iValu2, 1))
      sText2$ = sText2$ + Chr$(iValu3)
      If iValu3 = 13 Then sText2$ = sText2$ + Chr$(10)
   Next iValu2
   txtMess.Text = sText2$
End Sub

Sub cmdUp_Click ()
   If mVarI001C < mVarI01A Then
      If mVarI001C > 0 Then RefreshOutbx
      mVarI001C = mVarI001C + 1
      LoadOutboxMs
      ScanOutput
   End If
   txtMess.SetFocus
   iValue1 = 0
   For iValu2 = 1 To 11
      If mVarI01E(iValu2) > 0 Then iValue1 = 1
   Next iValu2
   If iValue1 > 0 And mVarI001C > 0 Then
      cmdSend.Enabled = True
   Else
      cmdSend.Enabled = False
   End If
End Sub

Sub Form_Activate ()
   FormActive = 1
End Sub

Sub Form_Load ()



   frmSendMess.Move Px(17), Py(17)
   txtMess.Text = ""
   InitOutboxLs
   iValue1 = 1
   iValu2 = 1
End Sub

Sub Form_Unload (Cancel As Integer)
   Px(17) = Left
   Py(17) = Top
   Stat(17) = 0
   If mVarI001C > 0 Then RefreshOutbx
End Sub

' Sub PutOutboxHeader - Put Outbox Header
Sub PutOutboxHeader (pArgQ01 As Integer, pArgQ02 As Integer)
    ' no action

End Sub

' Sub PutOutboxMessage - Put Outbox Message
Sub PutOutboxMessage (pArgQ01 As Integer)
    ' no action


































































































































































































End Sub

Sub txtMess_Change ()
    Static mVarI013C As Integer
    Dim iValu6 As Integer



































































































































































If mVarI013C = 1 Then Exit Sub
   mVarI013C = 1
   sText1$ = txtMess.Text
   If Len(sText1$) > 600 Then
      iValue1 = 1
      sText1$ = Left$(sText1$, 600)
   End If
   iValu2 = 0
   iValu3 = Len(sText1$)
   iValu3 = Len(sText1$)
   iValu4 = 0
   For iValu5 = 1 To iValu3
      sText2$ = Mid$(sText1$, 1, 1)
      If sText2$ <> " " And sText2$ <> Chr$(13) And sText2$ <> Chr$(10) Then
         iValu6 = iValu5
      End If
   Next iValu5
   If iValu6 > 0 And iValu6 < 600 Then
      sText1$ = Left$(sText1$, iValu6)
      iValu3 = Len(sText1$)
   End If
   iValu2 = 0
   iValu4 = 0
   For iValu5 = 1 To iValu3
      sText2$ = Mid$(sText1$, iValu5, 1)
      iValu4 = iValu4 + 1
      If sText2$ = Chr$(13) Or iValu4 = 39 Then
         iValu4 = 0
         iValu7 = iValu7 + 1
         If iValu7 = 14 Then iValu2 = iValu5
      End If
   Next iValu5
   If iValu2 > 0 Then
      sText1$ = Left$(sText1$, iValu2 - 1)
      iValu8 = txtMess.SelStart
      txtMess.Text = sText1$
      If iValu8 < Len(sText1$) Then txtMess.SelStart = iValu8
   End If
   mVarI013C = 0
End Sub

Sub txtMess_KeyDown (KeyCode As Integer, Shift As Integer)
    ' no action



















































































End Sub

Sub txtMess_KeyPress (KeyAscii As Integer)
    ' no action











End Sub

Sub cmdR_Click (Index As Integer)
   iValu2 = Index
   mVarI01E(iValu2) = mVarI01E(iValu2) + 1
   If mVarI01E(iValu2) = 2 Then mVarI01E(iValu2) = 0
   If mVarI01E(iValu2) = 1 Then
      cmdR(iValu2).BorderEffect = 2
      cmdR(iValu2).BackColor = QBColor(10)
   Else
      cmdR(iValu2).BorderEffect = 1
      cmdR(iValu2).BackColor = QBColor(8)
   End If
   If txtMess.Visible = True Then txtMess.SetFocus
   iValu3 = 0
   For iValu2 = 1 To 11
      If mVarI01E(iValu2) > 0 Then iValu3 = 1
   Next iValu2
   If iValu3 > 0 And mVarI001C > 0 Then
      cmdSend.Enabled = True
   Else
      cmdSend.Enabled = False
   End If
End Sub

' Sub InitOutboxLs - Init Outbox Ls
Sub InitOutboxLs ()
   For iValue1 = 1 To 11
      cmdR(iValue1).Caption = Tribe(iValue1, 3)
   Next iValue1
   cmdR(12).Caption = "Host"
   sText1$ = "MESS35" + Trim(Str(gi10EA)) + ".DAT"
   iValu2 = FreeFile
   Open gs11F6 + sText1$ For Binary As #iValu2
      If LOF(iValu2) > 0 Then
         Get #iValu2, 1, mVarI01A
      Else
         mVarI01A = 0
      End If
   Close #iValu2
   mVarI034 = 1
   txtMess.Text = ""
   mVarI034 = 0
   If mVarI01A > 0 Then mVarI001C = 1
   If mVarI01A > 0 Then
      txtMess.Visible = True
      cmdDel.Visible = True
      LoadOutboxMs
   Else
      txtMess.Visible = False
      cmdDel.Visible = False
   End If
   If mVarI001C > 1 Then
      cmdDown.Visible = True
   Else
      cmdDown.Visible = False
   End If
   If mVarI001C < mVarI01A Then
      cmdUp.Visible = True
   Else
      cmdUp.Visible = False
   End If
   ScanOutput
End Sub

' Sub LoadOutboxMs - Load Outbox Ms
Sub LoadOutboxMs ()
    Dim lValu2 As Long
    Dim lValu1 As Long
    Dim qBuf01 As String * 1
























   lValu1 = mVarI001C
   If lValu1 < 1 Then Exit Sub
   sText1$ = String$(12, 32)
   iValue1 = FreeFile
   sText2$ = "MESS35" + Trim(Str(gi10EA)) + ".DAT"
   Open gs11F6 + sText2$ For Binary As #iValue1
      lValu2 = 21 + (lValu1 - 1) * 616
      If LOF(iValue1) > lValu2 + 610 Then
         Get #iValue1, lValu2, qBuf01
         If qBuf01 = "1" Then
            Get #iValue1, lValu2 + 1, sText1$
            Get #iValue1, lValu2 + 13, iValu2
            If iValu2 > 600 Then iValu2 = 600
            If iValu2 < 0 Then iValu2 = 0
            sText3$ = String$(iValu2, 32)
            Get #iValue1, lValu2 + 15, sText3$
         End If
      Else
         sText3$ = ""
      End If
   Close #iValue1
   For iValu3 = 1 To 12
      sText4$ = Mid$(sText1$, iValu3, 1)
      If sText4$ = "1" Then
         mVarI01E(iValu3) = 1
      Else
         mVarI01E(iValu3) = 0
      End If
   Next iValu3
   For iValu3 = 1 To Len(sText3$)
      iValu4 = Asc(Mid$(sText3$, iValu3, 1)) - 13
      If iValu4 < 1 Then iValu4 = 0
      Mid$(sText3$, iValu3, 1) = Chr$(iValu4)
   Next iValu3
   mVarI034 = 1
   txtMess.Text = sText3$
   mVarI034 = 0
End Sub

' Sub RefreshOutbx - Refresh Outbx
Sub RefreshOutbx ()
    Dim lValu2 As Long
    Dim lValu1 As Long
    Dim qBuf01 As String * 1

















   lValu1 = mVarI001C
   sText1$ = String$(12, 32)
   For iValue1 = 1 To 12
      If mVarI01E(iValue1) = 1 Then
         Mid$(sText1$, iValue1, 1) = "1"
      Else
         Mid$(sText1$, iValue1, 1) = "0"
      End If
   Next iValue1
   sText2$ = txtMess.Text
   sText2$ = sText2$ + String$(610, 32)
   sText2$ = Left$(sText2$, 600)
   If giG1B12 Then ByteXorStr sText2$
   For iValue1 = 1 To Len(sText2$)
      iValu2 = Asc(Mid$(sText2$, iValue1, 1)) + 13
      If iValu2 > 255 Then iValu2 = 255
      Mid$(sText2$, iValue1, 1) = Chr$(iValu2)
   Next iValue1
   iValu3 = FreeFile
   sText3$ = "MESS35" + Trim(Str(gi10EA)) + ".DAT"
   Open gs11F6 + sText3$ For Binary As #iValu3
      Put #iValu3, 1, mVarI01A
      lValu2 = 21 + (lValu1 - 1) * 616
      qBuf01 = "1"
      Put #iValu3, lValu2, qBuf01
      Put #iValu3, lValu2 + 1, sText1$
      iValu4 = Len(sText2$)
      Put #iValu3, lValu2 + 13, iValu4
      Put #iValu3, lValu2 + 15, sText2$
   Close #iValu3
End Sub

' Sub ScanOutput - Scan Output
Sub ScanOutput ()






   If mVarI001C > mVarI01A Then
      mVarI001C = mVarI01A
   End If
   If mVarI01A = 0 Then
      txtMess.Visible = False
      cmdUp.Visible = False
      cmdDown.Visible = False
      cmdDel.Visible = False
   Else
      txtMess.Visible = True
      cmdDel.Visible = True
   End If
   If mVarI001C > 1 Then
      cmdDown.Visible = True
   Else
      cmdDown.Visible = False
   End If
   If mVarI001C < mVarI01A Then
      cmdUp.Visible = True
   Else
      cmdUp.Visible = False
   End If
   lblNumber.Caption = Str(mVarI001C) + " /" + Str(mVarI01A)
   For iValue1 = 1 To 12
      If mVarI01E(iValue1) = 1 Then
         cmdR(iValue1).BorderEffect = 2
         cmdR(iValue1).BackColor = QBColor(10)
      Else
         cmdR(iValue1).BorderEffect = 1
         cmdR(iValue1).BackColor = QBColor(8)
      End If
   Next iValue1
End Sub

' Sub SendOut - Send Out
Sub SendOut ()
    Dim lValu2 As Long
    Dim lValu1 As Long
    Dim qBuf01 As String * 1









   sText1$ = String$(12, 32)
   iValue1 = FreeFile
   sText2$ = "MESS35" + Trim(Str(gi10EA)) + ".DAT"
   Open gs11F6 + sText2$ For Binary As #iValue1
      Get #iValue1, 1, iValu2
      If iValu2 > 0 Then
         For iValu3 = 1 To iValu2
            lValu1 = iValu3
            lValu2 = 21 + (lValu1 - 1) * 616
            Get #iValue1, lValu2, qBuf01
            If qBuf01 = "0" Then
               iValu4 = iValu3
               iValu5 = 1
            End If
            If qBuf01 = "1" Then
               iValu6 = iValu6 + 1
               If iValu4 > 0 Then
                  Get #iValue1, lValu2 + 1, sText1$
                  Get #iValue1, lValu2 + 13, iValu7
                  sText3$ = String$(iValu7, 32)
                  Get #iValue1, lValu2 + 15, sText3$
                  sText4$ = "0"
                  Put #iValue1, lValu2, sText4$
                  lValu1 = iValu4
                  lValu2 = 21 + (lValu1 - 1) * 616
                  Put #iValue1, lValu2, qBuf01
                  Put #iValue1, lValu2 + 1, sText1$
                  Put #iValue1, lValu2 + 13, iValu7
                  Put #iValue1, lValu2 + 15, sText3$
                  iValu4 = iValu3
                  iValu5 = 0
               End If
            End If
         Next iValu3
         Put #iValue1, 1, iValu6
      End If
      mVarI01A = iValu6
      If mVarI001C > mVarI01A Then mVarI001C = mVarI01A
   Close #iValue1
End Sub

