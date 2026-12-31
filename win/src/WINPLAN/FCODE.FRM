VERSION 2.00
Begin Form frmFcode 
   BackColor       =   &H00FF8080&
   BorderStyle     =   1
   Caption         =   "Friendly Code"
   ClientHeight    =   1830
   ClientLeft      =   90
   ClientTop       =   345
   ClientWidth     =   3180
   ClipControls    =   0
   ControlBox      =   0
   Height          =   2235
   Icon            =   FCODE.FRX:0000
   Left            =   30
   LinkTopic       =   "Form1"
   MaxButton       =   0
   MinButton       =   0
   ScaleMode       =   3
   Top             =   0
   Width           =   3300
   Begin CommandButton cmdCancel 
      Caption         =   "&Cancel"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Left            =   1080
      TabIndex        =   3
      Top             =   1320
      Width           =   855
   End
   Begin CommandButton cmdHelp 
      Caption         =   "&Help"
      Height          =   375
      Left            =   240
      TabIndex        =   2
      Top             =   1320
      Width           =   735
   End
   Begin CommandButton cmdEnter 
      Caption         =   "&Enter"
      Height          =   495
      Left            =   2040
      TabIndex        =   1
      Top             =   1200
      Width           =   975
   End
   Begin TextBox txtFcode 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   19.5
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   600
      Left            =   840
      MaxLength       =   3
      TabIndex        =   0
      Top             =   480
      Width           =   1575
   End
End
' --------------------------------------------------------------------------
' FCODE.FRM - Friendly code editor dialog
' --------------------------------------------------------------------------
DefInt A-Z
Sub cmdCancel_Click ()
   If frmFcode.Tag = "AutoX" Then
      Ans = 13
   End If
   Unload frmFcode
End Sub

Sub cmdEnter_Click ()
   If frmFcode.Tag = "PlanetX" And Stat(1) = 1 Then
      Plan1.FCode = txtFcode.Text
   End If
   If frmFcode.Tag = "ShipX" And Stat(5) = 1 Then
      guDA4.FCode = txtFcode.Text
   End If
   If frmFcode.Tag = "AuxX" Then
      guF72.FCode(Obj) = txtFcode.Text
   End If
   If frmFcode.Tag = "AutoX" Then
      MsgTxt = txtFcode.Text
   End If
   If frmFcode.Tag = "SBaseX" Then
      Plan1.FCode = txtFcode.Text
   End If
   Unload frmFcode
End Sub

Sub cmdHelp_Click ()
   DoHp Friendly_Codes
End Sub

Sub Form_Activate ()
   txtFcode.SetFocus
   txtFcode.Text = MsgTxt
   Select Case Tag
      Case "ShipX"
         Top = frmShip.Top
         Left = frmShip.Left + 2000
      Case "PlanetX"
         Top = frmPlanet.Top
         Left = frmPlanet.Left + 2000
      Case "AuxX"
         Top = frmWayPoint.Top
         Left = frmWayPoint.Left + 2000
      Case "AutoX"
         Top = frmAuto.Top
         Left = frmAuto.Left + 2000
      Case "SBaseX"
         Top = frmSbase.Top
         Left = frmSbase.Left + 2000
   End Select
   If Left < 0 Or Left > Screen.Width - 2000 Then Left = 0
   If Top < 0 Or Top > Screen.Height Then Top = 0
   iValue00001 = 1
   FormActive = 1
End Sub

Sub Form_GotFocus ()
   txtFcode.SetFocus
End Sub

Sub Form_KeyPress (KeyAscii As Integer)
   If KeyAscii = 13 Then cmdEnter = True
End Sub

Sub Form_Load ()
   frmFcode.Caption = "Friendly Code"
End Sub

Sub Form_Unload (Cancel As Integer)
   Set frmFcode = Nothing
End Sub

Sub txtFcode_GotFocus ()
   txtFcode.SelStart = 0
   txtFcode.SelLength = Len(txtFcode.Text)
End Sub

Sub txtFcode_KeyPress (KeyAscii As Integer)
   If KeyAscii = 13 Then cmdEnter = True
   If KeyAscii > 240 Then KeyAscii = 32
   If KeyAscii < 32 Then
      If KeyAscii <> 8 Then KeyAscii = 32
   End If
End Sub

