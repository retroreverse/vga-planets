VERSION 2.00
Begin Form frmShipsStat 
   BackColor       =   &H00000000&
   Caption         =   "Ships"
   ClientHeight    =   6075
   ClientLeft      =   3030
   ClientTop       =   1995
   ClientWidth     =   6885
   ControlBox      =   0
   Height          =   6480
   Icon            =   SHIPSSTA.FRX:0000
   Left            =   2970
   LinkTopic       =   "Form4"
   MaxButton       =   0
   ScaleMode       =   1
   Top             =   1650
   Width           =   7005
   Begin CommandButton cmdBack 
      Caption         =   "Back"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   495
      Left            =   4800
      TabIndex        =   1
      Top             =   240
      Width           =   1815
   End
   Begin CommandButton cmdRefresh 
      Caption         =   "refresh"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   6
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   195
      Left            =   5760
      TabIndex        =   0
      Top             =   960
      Visible         =   0
      Width           =   735
   End
   Begin Label lblNumber 
      BackStyle       =   0
      Caption         =   "Label12"
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   4920
      TabIndex        =   39
      Top             =   1320
      Width           =   1335
   End
   Begin Label Label11 
      BackColor       =   &H00000000&
      BackStyle       =   0
      Caption         =   "Hull Cost      :"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00C0C0C0&
      Height          =   255
      Left            =   120
      TabIndex        =   38
      Top             =   2640
      Width           =   1215
   End
   Begin Label Label10 
      BackColor       =   &H00000000&
      BackStyle       =   0
      Caption         =   "Crew Size     :"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00C0C0C0&
      Height          =   255
      Left            =   120
      TabIndex        =   37
      Top             =   2400
      Width           =   1215
   End
   Begin Label Label9 
      BackColor       =   &H00000000&
      BackStyle       =   0
      Caption         =   "Tech Level    :"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00C0C0C0&
      Height          =   255
      Left            =   120
      TabIndex        =   36
      Top             =   2160
      Width           =   1215
   End
   Begin Label Label7 
      BackColor       =   &H00000000&
      BackStyle       =   0
      Caption         =   "Engines         :"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00C0C0C0&
      Height          =   255
      Left            =   120
      TabIndex        =   35
      Top             =   1920
      Width           =   1215
   End
   Begin Label Label6 
      BackColor       =   &H00000000&
      BackStyle       =   0
      Caption         =   "Fuel Tank     :"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00C0C0C0&
      Height          =   255
      Left            =   120
      TabIndex        =   34
      Top             =   1680
      Width           =   1215
   End
   Begin Label Label5 
      BackColor       =   &H00000000&
      BackStyle       =   0
      Caption         =   "Cargo Room :"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00C0C0C0&
      Height          =   255
      Left            =   120
      TabIndex        =   33
      Top             =   1440
      Width           =   1215
   End
   Begin Label Label2 
      BackColor       =   &H00000000&
      BackStyle       =   0
      Caption         =   "Mass              :"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00C0C0C0&
      Height          =   255
      Left            =   120
      TabIndex        =   32
      Top             =   1200
      Width           =   1215
   End
   Begin Label lblRace 
      BackStyle       =   0
      Caption         =   "11"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   255
      Index           =   11
      Left            =   4560
      TabIndex        =   3
      Top             =   4440
      Width           =   1815
   End
   Begin Label Label4 
      BackStyle       =   0
      Caption         =   "Molybdenum :"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00C0C0C0&
      Height          =   255
      Left            =   1320
      TabIndex        =   30
      Top             =   4080
      Width           =   1335
   End
   Begin Label Label3 
      BackStyle       =   0
      Caption         =   "Tritanium :"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00C0C0C0&
      Height          =   255
      Left            =   1320
      TabIndex        =   31
      Top             =   3840
      Width           =   1215
   End
   Begin Label Label1 
      BackStyle       =   0
      Caption         =   "Duranium :"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00C0C0C0&
      Height          =   255
      Left            =   1320
      TabIndex        =   29
      Top             =   3600
      Width           =   1335
   End
   Begin Label lblCost 
      BackColor       =   &H00000000&
      BackStyle       =   0
      Caption         =   "lblCost"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   1440
      TabIndex        =   28
      Top             =   2640
      Width           =   855
   End
   Begin Label lblCrew 
      BackColor       =   &H00000000&
      BackStyle       =   0
      Caption         =   "lblCrew"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   1440
      TabIndex        =   27
      Top             =   2400
      Width           =   855
   End
   Begin Label lblBeam 
      BackStyle       =   0
      Caption         =   "lblBeam"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   120
      TabIndex        =   26
      Top             =   360
      Width           =   2295
   End
   Begin Label lblCloak 
      BackStyle       =   0
      Caption         =   "{ Ship Has Cloaking Device }"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H000000FF&
      Height          =   255
      Left            =   1320
      TabIndex        =   25
      Top             =   4440
      Width           =   2415
   End
   Begin Label Label23 
      BackColor       =   &H00000000&
      ForeColor       =   &H0000FFFF&
      Height          =   1095
      Left            =   240
      TabIndex        =   24
      Top             =   4800
      Width           =   6375
      WordWrap        =   -1
   End
   Begin Label lblRace 
      BackStyle       =   0
      Caption         =   "9"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   255
      Index           =   9
      Left            =   4560
      TabIndex        =   23
      Top             =   3960
      Width           =   1815
   End
   Begin Label lblRace 
      BackStyle       =   0
      Caption         =   "8"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   255
      Index           =   8
      Left            =   4560
      TabIndex        =   22
      Top             =   3720
      Width           =   1815
   End
   Begin Label lblRace 
      BackStyle       =   0
      Caption         =   "7"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   255
      Index           =   7
      Left            =   4560
      TabIndex        =   21
      Top             =   3480
      Width           =   1815
   End
   Begin Label lblRace 
      BackStyle       =   0
      Caption         =   "6"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   255
      Index           =   6
      Left            =   4560
      TabIndex        =   20
      Top             =   3240
      Width           =   1815
   End
   Begin Label lblRace 
      BackStyle       =   0
      Caption         =   "5"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   255
      Index           =   5
      Left            =   4560
      TabIndex        =   19
      Top             =   3000
      Width           =   1815
   End
   Begin Label lblRace 
      BackStyle       =   0
      Caption         =   "4"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   255
      Index           =   4
      Left            =   4560
      TabIndex        =   18
      Top             =   2760
      Width           =   1815
   End
   Begin Label lblHull 
      BackColor       =   &H00000000&
      Caption         =   "lblHull"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FFFF&
      Height          =   255
      Left            =   2760
      TabIndex        =   17
      Top             =   1680
      Width           =   3855
   End
   Begin Label lblRace 
      BackStyle       =   0
      Caption         =   "3"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   255
      Index           =   3
      Left            =   4560
      TabIndex        =   16
      Top             =   2520
      Width           =   1815
   End
   Begin Label lblRace 
      BackStyle       =   0
      Caption         =   "2"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   255
      Index           =   2
      Left            =   4560
      TabIndex        =   15
      Top             =   2280
      Width           =   1815
   End
   Begin Label lblRace 
      BackStyle       =   0
      Caption         =   "1"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   255
      Index           =   1
      Left            =   4560
      TabIndex        =   14
      Top             =   2040
      Width           =   1815
   End
   Begin Label lblRace 
      BackStyle       =   0
      Caption         =   "10"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   255
      Index           =   10
      Left            =   4560
      TabIndex        =   13
      Top             =   4200
      Width           =   1815
   End
   Begin Label lblEleM 
      BackStyle       =   0
      Caption         =   "lblEleM"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   2760
      TabIndex        =   12
      Top             =   4080
      Width           =   855
   End
   Begin Label lblEleT 
      BackStyle       =   0
      Caption         =   "lblEleT"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   2760
      TabIndex        =   11
      Top             =   3840
      Width           =   855
   End
   Begin Label lblEleD 
      BackStyle       =   0
      Caption         =   "lblEleD"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   2760
      TabIndex        =   10
      Top             =   3600
      Width           =   855
   End
   Begin Label Label8 
      BackColor       =   &H00FFFFFF&
      BackStyle       =   0
      Caption         =   "[ Ore Needed To Build ]"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FF0000&
      Height          =   255
      Left            =   1440
      TabIndex        =   9
      Top             =   3360
      Width           =   2295
   End
   Begin Label lblTech 
      BackColor       =   &H00000000&
      BackStyle       =   0
      Caption         =   "lblTech"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   1440
      TabIndex        =   8
      Top             =   2160
      Width           =   855
   End
   Begin Label lblEngine 
      BackColor       =   &H00000000&
      BackStyle       =   0
      Caption         =   "lblEngine"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   1440
      TabIndex        =   7
      Top             =   1920
      Width           =   855
   End
   Begin Label lblFuel 
      BackColor       =   &H00000000&
      BackStyle       =   0
      Caption         =   "lblFuel"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   1440
      TabIndex        =   6
      Top             =   1680
      Width           =   855
   End
   Begin Label lblCargo 
      BackColor       =   &H00000000&
      BackStyle       =   0
      Caption         =   "lblCargo"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   1440
      TabIndex        =   5
      Top             =   1440
      Width           =   855
   End
   Begin Label lblMass 
      BackColor       =   &H00000000&
      BackStyle       =   0
      Caption         =   "lblMass"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   1440
      TabIndex        =   4
      Top             =   1200
      Width           =   855
   End
   Begin Label lblTorp 
      BackStyle       =   0
      Caption         =   "lblTorp"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   120
      TabIndex        =   2
      Top             =   720
      Width           =   2295
   End
   Begin Image imgShip 
      Height          =   1455
      Left            =   2520
      Top             =   120
      Width           =   1815
   End
End
' --------------------------------------------------------------------------
' SHIPSSTA.FRM - Detailed starship hull statistics window
' --------------------------------------------------------------------------
DefInt A-Z
Sub cmdBack_Click ()
   frmShipsList.Show
   frmShipsStat.Hide
End Sub

Sub cmdRefresh_Click ()
   ShowRecord
End Sub

Sub Form_Load ()
   Left = frmShips.Left
   Top = frmShips.Top
End Sub

' Sub ShowRecord - Show Record
Sub ShowRecord ()
    ' Fill the hull status form with the record of ship HullN










   LoadHull HullN
   Pic = Hull.Pic
   If HullN = 104 Then Pic = 152
   If HullN = 105 Then Pic = 153
   T$ = BmpPath + "VPL" + LTrim$(Str$(Pic)) + ".BMP"
   lblNumber.Caption = Str$(Pic)
   imgShip.Visible = False
   DoEvents
   lblHull.Caption = Hull.Nm
   For i = 1 To 11
      Have = 0
      For j = 1 To 20
         If Hulls(j, i) = HullN Then Have = 1
      Next j
      lblRace(i).Caption = RaceN(i, 3)
      If Have = 1 Then
          lblRace(i).ForeColor = QBColor(10)
      Else
          lblRace(i).ForeColor = QBColor(8)
      End If
   Next i
   If Hull.Weapon > 0 Then
      lblBeam.Caption = "Beam Weapons :" + Str$(Hull.Weapon)
   Else
      lblBeam.Caption = ""
   End If
   If Hull.Tube > 0 Then
      lblTorp.Caption = "Torp Tubes   :" + Str$(Hull.Tube)
   Else
      lblTorp.Caption = ""
   End If
   If Hull.Bays > 0 Then
      lblTorp = "Fighter Bays :" + Str$(Hull.Bays)
   End If
   lblMass = Str$(Hull.Mass)
   lblCargo = Str$(Hull.Cargo)
   lblFuel = Str$(Hull.Fuel)
   lblEngine = Str$(Hull.Engines)
   lblTech = Str$(Hull.Tech)
   lblCrew = Str$(Hull.Crew)
   lblCost = Str$(Hull.Cost)
   lblEleD.Caption = Str$(Hull.Dura)
   lblEleT.Caption = Str$(Hull.Trit)
   lblEleM.Caption = Str$(Hull.Moly)
   If IsCloak(HullN) = 1 Then
      lblCloak.Visible = True
   Else
      lblCloak.Visible = False
   End If
   DoEvents
   imgShip.Picture = LoadPicture(T$)
   imgShip.Visible = True
End Sub

