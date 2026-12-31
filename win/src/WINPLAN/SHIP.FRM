VERSION 2.00
Begin Form frmShip 
   BackColor       =   &H00404040&
   Caption         =   "Starships"
   ClientHeight    =   5925
   ClientLeft      =   90
   ClientTop       =   315
   ClientWidth     =   6975
   ClipControls    =   0
   Height          =   6330
   Icon            =   SHIP.FRX:0000
   KeyPreview      =   -1
   Left            =   30
   LinkTopic       =   "Form1"
   MinButton       =   0
   ScaleMode       =   3
   Top             =   -30
   Visible         =   0
   Width           =   7095
   Begin VideoSoftElastic VSElastic1 
      Align           =   5
      AutoSizeChildren =   7
      BackColor       =   &H00404040&
      BevelInnerWidth =   0
      BevelOuter      =   0
      BevelOuterWidth =   0
      BorderWidth     =   0
      ChildSpacing    =   1
      ConvInfo        =   SHIP.FRX:0302
      Height          =   5925
      IntBkg          =   &H00404040&
      Left            =   0
      TabIndex        =   69
      Top             =   0
      Width           =   6975
      Begin SSCommand cmdInfo 
         Height          =   375
         Left            =   2385
         Picture         =   SHIP.FRX:0311
         TabIndex        =   81
         Top             =   3960
         Width           =   360
      End
      Begin MabryTips Tips1 
         BackColor       =   &H0080FFFF&
         Caption         =   "Tips1"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   270
         Interval        =   750
         Interval2       =   165
         Left            =   6540
         TipAlignment    =   0
         Top             =   4200
         UseTag          =   -1
         Width           =   540
         XOffset         =   4
         YOffset         =   16
      End
      Begin SSPanel panEleN 
         BackColor       =   &H00400000&
         BevelOuter      =   1
         ForeColor       =   &H00FFFFFF&
         Height          =   195
         Left            =   1320
         TabIndex        =   80
         Top             =   2340
         Width           =   1215
         Begin Shape ledBurn 
            BackColor       =   &H0000FFFF&
            BorderColor     =   &H0000FFFF&
            BorderStyle     =   2
            FillColor       =   &H0000FFFF&
            FillStyle       =   7
            Height          =   255
            Left            =   0
            Top             =   0
            Width           =   375
         End
         Begin Shape ledEleN 
            BackColor       =   &H000000FF&
            BackStyle       =   1
            Height          =   100
            Left            =   0
            Top             =   50
            Width           =   615
         End
      End
      Begin SSPanel panCargo 
         BackColor       =   &H00000000&
         BevelOuter      =   1
         Caption         =   "56"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FFFFFF&
         Height          =   210
         Left            =   3330
         TabIndex        =   44
         Top             =   5670
         Width           =   2280
         Begin Shape ledEleC 
            BackColor       =   &H00C0C0C0&
            BackStyle       =   1
            BorderStyle     =   0
            Height          =   255
            Left            =   360
            Top             =   0
            Width           =   135
         End
         Begin Shape ledFish 
            BackColor       =   &H000000C0&
            BackStyle       =   1
            BorderColor     =   &H000000FF&
            Height          =   255
            Left            =   1680
            Top             =   0
            Width           =   615
         End
         Begin Shape ledEleM 
            BackColor       =   &H0000FF00&
            BackStyle       =   1
            BorderStyle     =   0
            Height          =   255
            Left            =   1200
            Top             =   0
            Width           =   495
         End
         Begin Shape ledEleT 
            BackColor       =   &H00FF0000&
            BackStyle       =   1
            BorderStyle     =   0
            Height          =   255
            Left            =   840
            Top             =   0
            Width           =   375
         End
         Begin Shape ledEleD 
            BackColor       =   &H0000FFFF&
            BackStyle       =   1
            BorderStyle     =   0
            Height          =   255
            Left            =   480
            Top             =   0
            Width           =   375
         End
         Begin Shape ledEleS 
            BackColor       =   &H000080FF&
            BackStyle       =   1
            BorderStyle     =   0
            Height          =   255
            Left            =   0
            Tag             =   "Supplies"
            Top             =   0
            Width           =   375
         End
      End
      Begin SSPanel panShip 
         BackColor       =   &H00400000&
         Caption         =   "Accessing Pixel Matrix"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FFFFFF&
         Height          =   1500
         Left            =   120
         TabIndex        =   68
         Top             =   720
         Width           =   1590
         Begin Image imgShip 
            Height          =   1575
            Left            =   0
            Stretch         =   -1
            Top             =   0
            Width           =   1600
         End
      End
      Begin SSCommand cmdSurvey 
         Height          =   345
         Left            =   4335
         Picture         =   SHIP.FRX:047B
         TabIndex        =   79
         Top             =   3555
         Width           =   435
      End
      Begin SSCommand cmdFind 
         Height          =   345
         Left            =   5670
         Picture         =   SHIP.FRX:0615
         TabIndex        =   78
         Top             =   3555
         Width           =   435
      End
      Begin SSCommand cmdUFO 
         Height          =   345
         Left            =   6105
         Picture         =   SHIP.FRX:07AF
         TabIndex        =   77
         Top             =   3555
         Width           =   450
      End
      Begin CommandButton cmdResize 
         Height          =   255
         Left            =   6645
         TabIndex        =   76
         Top             =   3960
         Visible         =   0
         Width           =   375
      End
      Begin SSCommand cmdLongWP 
         Height          =   345
         Left            =   3450
         Picture         =   SHIP.FRX:0901
         TabIndex        =   75
         Top             =   3555
         Width           =   435
      End
      Begin SSCommand cmdFact 
         Height          =   345
         Left            =   3885
         Picture         =   SHIP.FRX:0A53
         TabIndex        =   74
         Top             =   3555
         Width           =   450
      End
      Begin SSCommand cmdLock 
         Height          =   350
         Left            =   5220
         Picture         =   SHIP.FRX:0BED
         TabIndex        =   73
         Top             =   3555
         Width           =   450
      End
      Begin SSCommand cmdClose 
         Height          =   465
         Left            =   6195
         Picture         =   SHIP.FRX:0D57
         TabIndex        =   72
         Tag             =   "Goodbye"
         Top             =   5445
         Width           =   735
      End
      Begin SSCommand cmdNorm 
         Height          =   375
         Left            =   5715
         Picture         =   SHIP.FRX:0F61
         TabIndex        =   71
         Top             =   5520
         Width           =   480
      End
      Begin PictureBox picmap 
         AutoRedraw      =   -1
         BackColor       =   &H00000000&
         FillStyle       =   2
         Height          =   3510
         Left            =   2970
         ScaleMode       =   3
         TabIndex        =   70
         Top             =   0
         Width           =   3960
         Begin Line Line1 
            X1              =   0
            X2              =   0
            Y1              =   232
            Y2              =   392
         End
      End
      Begin CommandButton cmdN 
         BackColor       =   &H00000000&
         Caption         =   "&N"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   375
         Left            =   2580
         TabIndex        =   0
         Top             =   0
         Width           =   360
      End
      Begin CommandButton cmdX 
         BackColor       =   &H00000000&
         Caption         =   "&X"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   375
         Left            =   2580
         TabIndex        =   7
         Top             =   2655
         Width           =   360
      End
      Begin CommandButton cmdV 
         BackColor       =   &H00000000&
         Caption         =   "&V"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   375
         Left            =   2580
         TabIndex        =   5
         Top             =   1935
         Width           =   360
      End
      Begin CommandButton cmdD 
         BackColor       =   &H00000000&
         Caption         =   "&D"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   375
         Left            =   2580
         TabIndex        =   4
         Top             =   1560
         Width           =   360
      End
      Begin CommandButton cmdWarp 
         BackColor       =   &H00000000&
         Caption         =   "&W"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   390
         Left            =   6525
         TabIndex        =   16
         Top             =   4440
         Width           =   375
      End
      Begin CommandButton cmdXY 
         BackColor       =   &H00000000&
         Caption         =   "&Y"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   375
         Left            =   6525
         TabIndex        =   17
         Top             =   5040
         Width           =   375
      End
      Begin SpinButton spnShip 
         BackColor       =   &H00008000&
         BorderColor     =   &H00FF0000&
         ForeColor       =   &H0000FF00&
         Height          =   735
         Left            =   2580
         SpinBackColor   =   &H00008000&
         SpinForeColor   =   &H80000008&
         Top             =   720
         Width           =   360
      End
      Begin CommandButton cmdC 
         BackColor       =   &H00000000&
         Caption         =   "&C"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   375
         Left            =   2760
         TabIndex        =   9
         Tag             =   "Beam cargo to and from planet"
         Top             =   3960
         Width           =   390
      End
      Begin CommandButton cmdT 
         BackColor       =   &H00000000&
         Caption         =   "&T"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   375
         Left            =   2760
         TabIndex        =   8
         Top             =   3600
         Width           =   390
      End
      Begin CommandButton cmdF 
         BackColor       =   &H00000000&
         Caption         =   "&F"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   375
         Left            =   2760
         TabIndex        =   13
         Top             =   4950
         Width           =   390
      End
      Begin CommandButton cmdE 
         BackColor       =   &H00000000&
         Caption         =   "&E"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   375
         Left            =   2760
         TabIndex        =   11
         Top             =   4590
         Width           =   390
      End
      Begin CommandButton cmdM 
         BackColor       =   &H00000000&
         Caption         =   "&M"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   375
         Left            =   2415
         TabIndex        =   12
         Top             =   4950
         Width           =   360
      End
      Begin SSCommand cmdB 
         Height          =   510
         Left            =   1935
         Picture         =   SHIP.FRX:10CB
         TabIndex        =   2
         Top             =   1320
         Width           =   495
      End
      Begin SSCommand cmdP 
         Height          =   495
         Left            =   1935
         Picture         =   SHIP.FRX:12D5
         TabIndex        =   3
         Top             =   1815
         Width           =   495
      End
      Begin SSCommand cmdS 
         Height          =   495
         Left            =   1935
         Picture         =   SHIP.FRX:14DF
         TabIndex        =   1
         Top             =   840
         Width           =   495
      End
      Begin SSCommand cmdChart 
         Height          =   345
         Left            =   4770
         Picture         =   SHIP.FRX:16E9
         TabIndex        =   14
         Top             =   3555
         Width           =   450
      End
      Begin SSCommand cmdL 
         Height          =   375
         Left            =   2580
         Picture         =   SHIP.FRX:1C4F
         TabIndex        =   6
         Top             =   2280
         Width           =   360
      End
      Begin CommandButton cmdHelp 
         BackColor       =   &H00000000&
         Caption         =   "?"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   350
         Left            =   6555
         TabIndex        =   15
         Top             =   3555
         Width           =   375
      End
      Begin CommandButton cmdJettison 
         BackColor       =   &H00000000&
         Caption         =   "&J"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   375
         Left            =   2415
         TabIndex        =   10
         Top             =   4590
         Width           =   360
      End
      Begin Shape Shape2 
         BorderColor     =   &H00FFFFFF&
         Height          =   3525
         Left            =   2955
         Top             =   0
         Width           =   4050
      End
      Begin Shape ledAuto 
         FillColor       =   &H0000FF00&
         FillStyle       =   0
         Height          =   255
         Left            =   3330
         Top             =   3600
         Width           =   135
      End
      Begin Shape ledNOTE 
         BorderColor     =   &H0000FF00&
         BorderWidth     =   3
         Height          =   495
         Left            =   5940
         Top             =   4920
         Visible         =   0
         Width           =   480
      End
      Begin Label lblName 
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FFFF&
         Height          =   255
         Left            =   120
         TabIndex        =   18
         Top             =   120
         Width           =   2310
      End
      Begin Label lblClass 
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   6
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FFFFFF&
         Height          =   255
         Left            =   120
         TabIndex        =   19
         Top             =   360
         Width           =   2790
      End
      Begin Label lblID 
         BackColor       =   &H00404040&
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   7.5
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FF00&
         Height          =   255
         Left            =   1785
         TabIndex        =   20
         Top             =   600
         Width           =   750
      End
      Begin Label Label 
         BackColor       =   &H00404040&
         BackStyle       =   0
         Caption         =   "Fuel:"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   7.5
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FFFFFF&
         Height          =   255
         Index           =   0
         Left            =   120
         TabIndex        =   21
         Top             =   2280
         Width           =   615
      End
      Begin Label Label 
         BackColor       =   &H00404040&
         BackStyle       =   0
         Caption         =   "Engines:"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   7.5
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FFFFFF&
         Height          =   255
         Index           =   1
         Left            =   120
         TabIndex        =   22
         Top             =   2535
         Width           =   750
      End
      Begin Label Label 
         BackColor       =   &H00404040&
         BackStyle       =   0
         Caption         =   "Beams:"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   7.5
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FFFFFF&
         Height          =   255
         Index           =   2
         Left            =   120
         TabIndex        =   23
         Top             =   2775
         Width           =   750
      End
      Begin Label lblTB 
         BackColor       =   &H00404040&
         BackStyle       =   0
         Caption         =   "Tubes:"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   7.5
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FFFFFF&
         Height          =   255
         Left            =   120
         TabIndex        =   24
         Top             =   3015
         Width           =   750
      End
      Begin Label lblNTB 
         BackColor       =   &H00404040&
         BackStyle       =   0
         Caption         =   "Number Of Torpdeos:"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   7.5
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FFFFFF&
         Height          =   255
         Left            =   120
         TabIndex        =   25
         Top             =   3255
         Width           =   2220
      End
      Begin Label Label 
         BackColor       =   &H00404040&
         BackStyle       =   0
         Caption         =   "Damage:"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   7.5
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FFFFFF&
         Height          =   255
         Index           =   3
         Left            =   120
         TabIndex        =   26
         Top             =   3495
         Width           =   750
      End
      Begin Label Label 
         BackColor       =   &H00404040&
         BackStyle       =   0
         Caption         =   "Crew:"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   7.5
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FFFFFF&
         Height          =   255
         Index           =   5
         Left            =   120
         TabIndex        =   27
         Top             =   3735
         Width           =   750
      End
      Begin Label Label 
         BackColor       =   &H00404040&
         BackStyle       =   0
         Caption         =   "Colonists:"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   7.5
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FFFFFF&
         Height          =   255
         Index           =   6
         Left            =   120
         TabIndex        =   28
         Top             =   3975
         Width           =   855
      End
      Begin Label Label 
         BackColor       =   &H00000000&
         BackStyle       =   0
         Caption         =   "Supplies:"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   7.5
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FFFFFF&
         Height          =   270
         Index           =   7
         Left            =   120
         TabIndex        =   29
         Top             =   4200
         Width           =   855
      End
      Begin Label Label 
         BackColor       =   &H00404040&
         BackStyle       =   0
         Caption         =   "Duranium:"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   7.5
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FFFFFF&
         Height          =   255
         Index           =   8
         Left            =   120
         TabIndex        =   30
         Top             =   4470
         Width           =   975
      End
      Begin Label Label 
         BackColor       =   &H00404040&
         BackStyle       =   0
         Caption         =   "Tritanium:"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   7.5
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FFFFFF&
         Height          =   255
         Index           =   9
         Left            =   120
         TabIndex        =   31
         Top             =   4710
         Width           =   975
      End
      Begin Label Label 
         BackColor       =   &H00404040&
         BackStyle       =   0
         Caption         =   "Molybdenum:"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   7.5
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FFFFFF&
         Height          =   255
         Index           =   10
         Left            =   120
         TabIndex        =   32
         Top             =   4920
         Width           =   1215
      End
      Begin Label Label 
         BackColor       =   &H00404040&
         BackStyle       =   0
         Caption         =   "Friendly Code:"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   7.5
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FFFFFF&
         Height          =   255
         Index           =   11
         Left            =   120
         TabIndex        =   33
         Top             =   5160
         Width           =   1455
      End
      Begin Label Label 
         BackColor       =   &H00404040&
         BackStyle       =   0
         Caption         =   "MC:"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   7.5
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FFFFFF&
         Height          =   255
         Index           =   4
         Left            =   1545
         TabIndex        =   34
         Top             =   3480
         Width           =   390
      End
      Begin Label Label 
         BackColor       =   &H00404040&
         BackStyle       =   0
         Caption         =   "Primary Enemy:"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   7.5
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FFFFFF&
         Height          =   255
         Index           =   12
         Left            =   120
         TabIndex        =   35
         Top             =   5430
         Width           =   1335
      End
      Begin Label Label 
         BackColor       =   &H00404040&
         BackStyle       =   0
         Caption         =   "Mission:"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   7.5
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FFFFFF&
         Height          =   255
         Index           =   13
         Left            =   120
         TabIndex        =   36
         Top             =   5670
         Width           =   855
      End
      Begin Label Label 
         BackColor       =   &H00404040&
         BackStyle       =   0
         Caption         =   "Location:"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   7.5
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FFFFFF&
         Height          =   255
         Index           =   14
         Left            =   3330
         TabIndex        =   37
         Top             =   3975
         Width           =   840
      End
      Begin Label Label 
         BackColor       =   &H00404040&
         BackStyle       =   0
         Caption         =   "Waypoint:"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   7.5
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FFFFFF&
         Height          =   270
         Index           =   15
         Left            =   3330
         TabIndex        =   38
         Top             =   4215
         Width           =   840
      End
      Begin Label Label 
         BackColor       =   &H00404040&
         BackStyle       =   0
         Caption         =   "Distance:"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   7.5
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FFFFFF&
         Height          =   255
         Index           =   16
         Left            =   3330
         TabIndex        =   39
         Top             =   4470
         Width           =   840
      End
      Begin Label Label 
         BackColor       =   &H00404040&
         BackStyle       =   0
         Caption         =   "Speed:"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   7.5
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FFFFFF&
         Height          =   255
         Index           =   17
         Left            =   3330
         TabIndex        =   40
         Top             =   4710
         Width           =   840
      End
      Begin Line Line2 
         BorderColor     =   &H0000FFFF&
         X1              =   3255
         X2              =   3255
         Y1              =   3495
         Y2              =   5895
      End
      Begin Label Label 
         BackColor       =   &H00404040&
         BackStyle       =   0
         Caption         =   "E.T.A. :"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   7.5
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FFFFFF&
         Height          =   255
         Index           =   18
         Left            =   3330
         TabIndex        =   41
         Top             =   4950
         Width           =   720
      End
      Begin Label Label 
         BackColor       =   &H00404040&
         BackStyle       =   0
         Caption         =   "Fuel Needed:"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   7.5
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FFFFFF&
         Height          =   255
         Index           =   19
         Left            =   3330
         TabIndex        =   42
         Top             =   5190
         Width           =   1185
      End
      Begin Label Label 
         BackColor       =   &H00404040&
         BackStyle       =   0
         Caption         =   "Ship Mass:"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   7.5
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FFFFFF&
         Height          =   255
         Index           =   20
         Left            =   3330
         TabIndex        =   43
         Top             =   5400
         Width           =   960
      End
      Begin Shape Shape1 
         BackStyle       =   1
         BorderColor     =   &H00404040&
         FillColor       =   &H000000FF&
         FillStyle       =   0
         Height          =   135
         Left            =   6525
         Top             =   4920
         Width           =   375
      End
      Begin Label lblEleN 
         Alignment       =   1
         BackColor       =   &H00404040&
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   7.5
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FF00&
         Height          =   255
         Left            =   720
         TabIndex        =   45
         Top             =   2280
         Width           =   495
      End
      Begin Label lblEngines 
         Alignment       =   1
         BackColor       =   &H00404040&
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   7.5
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FF00&
         Height          =   255
         Left            =   840
         TabIndex        =   46
         Top             =   2520
         Width           =   1680
      End
      Begin Label lblWeapons 
         BackColor       =   &H00404040&
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   7.5
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FF00&
         Height          =   255
         Left            =   840
         TabIndex        =   47
         Top             =   2775
         Width           =   1710
      End
      Begin Label lblTubes 
         BackColor       =   &H00404040&
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   7.5
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FF00&
         Height          =   255
         Left            =   840
         TabIndex        =   48
         Top             =   3000
         Width           =   2085
      End
      Begin Label lblFish 
         BackColor       =   &H00404040&
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   7.5
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FF00&
         Height          =   255
         Left            =   2385
         TabIndex        =   49
         Top             =   3255
         Width           =   480
      End
      Begin Label lblDamage 
         BackColor       =   &H00404040&
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   7.5
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FF00&
         Height          =   255
         Left            =   840
         TabIndex        =   50
         Top             =   3495
         Width           =   615
      End
      Begin Label lblCash 
         BackColor       =   &H00404040&
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   7.5
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FF00&
         Height          =   255
         Left            =   1905
         TabIndex        =   51
         Top             =   3480
         Width           =   840
      End
      Begin Label lblCrew 
         BackColor       =   &H00404040&
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   7.5
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FF00&
         Height          =   255
         Left            =   1305
         TabIndex        =   52
         Top             =   3720
         Width           =   1110
      End
      Begin Label lblEleC 
         BackColor       =   &H00404040&
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   7.5
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FF00&
         Height          =   255
         Left            =   1305
         TabIndex        =   53
         Top             =   3960
         Width           =   1005
      End
      Begin Label lblEleS 
         BackColor       =   &H00404040&
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   7.5
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FF00&
         Height          =   270
         Left            =   1320
         TabIndex        =   54
         Top             =   4215
         Width           =   990
      End
      Begin Label lblEleD 
         BackColor       =   &H00404040&
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   7.5
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FF00&
         Height          =   255
         Left            =   1305
         TabIndex        =   55
         Top             =   4470
         Width           =   1005
      End
      Begin Label lblEleT 
         BackColor       =   &H00404040&
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   7.5
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FF00&
         Height          =   255
         Left            =   1320
         TabIndex        =   56
         Top             =   4710
         Width           =   990
      End
      Begin Label lblEleM 
         BackColor       =   &H00404040&
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   7.5
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FF00&
         Height          =   255
         Left            =   1305
         TabIndex        =   57
         Top             =   4950
         Width           =   1005
      End
      Begin Label lblFcode 
         BackColor       =   &H00404040&
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   7.5
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FF00&
         Height          =   255
         Left            =   1680
         TabIndex        =   58
         Top             =   5190
         Width           =   630
      End
      Begin Label lblEnemy 
         BackColor       =   &H00404040&
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   7.5
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FF00&
         Height          =   255
         Left            =   1545
         TabIndex        =   59
         Top             =   5400
         Width           =   1710
      End
      Begin Label lblMission 
         BackColor       =   &H00404040&
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   7.5
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FF00&
         Height          =   255
         Left            =   945
         TabIndex        =   60
         Top             =   5640
         Width           =   2310
      End
      Begin Label lblLocation 
         BackColor       =   &H00404040&
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   7.5
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FF00&
         Height          =   255
         Left            =   4320
         TabIndex        =   61
         Top             =   3975
         Width           =   2580
      End
      Begin Label lblWaypoint 
         BackColor       =   &H00404040&
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   7.5
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FF00&
         Height          =   270
         Left            =   4320
         TabIndex        =   62
         Top             =   4200
         Width           =   2580
      End
      Begin Label lblDistance 
         BackColor       =   &H00404040&
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   7.5
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FF00&
         Height          =   255
         Left            =   4320
         TabIndex        =   63
         Top             =   4440
         Width           =   2085
      End
      Begin Label lblSpeed 
         BackColor       =   &H00404040&
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   7.5
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FF00&
         Height          =   255
         Left            =   4320
         TabIndex        =   64
         Top             =   4710
         Width           =   1380
      End
      Begin Label lblETA 
         BackColor       =   &H00404040&
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   7.5
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FF00&
         Height          =   255
         Left            =   4320
         TabIndex        =   65
         Top             =   4950
         Width           =   1380
      End
      Begin Label lblBurn 
         BackColor       =   &H00404040&
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   7.5
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FF00&
         Height          =   255
         Left            =   4665
         TabIndex        =   66
         Top             =   5190
         Width           =   1035
      End
      Begin Label lblMass 
         BackColor       =   &H00404040&
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   7.5
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FF00&
         Height          =   255
         Left            =   4290
         TabIndex        =   67
         Top             =   5400
         Width           =   1425
      End
      Begin Image cmdNote 
         Height          =   480
         Left            =   5925
         Picture         =   SHIP.FRX:1E59
         Top             =   4920
         Width           =   480
      End
   End
End
' --------------------------------------------------------------------------
' SHIP.FRM - Main starship management window
' --------------------------------------------------------------------------
DefInt A-Z
Dim mVar1A As Integer
Sub cmdB_Click ()



   iVa1 = 0
   For iVa2 = 1 To 500
      If giGa104C(iVa2) = guDA4.XPosn Then
         If giGa1062(iVa2) = guDA4.YPosn Then
            If giGa1146(iVa2) > 0 Then iVa1 = iVa2
         End If
      End If
   Next iVa2
   If iVa1 > 0 Then
      If giGa111A > 0 Then
         XLoadBaseD giGa1102(giGa111A)
         UpdPlanData2 giGa111A
         If giGa1146(giGa111A) > 0 Then
            gsG1B02 = " Blue 4"
            WarnBase giGa1146(giGa111A)
         End If
      End If
      giGa111A = iVa1
      ReadShipDt giGa1102(giGa111A)
      PrefDumpData giGa111A
      PrepRace giGa1146(giGa111A)
      If Stat(1) = 1 Then
         LoadPlanFrm
         DrawPlanM
         FindOrbitP
         frmPlanet.vsbPlanet.Tag = "noloopX"
         frmPlanet.vsbPlanet.Value = giGa111A
         frmPlanet.vsbPlanet.Tag = ""
      End If
      If Stat(6) <> 1 Then
         Stat(6) = 1
         frmSbase.Show
      End If
      XBaseShowF
      XStarOrbt
      XShowBas
      frmSbase.Show
      frmSbase.SetFocus
   End If
End Sub

Sub cmdC_Click ()





   iVa1 = 0
   iVa2 = 0
   For iVa3 = 1 To 500
      If guDA4.XPosn = giGa104C(iVa3) Then
         If guDA4.YPosn = giGa1062(iVa3) Then
            If gi10EA = giGa1078(iVa3) Then
               iVa1 = iVa3
            Else
               iVa2 = iVa3
            End If
         End If
      End If
   Next iVa3
   If iVa1 > 0 Then
      If Stat(6) = 1 And giGa1146(iVa1) = 0 Then
         frmSbase.cmdClose = True
      End If
      If giGa111A > 0 Then
         If giGa1102(giGa111A) > 0 Then
            XLoadBaseD giGa1102(giGa111A)
            UpdPlanData2 giGa111A
            If giGa1146(giGa111A) > 0 Then
               gsG1B02 = " Blue 5"
               WarnBase giGa1146(giGa111A)
            End If
         End If
      End If
      giGa111A = iVa1
      If Stat(1) = 1 Then
         LoadPlanFrm
         DrawPlanM
         FindOrbitP
         If giGa1146(giGa111A) > 0 Then PrepRace giGa1146(giGa111A)
         frmPlanet.vsbPlanet.Tag = "noloopX"
         frmPlanet.vsbPlanet.Value = giGa111A
         frmPlanet.vsbPlanet.Tag = ""
      Else
         ReadShipDt giGa1102(giGa111A)
         PrefDumpData giGa111A
         If giGa1146(giGa111A) > 0 Then
            PrepRace giGa1146(giGa111A)
            If Stat(6) = 1 Then
               XBaseShowF
               XShowBas
               XStarOrbt
            Else
               frmSbase.Hide
               Stat(6) = -1
               If Stat(14) <> 0 Then
                  Unload frmMakeShip
                  Stat(14) = 0
               End If
            End If
         End If
      End If
      If Stat(6) = 1 Then
         If giGa1146(giGa111A) > 0 Then
            XBaseShowF
            XShowBas
            XStarOrbt
         End If
      End If
      Stat(4) = 1
      frmPTrans.cmdGrab = True
      frmPTrans.Show 1
      WShowShip
      ShowOrbitLs
   End If
   If iVa2 > 0 Then
      Ans = -1 * iVa2
      frmSTrans.cmdGrab = True
      frmSTrans.Show 1
      WShowShip
      ShowOrbitLs
   End If
End Sub

Sub cmdChart_Click ()


   On Error GoTo L_6f4
   If Stat(7) <> 1 Then
      Sig 4
      Stat(7) = 1
      Ans = 777
      frmChart.Show
      frmChartPan.Show
      DoEvents
   End If
   Ans = giGa1118
   NumV = 1
   frmChartPan.cmdFindRefresh = True
   Exit Sub

L_6f4:
   LoadLocaleC
Resume Next
End Sub

Sub cmdClose_Click ()

   If giGa10EC(giGa1118) > 0 Then
      ErrGhost giGa10EC(giGa1118)
      UpdSbaseDat2 (giGa1118)
   End If
   frmShip.Hide
   Stat(5) = -1
   If Stat(10) <> 0 Then
      Unload frmWayPoint
      Stat(10) = 0
   End If
   If Stat(11) <> 0 Then
      Unload frmTask
      Stat(11) = 0
   End If
   If WindowState = 0 Then
      Px(5) = frmShip.Left
      Py(5) = frmShip.Top
      glGa1248(5) = frmShip.Width
      glGa125E(5) = frmShip.Height
   End If
   giGa1274(5) = WindowState
   If Stat(7) = 1 Then gi1D92 = 1
End Sub

Sub cmdD_Click ()
   iVa1 = 0
   For iVa2 = 1 To 500
      If guDA4.XPosn = giGa104C(iVa2) Then
         If guDA4.YPosn = giGa1062(iVa2) Then
            If gi10EA = giGa1078(iVa2) Then
               If giGa1102(iVa2) > 0 Then
                  iVa1 = iVa2
               End If
            End If
         End If
      End If
   Next iVa2
   If iVa1 > 0 Then
      Stat(12) = 1
      frmMDetect.Show
      Ans = iVa1
      frmMDetect.cmdRefresh = True
   End If
End Sub

Sub cmdE_Click ()
   frmPEnemy.Show 1
   Unload frmPEnemy
   lblEnemy.Caption = Tribe(guDA4.Enemy, 3)
   ErrGhost giGa10EC(giGa1118)
   UpdSbaseDat2 giGa1118
   If Stat(24) = 1 Then frmFleet.cmdFill = True
End Sub

Sub cmdF_Click ()
   frmFcode.Tag = "ShipX"
   MsgTxt = guDA4.FCode
   Ans = 0
   frmFcode.Show 1
   lblFcode.Caption = guDA4.FCode
   ErrGhost giGa10EC(giGa1118)
   UpdSbaseDat2 giGa1118
   If Stat(7) = 1 Then
      gi1D92 = 1
   End If
   If Stat(24) = 1 Then frmFleet.cmdFill = True
End Sub

Sub cmdFact_Click ()
   iVa1 = 0
   For iVa2 = 1 To 500
      If guDA4.XPosn = giGa104C(iVa2) Then
         If guDA4.YPosn = giGa1062(iVa2) Then
            If giGa1078(iVa2) = gi10EA Then
               iVa1 = iVa2
               Exit For
            End If
         End If
      End If
   Next iVa2
   If iVa1 > 0 Then
      If giGa1078(iVa1) = gi10EA Then
         If giGa111A > 0 Then
            XLoadBaseD giGa1102(giGa111A)
            UpdPlanData2 giGa111A
            If giGa1146(giGa111A) > 0 Then
               gsG1B02 = " Blue 6"
               WarnBase giGa1146(giGa111A)
            End If
         End If
         giGa111A = iVa1
         ReadShipDt giGa1102(giGa111A)
         PrefDumpData giGa111A
         If giGa1146(giGa111A) > 0 Then PrepRace giGa1146(giGa111A)
         If Stat(1) = 1 Then LoadPlanFrm
         If Stat(6) = 1 Then XBaseShowF
         frmBuild.cmdRefresh = True
         Stat(2) = 1
         frmBuild.Show 1
         If Stat(1) = 1 Then LoadPlanFrm
         If Stat(6) = 1 Then XBaseShowF
         Stat(2) = 0
      End If
   End If
End Sub

Sub cmdFind_Click ()
   Sig 2
   frmFind.Show
   Stat(15) = 1
End Sub

Sub cmdHelp_Click ()
   DoHp Starships
End Sub

Sub cmdInfo_Click ()
   frmINFO.Show
   frmINFO.cmdGrab = True
End Sub

Sub cmdJettison_Click ()
   Sig 2
   frmJettison.Show 1
   WShowShip
   ShowOrbitLs
End Sub

Sub cmdL_Click ()
   iVa1 = guDA4.XPosn
   iVa2 = guDA4.YPosn
   ItemShipWt iVa1, iVa2, 2, 0, iVa3, iVa4
   If iVa3 > 1 Then
      frmPickShip.Tag = "vscanslX"
      frmPickShip.Show 1
   Else
      If iVa3 = 1 Then Ans = iVa4
   End If
   If Ans > 0 Then
      If Stat(8) = 1 Then
         frmVScan.cmdRefresh = True
      Else
         frmVScan.Show
         Stat(8) = 1
      End If
   End If
End Sub

Sub cmdLock_Click ()

   If Cx > 700 And Cx < 3300 Then
      If Cy > 700 And Cy < 3300 Then
         Sig 4
         guDA4.XDis = Cx - guDA4.XPosn
         guDA4.YDis = Cy - guDA4.YPosn
         WDrawSh
         picmap.Refresh
         ShowOrbitLs
         If Stat(10) = 1 Then
            Ans = Obj
            frmWayPoint.cmdUpdateScroll.Value = True
         End If
         If Stat(7) = 1 Then
            If frmChartPan.chkWayPoint.Value = True Then
               gi1D92 = 1
            End If
         End If
         giG134E(giGa1118) = guDA4.XDis
         giG1364(giGa1118) = guDA4.YDis
      End If
   End If
End Sub

Sub cmdLongWP_Click ()
   frmWayPoint.Show
   Stat(10) = 1
   frmWayPoint.optMain.Value = True
   MapPickPt 1
   For iVa1 = 1 To 6
      If guF72.Used(iVa1) = 1 Then
         frmWayPoint.optAW(iVa1).ForeColor = QBColor(10)
      Else
         frmWayPoint.optAW(iVa1).ForeColor = QBColor(12)
      End If
   Next iVa1
   frmWayPoint.panAUX.Enabled = False
End Sub

Sub cmdM_Click ()
    Dim lVa1 As Long
    Dim lVa2 As Long
    Dim u11A As Long




















   frmMIssion.Show 1
   iVa1 = Ans
   iVa2 = NumV
   iVa3 = W2
   If iVa1 > 0 Then guDA4.Mission = iVa1
   If iVa1 <> 8 Then guDA4.Intercp = 0
   If iVa1 <> 7 Then guDA4.Tow = 0
   If iVa1 = 7 Then
      Ans = giGa1118
      frmPickShip.Tag = "towX"
      frmPickShip.Show 1
      iVa4 = Ans
      guDA4.Tow = 0
      If iVa4 > 0 And iVa4 < 501 Then
         If iVa4 <> giGa1118 And giGa10BE(iVa4) > 0 Then
            If giGa1092(iVa4) = giGa1092(giGa1118) Then
               If giGa10A8(iVa4) = giGa10A8(giGa1118) Then
                  guDA4.Tow = iVa4
               Else
                  MsgTxt = "Ship ID#" + Str(iVa4) + " is not in the area"
                  frmWarning.Show 1
               End If
            Else
               MsgTxt = "Ship ID#" + Str(iVa4) + " is not in the area"
               frmWarning.Show 1
            End If
         End If
      End If
      If guDA4.Tow = 0 Then guDA4.Mission = 0
   End If
   If iVa1 = 8 Then
      MsgTxt = "Enter Ship ID to Intercept"
      frmGetInt.Show 1
      iVa4 = NumV
      guDA4.Intercp = 0
      If iVa4 > 0 And iVa4 < 501 Then
         If iVa4 <> giGa1118 And giGa10BE(iVa4) > 0 Then
            lVa1 = giGa1092(iVa4)
            lVa1 = lVa1 - giGa1092(giGa1118)
            lVa2 = giGa10A8(iVa4)
            lVa2 = lVa2 - giGa10A8(giGa1118)
               guDA4.Intercp = iVa4
            guDA4.XDis = lVa1
            guDA4.YDis = lVa2
            giG134E(giGa1118) = guDA4.XDis
            giG1364(giGa1118) = guDA4.YDis
            If Stat(7) = 1 Then
               If frmChartPan.chkWayPoint.Value = True Then
                  gi1D92 = 1
               End If
            End If
            WDrawSh
         End If
      End If
      If guDA4.Intercp = 0 Then guDA4.Mission = 0
   End If
   If iVa1 > 19 Then
      guDA4.Mission = iVa1
      guDA4.Intercp = iVa2
      guDA4.Tow = iVa3
   End If
   frmShip.lblMission.Caption = ShpMs(guDA4.Mission)
   ShowOrbitLs
   ErrGhost giGa10EC(giGa1118)
   UpdSbaseDat2 giGa1118
   If Stat(24) = 1 Then frmFleet.cmdFill = True
End Sub

Sub cmdN_Click ()
   MsgTxt = "Enter the new ship name for this vessel:"
   Ans = 20
   DefText = guDA4.Nm
   frmGetStr.Show 1
   guDA4.Nm = MsgTxt
   lblName.Caption = guDA4.Nm
   If giGa10EC(giGa1118) > 0 Then
      ErrGhost giGa10EC(giGa1118)
      UpdSbaseDat2 giGa1118
   End If
   If frmFind.Visible = True Then
      frmFind.cmdShipLoad = True
   End If
End Sub

Sub cmdNorm_Click ()
   frmShip.WindowState = 0
   mVar1A = 1
   Width = 7170
   Height = 6330
   mVar1A = 0
   cmdResize_Click
End Sub

Sub cmdNote_Click ()
   If Stat(13) = 1 Then frmNoteS.cmdSave = True
   frmNoteS.cmdLoad = True
   frmNoteS.SetFocus
End Sub

Sub cmdP_Click ()


   iVa1 = 0
   For iVa2 = 1 To 500
      If giGa104C(iVa2) = guDA4.XPosn Then
         If giGa1062(iVa2) = guDA4.YPosn Then iVa1 = iVa2
      End If
   Next iVa2
   If iVa1 > 0 Then
      If Stat(6) = 1 And giGa1146(iVa1) = 0 Then
         frmSbase.cmdClose = True
      End If
      If giGa111A > 0 Then
         XLoadBaseD giGa1102(giGa111A)
         UpdPlanData2 giGa111A
         If giGa1146(giGa111A) > 0 Then
            gsG1B02 = " Blue 7"
            WarnBase giGa1146(giGa111A)
         End If
      End If
      If Stat(1) <> 1 Then
         Stat(1) = 1
         frmPlanet.Show
      End If
      giGa111A = iVa1
      ReadShipDt giGa1102(giGa111A)
      PrefDumpData giGa111A
      If giGa1146(giGa111A) > 0 Then PrepRace giGa1146(giGa111A)
      If Stat(1) <> 1 Then
         Stat(1) = 1
         frmPlanet.Show
      End If
      LoadPlanFrm
      DrawPlanM
      FindOrbitP
      frmPlanet.vsbPlanet.Tag = "noloopX"
      frmPlanet.vsbPlanet.Value = giGa111A
      frmPlanet.vsbPlanet.Tag = ""
      If giGa1146(giGa111A) > 0 Then
         If Stat(6) = 1 Then
            XBaseShowF
            XShowBas
            XStarOrbt
         Else
            Stat(6) = -1
            If Stat(14) <> 0 Then
               Unload frmMakeShip
               Stat(14) = 0
            End If
         End If
      End If
      frmPlanet.SetFocus
   End If
End Sub

Sub cmdS_Click ()


   If Stat(10) = 1 Then
      Ans = Obj
      frmWayPoint.cmdUpdateScroll.Value = True
   End If
   iVa1 = giGa1092(giGa1118)
   iVa2 = giGa10A8(giGa1118)
   ItemShipWt iVa1, iVa2, 1, 0, iVa3, iVa4
   If iVa3 > 1 Then
      iVa5 = giGa1118
      Ans = giGa1118
      frmPickShip.Tag = "xjump2X"
      frmPickShip.Show 1
      iVa6 = Ans
      If NumV = 7000 Then
         NumV = 0
         Ans = iVa5
         If Stat(24) = 1 Then frmFleet.cmdFill = True
         frmFleet.Show
         Exit Sub
      End If
   Else
      If iVa3 = 1 Then iVa6 = iVa4
   End If
   If iVa6 > 0 And iVa6 <> giGa1118 Then
      ErrGhost giGa10EC(giGa1118)
      UpdSbaseDat2 giGa1118
      If giGa10EC(giGa1118) > 0 Then
         giGa1118 = iVa6
         WShowShip
         WDrawSh
         ShowOrbitLs
         giGa11FE = guDA4.XPosn
         giGa1200 = guDA4.YPosn
         If Stat(10) = 1 Then
            frmWayPoint.cmdUpdateScroll.Value = True
            Obj = 0
            MapPickPt 1
         End If
      End If
   End If
End Sub

Sub cmdSurvey_Click ()
   iVa1 = 0
   For iVa2 = 1 To 500
      If guDA4.XPosn = giGa104C(iVa2) Then
         If guDA4.YPosn = giGa1062(iVa2) Then
           iVa1 = iVa2
           Exit For
         End If
      End If
   Next iVa2
   If iVa1 > 0 Then
      If giGa1102(iVa1) > 0 Then
         If giGa111A > 0 Then
            XLoadBaseD giGa1102(giGa111A)
            UpdPlanData2 giGa111A
            If giGa1146(giGa111A) > 0 Then
               gsG1B02 = " Blue 8"
               WarnBase giGa1146(giGa111A)
            End If
         End If
         giGa111A = iVa1
         ReadShipDt giGa1102(giGa111A)
         PrefDumpData giGa111A
         If giGa1146(giGa111A) > 0 Then PrepRace giGa1146(giGa111A)
         If Stat(1) = 1 Then
            frmPlanet.Hide
            Stat(1) = -1
         End If
         frmSurvey.Show
         frmSurvey.Spin1.Visible = False
         Stat(9) = 1
         frmSurvey.cmdRefresh = True
         Stat(9) = 1
      End If
   End If
End Sub

Sub cmdT_Click ()




   iVa1 = giGa1092(giGa1118)
   iVa2 = giGa10A8(giGa1118)
   ItemShipWt iVa1, iVa2, 2, 0, iVa3, iVa4
   If iVa3 > 1 Then
      frmPickShip.Tag = "StransX"
      frmPickShip.Show 1
   Else
      If iVa3 = 1 Then
         Ans = iVa4
         If giGa10BE(Ans) = gi10EA Then
            ReadUnitRec giGa10EC(Ans)
            sTe1$ = guGaE12.Nm
         Else
            iVa5 = 0
            For iVa6 = 1 To giGa11DE
               If guGaF50(iVa6).ID = Ans Then
                  sTe1$ = guGaF50(iVa6).Nm + " [" + Str(Ans) + " ]"
                  iVa5 = iVa6
               End If
            Next iVa6
            If iVa5 = 0 Then
               sTe1$ = Trim$(Tribe(giGa10BE(Ans), 1)) + " [" + Str(Ans) + " ]"
            End If
         End If
         MsgTxt = sTe1$
      End If
   End If
   If Ans > 0 Then
      frmSTrans.cmdGrab = True
      frmSTrans.Show 1
      WShowShip
      ShowOrbitLs
   End If
End Sub

Sub cmdUFO_Click ()
    Dim lVa4 As Long
    Dim lVa2 As Long
    Dim lVa3 As Long
    Dim lVa1 As Long
   iVa1 = 135
   iVa2 = 115
   If giGa11E4 = 0 Then
      iVa3 = guDA4.XPosn + guDA4.XDis
      iVa4 = guDA4.YPosn + guDA4.YDis
      iVa5 = 0
      lVa1 = 10000
      For iVa6 = 1 To ObjN
         If Objs(iVa6).ObjTyp > 0 Then
            lVa2 = iVa3
            lVa2 = lVa2 - Objs(iVa6).X
            lVa3 = iVa4
            lVa3 = lVa3 - Objs(iVa6).Y
            lVa4 = lVa2 ^ 2 + lVa3 ^ 2
            If lVa4 < lVa1 Then
               iVa5 = iVa6
               lVa1 = lVa4
            End If
         End If
      Next iVa6
      If iVa5 > 0 Then
         guDA4.XDis = Objs(iVa5).X - guDA4.XPosn
         guDA4.YDis = Objs(iVa5).Y - guDA4.YPosn
         WDrawSh
         ShowOrbitLs
         If Stat(10) = 1 Then
            Ans = Obj
            frmWayPoint.cmdUpdateScroll.Value = True
         End If
         giG134E(giGa1118) = guDA4.XDis
         giG1364(giGa1118) = guDA4.YDis
         Sig 3
      Else
         Sig 4
      End If
   End If
End Sub

Sub cmdV_Click ()
   iVa1 = guDA4.XDis + guDA4.XPosn
   iVa2 = guDA4.YDis + guDA4.YPosn
   ItemShipWt iVa1, iVa2, 2, 1, iVa3, iVa4
   If iVa3 > 1 Then
      frmPickShip.Tag = "vscansX"
      frmPickShip.Show 1
   Else
      If iVa3 = 1 Then Ans = iVa4
   End If
   If Ans > 0 Then
      If Stat(8) <> 1 Then
         frmVScan.Show
         Stat(8) = 1
         frmVScan.cmdRefresh = True
      Else
         frmVScan.cmdRefresh = True
      End If
   End If
   DoEvents
   Sig 14
End Sub

Sub cmdWarp_Click ()
   frmWarp.Show 1
   guDA4.Warp = Ans
   ShowOrbitLs
   ErrGhost giGa10EC(giGa1118)
   UpdSbaseDat2 giGa1118
   If Stat(8) = 1 Then
      frmVScan.cmdCheck = True
      frmShip.Show
   End If
   If Stat(24) = 1 Then frmFleet.cmdFill = True
End Sub

Sub cmdX_Click ()
   giGa11E4 = 1
   cmdX.Enabled = False
   MapSetWp 0, 0, 0
End Sub

Sub cmdXY_Click ()
   If giGa11E6 = 1 Then
      giGa11E6 = 0
      Shape1.FillColor = QBColor(12)
   Else
      giGa11E6 = 1
      Shape1.FillColor = QBColor(10)
   End If
   ShowOrbitLs
End Sub

Sub Form_Activate ()





   If giG1B06 = False Then
      panShip.Visible = True
   Else
      panShip.Visible = False
   End If
   FormActive = 1
End Sub

Sub Form_Deactivate ()
  panShip.Visible = False
  If WindowState = 0 Then
     Px(5) = frmShip.Left
     Py(5) = frmShip.Top
     glGa1248(5) = frmShip.Width
     glGa125E(5) = frmShip.Height
  End If
  giGa1274(5) = WindowState
End Sub

Sub Form_KeyDown (KeyCode As Integer, Shift As Integer)




   If KeyCode = KEY_PAGEUP Then
      iVa2 = giGa1118 + 1
      iVa3 = 0
      iVa4 = 0
      While iVa4 = 0 And iVa3 < 500
         If iVa2 > 500 Then iVa2 = 1
         If giGa10EC(iVa2) > 0 Then iVa4 = iVa2
         iVa3 = iVa3 + 1
         iVa2 = iVa2 + 1
      Wend
      If iVa4 <> giGa1118 Then UpdMainDisp iVa4
   End If
   If KeyCode = KEY_PAGEDOWN Then
      iVa2 = giGa1118 - 1
      iVa3 = 0
      iVa4 = 0
      While iVa4 = 0 And iVa3 < 500
         If iVa2 < 1 Then iVa2 = 500
         If giGa10EC(iVa2) > 0 Then iVa4 = iVa2
         iVa3 = iVa3 + 1
         iVa2 = iVa2 - 1
      Wend
      If iVa4 <> giGa1118 Then UpdMainDisp iVa4
   End If
   If KeyCode = &H24 Then
     If frmRace.Visible = True Then frmRace.SetFocus
     If frmbutbar.Visible = True Then frmbutbar.SetFocus
   End If
   If KeyCode = &H1B Then
      cmdClose = True
   End If
End Sub

Sub Form_KeyPress (KeyAscii As Integer)

   sTe1$ = LCase(Chr$(KeyAscii))
   Select Case sTe1$
      Case "n"
         cmdN = True
      Case "d"
         If cmdD.Enabled = True Then cmdD = True
      Case "v"
         If cmdV.Enabled = True Then cmdV = True
      Case "l"
         If cmdL.Enabled = True Then cmdL = True
      Case "x"
         If cmdX.Enabled = True Then cmdX = True
      Case "t"
         If cmdT.Enabled = True Then cmdT = True
      Case "c"
         If cmdC.Enabled = True Then cmdC = True
      Case "j"
         If cmdJettison.Enabled = True Then cmdJettison = True
      Case "e"
         cmdE = True
      Case "m"
         cmdM = True
      Case "f"
         cmdF = True
      Case "w"
         cmdWarp = True
      Case "y"
         cmdXY = True
      Case "'"
         If Stat(13) = 1 Then frmNoteS.cmdSave = True
         frmNoteS.cmdLoad = True
         frmNoteS.SetFocus
      Case "g"
         cmdClose = True
      Case "h", "?"
         cmdHelp = True
      Case "z"
         cmdChart = True
      Case "o"
         cmdLongWP = True
      Case "u"
         cmdUFO = True
      Case "a"
         cmdNorm = True
      Case "s"
         If cmdS.Visible = True Then cmdS = True
      Case "b"
         If cmdB.Visible = True Then cmdB = True
      Case "p"
         If cmdP.Visible = True Then cmdP = True
      Case "i"
         cmdLock = True
      Case "k"
         If cmdFact.Visible = True Then cmdFact = True
      Case "r", "*"
         cmdFind = True
      Case "q"
         If cmdSurvey.Visible = True Then cmdSurvey = True
      Case "+"
         iVa2 = giGa1118 + 1
         iVa3 = 0
         iVa4 = 0
         While iVa4 = 0 And iVa3 < 500
            If iVa2 > 500 Then iVa2 = 1
            If giGa10EC(iVa2) > 0 Then iVa4 = iVa2
            iVa3 = iVa3 + 1
            iVa2 = iVa2 + 1
         Wend
         If iVa4 <> giGa1118 Then UpdMainDisp iVa4
      Case "-"
         iVa2 = giGa1118 - 1
         iVa3 = 0
         iVa4 = 0
         While iVa4 = 0 And iVa3 < 500
            If iVa2 < 1 Then iVa2 = 500
            If giGa10EC(iVa2) > 0 Then iVa4 = iVa2
            iVa3 = iVa3 + 1
            iVa2 = iVa2 - 1
         Wend
         If iVa4 <> giGa1118 Then UpdMainDisp iVa4
   End Select
End Sub

Sub Form_Load ()

   cmdN.Tag = "Change ship name"
   spnShip.Tag = "Next / prev ship"
   cmdS.Tag = "Go to another ship at this position"
   cmdB.Tag = "Go to starbase"
   cmdP.Tag = "Go to planet surface"
   cmdD.Tag = "Detect minerals on the surface and in the ground"
   cmdV.Tag = "Visual scan of ship at current waypoint"
   cmdL.Tag = "Visual scan of ship at this position in space"
   cmdX.Tag = "Go to another ship in the waypoint map window"
   cmdT.Tag = "Transfer cargo to a ship at the position in space"
   cmdInfo.Tag = "Info On Current Cargo Transfer"
   cmdJettison.Tag = "Jettison cargo into space"
   cmdE.Tag = "Set primary enemy"
   cmdM.Tag = "Set current ship mission"
   cmdF.Tag = "Set friendly code"
   cmdLongWP.Tag = "Auto waypoints and tasks"
   cmdFact.Tag = "Build mines, factories and defense"
   cmdSurvey.Tag = "Mineral and mining survey"
   cmdChart.Tag = "Show this ship on starcharts"
   cmdLock.Tag = "Lock the waypoint to the current object selected in main starchart"
   cmdFind.Tag = "Find object"
   cmdUFO.Tag = "Lock waypoint to nearest ufo object"
   cmdHelp.Tag = "Help"
   cmdWarp.Tag = "Warpspeed setting"
   cmdXY.Tag = "(x,y) or names switch"
   cmdNorm.Tag = "Adjust window size to default size"
   WindowState = giGa1274(5)
   If WindowState = 0 Then
      frmShip.Move Px(5), Py(5)
      If glGa1248(5) > 100 Then
         iVa1 = 0
         If Height <> glGa125E(5) Then iVa1 = 1
         If Width <> glGa1248(5) Then iVa1 = 1
         mVar1A = 1
         frmShip.Height = glGa125E(5)
         frmShip.Width = glGa1248(5)
         mVar1A = 0
         If iVa1 = 1 Then cmdResize_Click
      Else
         frmShip.cmdNorm = True
      End If
   End If
   Stat(5) = 1
   WRefreshShipF "X", 3
   If giG16DE = False Then
      VSElastic1.BackColor = &H404040&
      If giGa1118 > 0 Then Shape2.Visible = False
   Else
      VSElastic1.BackColor = 0
      Shape2.Visible = True
   End If
   If Ans = -999 Then Exit Sub
   cmdResize = True
End Sub

Sub Form_Resize ()




   If mVar1A = 0 Then cmdResize = True
End Sub

Sub Form_Unload (Cancel As Integer)
    If giGa1118 > 0 Then
       If giGa10EC(giGa1118) > 0 Then
          ErrGhost giGa10EC(giGa1118)
          UpdSbaseDat2 giGa1118
       End If
    End If
    Stat(5) = 0
    If Stat(10) <> 0 Then
       Unload frmWayPoint
       Stat(10) = 0
    End If
    If Stat(11) <> 0 Then
       Unload frmTask
       Stat(11) = 0
    End If
    If WindowState = 0 Then
      Px(5) = frmShip.Left
      Py(5) = frmShip.Top
      glGa1248(5) = frmShip.Width
      glGa125E(5) = frmShip.Height
    End If
    giGa1274(5) = WindowState
End Sub

Sub lblClass_Click ()
   If Len(Dir$(gsGa11F2 + "vship.exe")) > 0 Then
      sTe1$ = gsGa11F2 + "vship " + Str$(guDA4.Hull)
      iVa1 = Shell(sTe1$, 1)
   End If
End Sub

Sub panCargo_Click ()
   ledEleD.Visible = False
   ledEleS.Visible = False
   ledEleC.Visible = False
   ledEleT.Visible = False
   ledEleM.Visible = False
   ledFish.Visible = False
End Sub

Sub picmap_KeyDown (KeyCode As Integer, Shift As Integer)
    Static mVar3A8 As Integer




   If mVar3A8 = 1 Then Exit Sub
   mVar3A8 = 1
   Select Case KeyCode
      Case &H25
         iVa2 = -1
      Case &H26
         iVa3 = 1
      Case &H27
         iVa2 = 1
      Case &H28
         iVa3 = -1
   End Select
   iVa4 = 1
   If Shift = 1 Then iVa4 = 10
   If giGa11E4 = 0 Then
      If Abs(guDA4.XDis) < 1000 And Abs(guDA4.YDis) < 1000 Then
         guDA4.XDis = guDA4.XDis + iVa2 * iVa4
         guDA4.YDis = guDA4.YDis + iVa3 * iVa4
      End If
      If (iVa2 <> 0) Or (iVa3 <> 0) Then
         giG134E(giGa1118) = guDA4.XDis
         giG1364(giGa1118) = guDA4.YDis
         WDrawSh
         ShowOrbitLs
         If Stat(10) = 1 Then
            Ans = Obj
            frmWayPoint.cmdUpdateScroll.Value = True
         End If
         If giGa11E4 = 1 Then MapSetWp 4, iVa2, iVa3
         If Stat(7) = 1 Then
            If frmChartPan.chkWayPoint.Value = True Then
               gi1D92 = 1
            End If
         End If
         DoEvents
      End If
      ErrGhost giGa10EC(giGa1118)
      UpdSbaseDat2 giGa1118
      If Stat(24) = 1 Then frmFleet.cmdFill = True
      If Stat(8) = 1 Then
         frmVScan.cmdCheck = True
         frmShip.Show
      End If
   End If
   mVar3A8 = 0
End Sub

Sub picmap_MouseDown (Button As Integer, Shift As Integer, X As Single, Y As Single)



   iVa1 = frmShip.picmap.ScaleWidth / 2
   iVa2 = frmShip.picmap.ScaleHeight / 2
   iVa4 = 1 And Button
   iVa5 = 2 And Button
   iVa6 = 4 And Button
   iV7 = Int(X)
   iV8 = Int(Y)
   If Shift = 1 Then
      iVa6 = 4
      iVa4 = 0
      iVa5 = 0
   End If
   If giGa11E4 = 0 Then
      If iVa4 = 1 Then
         guDA4.XDis = iV7 - iVa1
         guDA4.YDis = iVa2 - iV8
         giGa11E2 = 1
         WDrawSh
         ShowOrbitLs
         picmap.Refresh
         If Stat(10) = 1 Then
            Ans = Obj
            frmWayPoint.cmdUpdateScroll.Value = True
         End If
         If Stat(7) = 1 Then
            If frmChartPan.chkWayPoint.Value = True Then
               gi1D92 = 1
            End If
         End If
      End If
      If iVa5 = 2 Then
         guDA4.XDis = iV7 - iVa1
         guDA4.YDis = iVa2 - iV8
         giGa11E2 = 2
         WDrawSh
         ShowOrbitLs
         picmap.Refresh
         If Stat(10) = 1 Then
            Ans = Obj
            frmWayPoint.cmdUpdateScroll.Value = True
         End If
         If Stat(7) = 1 Then
            If frmChartPan.chkWayPoint.Value = True Then
               gi1D92 = 1
            End If
         End If
      End If
      If iVa6 = 4 Then
         guDA4.XDis = iV7 - iVa1
         guDA4.YDis = iVa2 - iV8
         WDrawSh
         ShowOrbitLs
         picmap.Refresh
         If Stat(10) = 1 Then
            Ans = Obj
            frmWayPoint.cmdUpdateScroll.Value = True
         End If
         If Stat(7) = 1 Then
            If frmChartPan.chkWayPoint.Value = True Then
               gi1D92 = 1
            End If
         End If
      End If
      giG134E(giGa1118) = guDA4.XDis
      giG1364(giGa1118) = guDA4.YDis
      If Stat(7) = 1 Then
         If frmChartPan.chkWayPoint.Value = True Then
            gi1D92 = 1
         End If
      End If
      ErrGhost giGa10EC(giGa1118)
      UpdSbaseDat2 giGa1118
      If Stat(24) = 1 Then frmFleet.cmdFill = True
      If Stat(8) = 1 Then
         frmVScan.cmdCheck = True
         frmShip.SetFocus
      End If
   End If
   If giGa11E4 = 1 Then
      If iVa4 = 1 Then
         MapSetWp 1, iV7, iV8
      End If
      If iVa5 = 2 Then
         MapSetWp 2, iV7, iV8
      End If
      If iVa6 = 4 Then
         MapSetWp 4, iV7, iV8
      End If
   End If
End Sub

Sub spnShip_SpinDown ()
   iVa1 = giGa1118 - 1
   iVa2 = 0
   iVa3 = 0
   While iVa3 = 0 And iVa2 < 500
      If iVa1 < 1 Then iVa1 = 500
      If giGa10EC(iVa1) > 0 Then iVa3 = iVa1
      iVa2 = iVa2 + 1
      iVa1 = iVa1 - 1
   Wend
   If iVa3 <> giGa1118 Then UpdMainDisp iVa3
End Sub

Sub spnShip_SpinUp ()
   iVa1 = giGa1118 + 1
   iVa2 = 0
   iVa3 = 0
   While iVa3 = 0 And iVa2 < 500
      If iVa1 > 500 Then iVa1 = 1
      If giGa10EC(iVa1) > 0 Then iVa3 = iVa1
      iVa2 = iVa2 + 1
      iVa1 = iVa1 + 1
   Wend
   If iVa3 <> giGa1118 Then UpdMainDisp iVa3
End Sub

Sub VSElastic1_ResizeChildren ()
   imgShip.Width = panShip.Width
   imgShip.Height = panShip.Height
   If Ans <> -999 Then
      WDrawSh
      ShowOrbitLs
   End If
End Sub

Sub cmdResize_Click ()


   giG1D96 = 0
   If Height < glGa125E(5) Then giG1D96 = 1
   If Width < glGa1248(5) Then giG1D96 = 1
   VSElastic1.Visible = False
   fVa1! = frmShip.ScaleHeight
   fVa2! = frmShip.ScaleWidth
   fVa3! = fVa1! / 390
   fVa4! = fVa2! / 450
   fVa3! = Int(fVa3! * 4) / 4
   fVa4! = Int(fVa4! * 4) / 4
   If fVa3! < fVa4! Then
      fVa5! = fVa3!
   Else
      fVa5! = fVa4!
   End If
   fVa6! = giG16C8(2)
   fVa6! = fVa6! / 100
   fVa5! = fVa5! * fVa6!
   If fVa5! < .1 Then fVa5! = .1
   If giG1D98 = 1 Then
      If fVa5! < 1 Then fVa5! = 1
   End If
   fVa7! = fVa5! * 9.75
   fVa8! = fVa5! * 12
   fVa9! = fVa5! * 8.25
   fVa10! = fVa5! * 7
   For iVa1 = 0 To 20
      Label(iVa1).FontSize = fVa9!
   Next iVa1
   lblName.FontSize = fVa7!
   lblClass.FontSize = fVa10!
   lblID.FontSize = fVa9!
   lblEleD.FontSize = fVa9!
   lblEngines.FontSize = fVa9!
   lblWeapons.FontSize = fVa9!
   lblTubes.FontSize = fVa9!
   lblFish.FontSize = fVa9!
   lblDamage.FontSize = fVa9!
   lblCash.FontSize = fVa9!
   lblCrew.FontSize = fVa9!
   lblEleC.FontSize = fVa9!
   lblEleS.FontSize = fVa9!
   lblEleD.FontSize = fVa9!
   lblEleT.FontSize = fVa9!
   lblEleM.FontSize = fVa9!
   lblFcode.FontSize = fVa9!
   lblEnemy.FontSize = fVa9!
   lblMission.FontSize = fVa9!
   lblLocation.FontSize = fVa9!
   lblWaypoint.FontSize = fVa9!
   lblDistance.FontSize = fVa9!
   lblSpeed.FontSize = fVa9!
   lblETA.FontSize = fVa9!
   lblBurn.FontSize = fVa9!
   lblMass.FontSize = fVa9!
   lblTB.FontSize = fVa9!
   lblNTB.FontSize = fVa9!
   lblEleN.FontSize = fVa9!
   cmdXY.FontSize = fVa7!
   cmdWarp.FontSize = fVa7!
   cmdHelp.FontSize = fVa7!
   cmdUFO.FontSize = fVa9!
   cmdLongWP.FontSize = fVa9!
   cmdM.FontSize = fVa7!
   cmdF.FontSize = fVa7!
   cmdJettison.FontSize = fVa7!
   cmdE.FontSize = fVa7!
   cmdC.FontSize = fVa7!
   cmdT.FontSize = fVa7!
   cmdX.FontSize = fVa7!
   cmdV.FontSize = fVa7!
   cmdD.FontSize = fVa7!
   cmdN.FontSize = fVa7!
   panShip.FontSize = fVa7!
   panCargo.FontSize = fVa9!
   VSElastic1.Visible = True
   If Stat(7) = 1 And giG1D96 = 1 Then
      gi1D92 = 1
   End If
End Sub

' Sub UpdMainDisp - Upd Main Disp
Sub UpdMainDisp (pAr1 As Integer)
   If giGa1118 > 0 Then
      ErrGhost giGa10EC(giGa1118)
      UpdSbaseDat2 giGa1118
   End If
   If pAr1 > 0 Then
      giGa1118 = pAr1
      WShowShip
      WDrawSh
      ShowOrbitLs
      MapPickPt 1
   End If
   lblID.Refresh
   lblName.Refresh
   lblClass.Refresh
End Sub

