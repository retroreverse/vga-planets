VERSION 2.00
Begin Form frmVShip 
   BackColor       =   &H00000000&
   Caption         =   "VShip"
   ClientHeight    =   6075
   ClientLeft      =   75
   ClientTop       =   330
   ClientWidth     =   6885
   ControlBox      =   0
   Height          =   6480
   Icon            =   VSHIP.FRX:0000
   KeyPreview      =   -1
   Left            =   15
   LinkTopic       =   "Form4"
   MaxButton       =   0
   ScaleMode       =   1
   Top             =   -15
   Width           =   7005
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
   Begin Image Image1 
      Height          =   615
      Left            =   5760
      Picture         =   VSHIP.FRX:0302
      Stretch         =   -1
      Top             =   240
      Width           =   855
   End
   Begin Label lblNumber 
      BackStyle       =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   4920
      TabIndex        =   38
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
      TabIndex        =   37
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
      TabIndex        =   36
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
      TabIndex        =   35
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
      TabIndex        =   34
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
      TabIndex        =   33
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
      TabIndex        =   32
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
      TabIndex        =   31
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
      TabIndex        =   2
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
      TabIndex        =   29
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
      TabIndex        =   30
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
      TabIndex        =   28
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
      TabIndex        =   27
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
      TabIndex        =   26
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
      TabIndex        =   25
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
      TabIndex        =   24
      Top             =   4440
      Width           =   2415
   End
   Begin Label lblInfo 
      BackColor       =   &H00000000&
      ForeColor       =   &H0000FFFF&
      Height          =   1095
      Left            =   240
      TabIndex        =   23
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
      TabIndex        =   22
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
      TabIndex        =   21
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
      TabIndex        =   20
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
      TabIndex        =   19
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
      TabIndex        =   18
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
      TabIndex        =   17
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
      TabIndex        =   16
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
      TabIndex        =   15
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
      TabIndex        =   14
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
      TabIndex        =   13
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
      TabIndex        =   12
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
      TabIndex        =   11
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
      TabIndex        =   10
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
      TabIndex        =   9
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
      TabIndex        =   8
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
      TabIndex        =   7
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
      TabIndex        =   6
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
      TabIndex        =   5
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
      TabIndex        =   4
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
      TabIndex        =   3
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
      TabIndex        =   1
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
' VSHIP.FRM - Starship hull specification viewer window
' --------------------------------------------------------------------------
DefInt A-Z
Sub cmdRefresh_Click ()
   ShowRecord
End Sub

Sub Form_KeyDown (KeyCode As Integer, Shift As Integer)
   K$ = LCase$(Chr$(KeyCode))
   If K$ = "g" Then End
End Sub

Sub Form_Load ()
    ' Command line = hull number to show
   AppPath = App.Path
   If Right$(AppPath, 1) <> "\" Then AppPath = AppPath + "\"
   BmpPath = AppPath + "bmp\"
   HullN = Val(Trim$(Command$))
   If HullN = 0 Then End
   f = FreeFile
   Open AppPath + "TRUEHULL.DAT" For Binary As #f
      For r = 1 To 11
         For k = 1 To 20
            Ps = (k - 1) * 2 + (r - 1) * 40 + 1
            Get #f, Ps, TrHulls(k, r)
         Next k
      Next r
   Close #f
   cmdRefresh = True
End Sub

Sub Image1_Click ()
   End
End Sub

' Sub ShowInfo - Show Info
Sub ShowInfo (Ship As Integer)
    Dim CR As String * 1
   CR = Chr$(13)
   T$ = ""
   Select Case Ship%
      Case 3
         T$ = "Will make planets warmer until climate type 50 is reached."
      Case 8
         T$ = "Will make a planet cooler until climate type 50 is reached."
      Case 9, 84
         T$ = "Ship has a Bio-Scanner"
      Case 7
         T$ = "The Loki emits a tachyon pulse that causes all cloaked ships within 10 light years of its' position to come out of cloak. Cloaked ships within 10 LY of a Loki before or after the ship movement phase will uncloak. "
         T$ = T$ + "Cloaked Federation and Lizard ships are completely immune to the effects of the Loki."
      Case 104
         T$ = "Can convert minerals plus supplies to neutronic fuel (neutronium)."
      Case 105
         T$ = "Can convert supply units into minerals."
      Case 39, 41
         T$ = "Ship has glory device."
      Case 44, 45, 46
         T$ = "Ship has gravitonic accelerator. " + CR
         T$ = T$ + "Most ships travel 81 light years at warp 9, but a ship with a GRAVITONIC Accelerator will travel 162 light years at warp 9."
      Case 51, 77, 87
         T$ = "Hyper jump ship " + CR
         T$ = T$ + "Friendly code HYP  will cause a hyperdrive equipped starship to initiate hyper jump if it has a warp setting and a waypoint beyond 21 light years."
      Case 56
         T$ = "Can make Warp Chunnels"
      Case 64
         T$ = "Will make any planet turn into a hot boiling pool of rock and desert (temp 100)."
      Case 96
         T$ = "Ship has a Bio-Scanner " + CR
         T$ = T$ + "Ship has a Ram Scoop which will produce 2 KT of Neutronium per light year traveled by the starship. "
      Case 97
         T$ = "Will convert minerals into Neutronium. It will do this at a rate of one unit of fuel per unit of any other mineral that in placed in the starships cargo holds."
    End Select
    lblInfo = T$
End Sub

' Sub ShowRecord - Show Record
Sub ShowRecord ()












   LoadHull HullN
   Pic = Hull.Pic
   If HullN = 104 Then Pic = 152
   If HullN = 105 Then Pic = 153
   T$ = BmpPath + "VPL" + LTrim$(Str$(Pic)) + ".BMP"
   imgShip.Visible = False
   DoEvents
   lblHull.Caption = Hull.Nm
   For i = 1 To 11
      HasOne = 0
      For j = 1 To 20
         If TrHulls(j, i) = HullN Then HasOne = 1
      Next j
      lblRace(i).Caption = RaceN(i, 3)
      If HasOne = 1 Then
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
   ShowInfo HullN
End Sub

