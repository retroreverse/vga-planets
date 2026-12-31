VERSION 2.00
Begin Form frmLoadTorp 
   BackColor       =   &H00400000&
   BorderStyle     =   3
   Caption         =   "Load Fighters/Torps"
   ClientHeight    =   4065
   ClientLeft      =   120
   ClientTop       =   375
   ClientWidth     =   5565
   Height          =   4470
   Icon            =   LOADTORP.FRX:0000
   KeyPreview      =   -1
   Left            =   60
   LinkTopic       =   "Form1"
   MaxButton       =   0
   MinButton       =   0
   ScaleMode       =   3
   Top             =   30
   Width           =   5685
   Begin SSCommand cmdClose 
      Height          =   495
      Left            =   4560
      Picture         =   LOADTORP.FRX:0302
      TabIndex        =   20
      Top             =   3525
      Width           =   855
   End
   Begin CommandButton cmdHelo 
      Caption         =   "&Help"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Left            =   120
      TabIndex        =   6
      Top             =   3600
      Width           =   735
   End
   Begin CommandButton cmdShip1 
      Caption         =   "F"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Left            =   4200
      TabIndex        =   5
      Top             =   1800
      Width           =   375
   End
   Begin CommandButton cmdShip10 
      Caption         =   "F"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Left            =   3840
      TabIndex        =   4
      Top             =   1800
      Width           =   375
   End
   Begin CommandButton cmdShip100 
      Caption         =   "F"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Left            =   3480
      TabIndex        =   3
      Top             =   1800
      Width           =   375
   End
   Begin CommandButton cmdBase100 
      Caption         =   "F"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Left            =   1680
      TabIndex        =   2
      Top             =   1800
      Width           =   375
   End
   Begin CommandButton cmdBase10 
      Caption         =   "F"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Left            =   1320
      TabIndex        =   1
      Top             =   1800
      Width           =   375
   End
   Begin CommandButton cmdBase1 
      Caption         =   "F"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Left            =   960
      TabIndex        =   0
      Top             =   1800
      Width           =   375
   End
   Begin Label Label1 
      BackStyle       =   0
      Caption         =   "kt"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   13.5
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H000000FF&
      Height          =   375
      Left            =   4800
      TabIndex        =   19
      Top             =   3120
      Width           =   495
   End
   Begin Line Line12 
      BorderColor     =   &H00FF0000&
      BorderWidth     =   5
      X1              =   168
      X2              =   120
      Y1              =   160
      Y2              =   160
   End
   Begin Line Line11 
      BorderColor     =   &H0000FFFF&
      BorderWidth     =   5
      X1              =   168
      X2              =   96
      Y1              =   176
      Y2              =   176
   End
   Begin Line Line10 
      BorderColor     =   &H0000FF00&
      BorderWidth     =   5
      X1              =   168
      X2              =   72
      Y1              =   192
      Y2              =   192
   End
   Begin Line Line9 
      BorderColor     =   &H0000FF00&
      BorderWidth     =   5
      X1              =   200
      X2              =   296
      Y1              =   192
      Y2              =   192
   End
   Begin Line Line8 
      BorderColor     =   &H0000FFFF&
      BorderWidth     =   5
      X1              =   200
      X2              =   272
      Y1              =   176
      Y2              =   176
   End
   Begin Line Line7 
      BorderColor     =   &H00FF0000&
      BorderWidth     =   5
      X1              =   200
      X2              =   248
      Y1              =   160
      Y2              =   160
   End
   Begin Line Line6 
      BorderColor     =   &H0000FF00&
      BorderWidth     =   5
      X1              =   296
      X2              =   296
      Y1              =   144
      Y2              =   192
   End
   Begin Line Line5 
      BorderColor     =   &H0000FFFF&
      BorderWidth     =   5
      X1              =   272
      X2              =   272
      Y1              =   144
      Y2              =   176
   End
   Begin Line Line4 
      BorderColor     =   &H00FF0000&
      BorderWidth     =   5
      X1              =   248
      X2              =   248
      Y1              =   144
      Y2              =   160
   End
   Begin Line Line3 
      BorderColor     =   &H0000FFFF&
      BorderWidth     =   5
      X1              =   96
      X2              =   96
      Y1              =   144
      Y2              =   176
   End
   Begin Line Line2 
      BorderColor     =   &H00FF0000&
      BorderWidth     =   5
      X1              =   120
      X2              =   120
      Y1              =   144
      Y2              =   160
   End
   Begin Line Line1 
      BorderColor     =   &H0000FF00&
      BorderWidth     =   5
      X1              =   72
      X2              =   72
      Y1              =   144
      Y2              =   192
   End
   Begin Label Label12 
      BackStyle       =   0
      Caption         =   "Starship"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FFFF&
      Height          =   255
      Left            =   4680
      TabIndex        =   18
      Top             =   960
      Width           =   855
   End
   Begin Label Label11 
      BackStyle       =   0
      Caption         =   "Starbase"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FFFF&
      Height          =   255
      Left            =   120
      TabIndex        =   17
      Top             =   960
      Width           =   855
   End
   Begin Label lblCargoRoom 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   13.5
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H000000FF&
      Height          =   375
      Left            =   3480
      TabIndex        =   16
      Top             =   3120
      Width           =   1215
   End
   Begin Label lblType 
      Alignment       =   2
      BackStyle       =   0
      BorderStyle     =   1
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   240
      TabIndex        =   15
      Top             =   1320
      Width           =   5055
   End
   Begin Label lblShipTorp 
      Alignment       =   2
      BackColor       =   &H00000000&
      Caption         =   "0"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   15
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H000000FF&
      Height          =   375
      Left            =   4680
      TabIndex        =   14
      Top             =   1800
      Width           =   735
   End
   Begin Label lblBaseTorp 
      Alignment       =   2
      BackColor       =   &H00000000&
      Caption         =   "0"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   15
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H000000FF&
      Height          =   375
      Left            =   120
      TabIndex        =   13
      Top             =   1800
      Width           =   735
   End
   Begin Label Label6 
      BackStyle       =   0
      Caption         =   "Cargo Room Remaining:"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FFFF&
      Height          =   375
      Left            =   840
      TabIndex        =   12
      Top             =   3120
      Width           =   2535
   End
   Begin Label Label5 
      Alignment       =   2
      BackStyle       =   0
      Caption         =   "1"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H000000FF&
      Height          =   255
      Left            =   2520
      TabIndex        =   11
      Top             =   2760
      Width           =   495
   End
   Begin Label Label4 
      Alignment       =   2
      BackStyle       =   0
      Caption         =   "10"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H000000FF&
      Height          =   255
      Left            =   2520
      TabIndex        =   10
      Top             =   2520
      Width           =   495
   End
   Begin Label Label3 
      Alignment       =   2
      BackStyle       =   0
      Caption         =   "100 "
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H000000FF&
      Height          =   255
      Left            =   2520
      TabIndex        =   9
      Top             =   2280
      Width           =   495
   End
   Begin Label lblClass 
      Alignment       =   2
      BackStyle       =   0
      BorderStyle     =   1
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FFFF&
      Height          =   255
      Left            =   360
      TabIndex        =   8
      Top             =   480
      Width           =   4935
   End
   Begin Label lblName 
      Alignment       =   2
      BackStyle       =   0
      BorderStyle     =   1
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FFFF&
      Height          =   255
      Left            =   360
      TabIndex        =   7
      Top             =   120
      Width           =   4935
   End
End
' --------------------------------------------------------------------------
' LOADTORP.FRM - Load torpedoes and fighters onto starship dialog
' --------------------------------------------------------------------------
DefInt A-Z
Dim aa As Integer
Dim ba As Integer
Sub cmdBase1_Click ()
   ShowTorp -1
End Sub

Sub cmdBase10_Click ()
   ShowTorp -10
End Sub

Sub cmdBase100_Click ()
   ShowTorp -100
End Sub

Sub cmdClose_Click ()
   ErrGhost giGa10EC(giGa1118)
   UpdSbaseDat2 giGa1118
   frmSbase.lblFighters.Caption = Base1.Fightr
   If Stat(7) = 1 Then gi1D92 = 1
   Unload frmLoadTorp
End Sub

Sub cmdHelo_Click ()
   DoHp Torpedo_Construction
End Sub

Sub cmdShip1_Click ()
   ShowTorp 1
End Sub

Sub cmdShip10_Click ()
   ShowTorp 10
End Sub

Sub cmdShip100_Click ()
   ShowTorp 100
End Sub

Sub Form_Activate ()
   i1 = 0
   If guDA4.Bays > 0 Then i1 = 1
   If guDA4.TorpNo > 0 Then i1 = 2
   aa = i1
   If i1 = 0 Then frmLoadTorp.Hide
   If i1 = 1 Then
      lblType.Caption = "Fighters"
      lblBaseTorp.Caption = Str(Base1.Fightr)
      lblShipTorp.Caption = Str(guDA4.Tube)
   End If
   If i1 = 2 Then
      ReadTorp guDA4.Torp, 1
      lblType.Caption = guGaEE4.Nm
      ba = guDA4.Torp
      lblBaseTorp.Caption = Str(Base1.TorpStored(ba))
      lblShipTorp.Caption = Str(guDA4.Tube)
   End If
   lblName.Caption = guDA4.Nm
   XLoadHul guDA4.Hull, 1
   lblClass.Caption = guGaE80.Nm
   lblCargoRoom.Caption = Str(CargoRoom())
   FormActive = 1
End Sub

Sub Form_KeyDown (KeyCode As Integer, Shift As Integer)
    Static ca As Integer
    Static u78 As Integer




   If ca = 1 Then Exit Sub
   ca = 1
   Select Case KeyCode
      Case &H25
         i2 = -1
      Case &H27
         i2 = 1
   End Select
   If Shift = 1 Then i2 = i2 * 100
   ShowTorp i2
   ca = 0
End Sub

Sub Form_KeyPress (KeyAscii As Integer)
   s1$ = LCase(Chr$(KeyAscii))
   If s1$ = "g" Then
      ErrGhost giGa10EC(giGa1118)
      UpdSbaseDat2 giGa1118
      frmSbase.lblFighters.Caption = Base1.Fightr
      Unload frmLoadTorp
   End If
   If s1$ = "h" Then i2 = True
End Sub

Sub Form_Load ()
   frmLoadTorp.Move frmSbase.Left, frmSbase.Top
End Sub

Sub Form_Unload (Cancel As Integer)
   If giGa1118 > 0 Then
      ErrGhost giGa10EC(giGa1118)
      UpdSbaseDat2 giGa1118
      gsG1B02 = " Blue 27"
      WarnBase giGa1146(giGa111A)
      XLoadBaseD giGa1102(giGa111A)
      UpdPlanData2 giGa111A
   End If
   Set frmLoadTorp = Nothing
End Sub

' Sub ShowTorp - Show Torp
Sub ShowTorp (pi1 As Integer)

   i2 = Abs(pi1%)
   If aa = 1 Then
      If pi1 < 0 Then
         i3 = 60 - Base1.Fightr
         If i2 > i3 Then i2 = i3
         If i2 > guDA4.Tube Then i2 = guDA4.Tube
         Base1.Fightr = Base1.Fightr + i2
         guDA4.Tube = guDA4.Tube - i2
      End If
      If pi1 > 0 Then
         i3 = CargoRoom()
         If i2 > i3 Then i2 = i3
         If i2 > Base1.Fightr Then i2 = Base1.Fightr
         Base1.Fightr = Base1.Fightr - i2
         guDA4.Tube = guDA4.Tube + i2
      End If
      lblBaseTorp.Caption = Str(Base1.Fightr)
   End If
   If aa = 2 Then
      If pi1 < 0 Then
         If i2 > guDA4.Tube Then i2 = guDA4.Tube
         Base1.TorpStored(ba) = Base1.TorpStored(ba) + i2
         guDA4.Tube = guDA4.Tube - i2
      End If
      If pi1 > 0 Then
         i3 = CargoRoom()
         If i2 > i3 Then i2 = i3
         If i2 > Base1.TorpStored(ba) Then i2 = Base1.TorpStored(ba)
         Base1.TorpStored(ba) = Base1.TorpStored(ba) - i2
         guDA4.Tube = guDA4.Tube + i2
      End If
      lblBaseTorp.Caption = Str(Base1.TorpStored(ba))
   End If
   lblCargoRoom.Caption = CargoRoom()
   lblShipTorp.Caption = Str(guDA4.Tube)
   If Stat(5) = 1 Then
      frmShip.lblFish.Caption = Str(guDA4.Tube)
   End If
End Sub

