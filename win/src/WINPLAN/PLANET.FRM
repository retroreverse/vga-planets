VERSION 2.00
Begin Form frmPlanet 
   BackColor       =   &H00000000&
   Caption         =   "Planets"
   ClientHeight    =   5940
   ClientLeft      =   105
   ClientTop       =   345
   ClientWidth     =   6945
   ClipControls    =   0
   FontBold        =   -1
   FontItalic      =   0
   FontName        =   "Times New Roman"
   FontSize        =   8.25
   FontStrikethru  =   0
   FontUnderline   =   0
   Height          =   6345
   Icon            =   PLANET.FRX:0000
   KeyPreview      =   -1
   Left            =   45
   LinkTopic       =   "Planet"
   MinButton       =   0
   ScaleMode       =   3
   Top             =   0
   Width           =   7065
   Begin VideoSoftElastic VSElastic1 
      Align           =   5
      AutoSizeChildren =   7
      BackColor       =   &H00404040&
      BevelChildren   =   3
      BevelInner      =   0
      BevelOuterWidth =   0
      ConvInfo        =   PLANET.FRX:0302
      Height          =   5940
      IntBkg          =   &H00404040&
      Left            =   0
      TabIndex        =   44
      Top             =   0
      Width           =   6945
      Begin CommandButton cmdResize 
         Height          =   195
         Left            =   6585
         TabIndex        =   0
         Top             =   5565
         Visible         =   0
         Width           =   255
      End
      Begin SSPanel panPlanet 
         BackColor       =   &H00400000&
         Caption         =   "Accessing Pixel Matrix"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FFFFFF&
         Height          =   1380
         Left            =   1065
         TabIndex        =   1
         Top             =   360
         Width           =   1650
         Begin Image imgPlanet 
            Height          =   1335
            Left            =   0
            Stretch         =   -1
            Top             =   0
            Width           =   1815
         End
      End
      Begin Gauge Gauge1 
         BackColor       =   &H00E0E0E0&
         ForeColor       =   &H000000FF&
         Height          =   705
         InnerBottom     =   5
         InnerLeft       =   3
         InnerRight      =   5
         InnerTop        =   5
         Left            =   120
         Max             =   100
         NeedleWidth     =   1
         Picture         =   PLANET.FRX:0311
         Style           =   1
         TabIndex        =   2
         Top             =   720
         Value           =   50
         Width           =   255
      End
      Begin SSCommand cmdS 
         Height          =   465
         Left            =   2235
         Picture         =   PLANET.FRX:0315
         TabIndex        =   3
         Top             =   2850
         Width           =   480
      End
      Begin CommandButton cmdHelp 
         BackColor       =   &H00000000&
         Caption         =   "?"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   12
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   360
         Left            =   5280
         TabIndex        =   62
         Tag             =   "Help"
         Top             =   4800
         Width           =   375
      End
      Begin SSCommand cmdD 
         Height          =   360
         Left            =   4725
         Picture         =   PLANET.FRX:051F
         TabIndex        =   61
         Top             =   5100
         Width           =   540
      End
      Begin SSCommand cmdChart 
         Height          =   360
         Left            =   3645
         Picture         =   PLANET.FRX:064D
         TabIndex        =   60
         Top             =   5100
         Width           =   555
      End
      Begin SSCommand cmdB 
         Height          =   480
         Left            =   3060
         Picture         =   PLANET.FRX:0BB3
         TabIndex        =   59
         Top             =   5340
         Width           =   480
      End
      Begin SSCommand cmdBase 
         Height          =   495
         Left            =   2235
         Picture         =   PLANET.FRX:0DBD
         TabIndex        =   58
         Top             =   3360
         Width           =   480
      End
      Begin CommandButton cmdF 
         Caption         =   "&F"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   375
         Left            =   5895
         TabIndex        =   57
         Top             =   4350
         Width           =   375
      End
      Begin CommandButton cmdX 
         BackColor       =   &H00000000&
         Caption         =   "&X"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   13.5
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   360
         Left            =   2355
         TabIndex        =   56
         Tag             =   "Jump to another planet in the planet starchart"
         Top             =   1770
         Width           =   360
      End
      Begin SpinButton spnCTR 
         BackColor       =   &H00000000&
         Height          =   360
         Left            =   2595
         Top             =   5295
         Width           =   360
      End
      Begin SpinButton spnNTR 
         BackColor       =   &H00000000&
         Height          =   360
         Left            =   2595
         Top             =   4620
         Width           =   360
      End
      Begin CommandButton cmdV 
         BackColor       =   &H00000000&
         Caption         =   "&V"
         Enabled         =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   13.5
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   375
         Left            =   2355
         TabIndex        =   55
         Tag             =   "Visual scan of starship"
         Top             =   2115
         Width           =   360
      End
      Begin CommandButton cmdSBase 
         BackColor       =   &H00000000&
         Caption         =   "B&uild Starbase"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   375
         Left            =   3645
         TabIndex        =   54
         Top             =   5445
         Width           =   1620
      End
      Begin CommandButton cmdT 
         BackColor       =   &H00000000&
         Caption         =   "&T"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   13.5
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   375
         Left            =   2355
         TabIndex        =   53
         Tag             =   "Transfer cargo from planet to starship"
         Top             =   2475
         Width           =   360
      End
      Begin VScrollBar vsbPlanet 
         Height          =   1305
         Left            =   6375
         Max             =   0
         Min             =   501
         TabIndex        =   52
         Top             =   3915
         Value           =   20
         Width           =   360
      End
      Begin PictureBox PicMap 
         AutoRedraw      =   -1
         BackColor       =   &H00000000&
         FillColor       =   &H000000FF&
         ForeColor       =   &H000000FF&
         Height          =   3420
         Left            =   2880
         MousePointer    =   1
         ScaleMode       =   3
         TabIndex        =   51
         Top             =   0
         Width           =   4035
      End
      Begin SSCommand cmdNorm 
         Height          =   375
         Left            =   5295
         Picture         =   PLANET.FRX:0FC7
         TabIndex        =   50
         Top             =   5445
         Width           =   495
      End
      Begin SSCommand cmdClose 
         Height          =   480
         Left            =   5880
         Picture         =   PLANET.FRX:1131
         TabIndex        =   49
         Top             =   5340
         Width           =   840
      End
      Begin SSCommand cmdFind 
         Height          =   405
         Left            =   6315
         Picture         =   PLANET.FRX:133B
         TabIndex        =   48
         Top             =   3450
         Width           =   480
      End
      Begin SSCommand cmdSurvey 
         Height          =   360
         Left            =   4200
         Picture         =   PLANET.FRX:1545
         TabIndex        =   47
         Top             =   5100
         Width           =   540
      End
      Begin SSCommand cmdSellAll 
         Height          =   360
         Left            =   3060
         Picture         =   PLANET.FRX:16DF
         TabIndex        =   46
         Top             =   4980
         Width           =   480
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
         Left            =   5415
         TipAlignment    =   0
         Top             =   5220
         UseTag          =   -1
         Width           =   540
         XOffset         =   4
         YOffset         =   16
      End
      Begin CommandButton cmdUNDOSELL 
         Caption         =   "Undo Sell"
         Height          =   255
         Left            =   3525
         TabIndex        =   45
         Top             =   4860
         Visible         =   0
         Width           =   1200
      End
      Begin Label lblTemp 
         BackColor       =   &H00404040&
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H000000FF&
         Height          =   270
         Left            =   120
         TabIndex        =   4
         Top             =   1440
         Width           =   735
      End
      Begin Label lblMoney 
         BackColor       =   &H00808080&
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   12
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FF00&
         Height          =   255
         Left            =   4125
         TabIndex        =   5
         Top             =   4590
         Width           =   1080
      End
      Begin Label lblDist 
         BackColor       =   &H00808080&
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FF00&
         Height          =   240
         Left            =   4245
         TabIndex        =   6
         Top             =   3885
         Width           =   1890
      End
      Begin Label lblScan 
         BackColor       =   &H00808080&
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FF00&
         Height          =   255
         Left            =   3885
         TabIndex        =   7
         Top             =   3620
         Width           =   2250
      End
      Begin Label lblNHappy 
         BackColor       =   &H00808080&
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FF00&
         Height          =   240
         Left            =   1320
         TabIndex        =   8
         Top             =   4860
         Width           =   1440
      End
      Begin Label lblPop 
         BackColor       =   &H00808080&
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FF00&
         Height          =   240
         Left            =   1650
         TabIndex        =   9
         Top             =   5100
         Width           =   1425
      End
      Begin Label Labelvs 
         BackColor       =   &H00000000&
         BackStyle       =   0
         Caption         =   "Temp"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FFFFFF&
         Height          =   255
         Left            =   480
         TabIndex        =   10
         Top             =   840
         Width           =   495
      End
      Begin Shape Shape10 
         BorderColor     =   &H0000FF00&
         Height          =   15
         Left            =   0
         Top             =   1080
         Width           =   480
      End
      Begin Shape Shape2 
         BorderColor     =   &H00FFFFFF&
         Height          =   3450
         Left            =   2820
         Top             =   0
         Width           =   4155
      End
      Begin Image cmdNote 
         Height          =   480
         Left            =   5790
         Picture         =   PLANET.FRX:1831
         Top             =   4755
         Width           =   480
      End
      Begin Label lblFcode 
         BackColor       =   &H00800000&
         BorderStyle     =   1
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FFFF&
         Height          =   255
         Left            =   4845
         TabIndex        =   11
         Top             =   4350
         Width           =   840
      End
      Begin Label lblHappy 
         BackColor       =   &H00808080&
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FF00&
         Height          =   255
         Left            =   1320
         TabIndex        =   12
         Top             =   5570
         Width           =   1425
      End
      Begin Label lblTaxRate 
         BackColor       =   &H00808080&
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FFFF&
         Height          =   240
         Left            =   1650
         TabIndex        =   13
         Top             =   5350
         Width           =   840
      End
      Begin Label lblNTaxRate 
         BackColor       =   &H00808080&
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FFFF&
         Height          =   255
         Left            =   1650
         TabIndex        =   14
         Top             =   4620
         Width           =   840
      End
      Begin Label lblNPop 
         BackColor       =   &H00808080&
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FF00&
         Height          =   255
         Left            =   1320
         TabIndex        =   15
         Top             =   4400
         Width           =   1425
      End
      Begin Label lblNGov 
         BackColor       =   &H00808080&
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FF00&
         Height          =   240
         Left            =   1290
         TabIndex        =   16
         Top             =   4125
         Width           =   1665
      End
      Begin Label lblNRace 
         BackColor       =   &H00808080&
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FF00&
         Height          =   255
         Left            =   1290
         TabIndex        =   17
         Top             =   3885
         Width           =   1665
      End
      Begin Label lblEleS 
         BackColor       =   &H00808080&
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   12
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FF00&
         Height          =   255
         Left            =   1410
         TabIndex        =   18
         Top             =   3555
         Width           =   840
      End
      Begin Label lblEleM 
         BackColor       =   &H00808080&
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   12
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FF00&
         Height          =   255
         Left            =   1410
         TabIndex        =   19
         Top             =   3165
         Width           =   840
      End
      Begin Label lblEleD 
         BackColor       =   &H00808080&
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   12
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FF00&
         Height          =   240
         Left            =   1410
         TabIndex        =   20
         Top             =   2715
         Width           =   840
      End
      Begin Label lblEleT 
         BackColor       =   &H00808080&
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   12
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FF00&
         Height          =   240
         Left            =   1410
         TabIndex        =   21
         Top             =   2940
         Width           =   840
      End
      Begin Label lblEleN 
         BackColor       =   &H00808080&
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   12
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FF00&
         Height          =   255
         Left            =   1410
         TabIndex        =   22
         Top             =   2475
         Width           =   840
      End
      Begin Label lblDefense 
         BackColor       =   &H00808080&
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   12
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FF00&
         Height          =   195
         Left            =   1410
         TabIndex        =   23
         Top             =   2235
         Width           =   840
      End
      Begin Label lblFactories 
         BackColor       =   &H00808080&
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   12
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FF00&
         Height          =   255
         Left            =   1410
         TabIndex        =   24
         Top             =   1995
         Width           =   840
      End
      Begin Label lblMines 
         BackColor       =   &H00808080&
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   12
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FF00&
         Height          =   240
         Left            =   1410
         TabIndex        =   25
         Top             =   1770
         Width           =   840
      End
      Begin Label lblID 
         BackColor       =   &H00808080&
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   12
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FFFF&
         Height          =   255
         Left            =   120
         TabIndex        =   26
         Top             =   360
         Width           =   720
      End
      Begin Label lblName 
         BackColor       =   &H00808080&
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FFFF&
         Height          =   255
         Left            =   120
         TabIndex        =   27
         Top             =   120
         Width           =   2595
      End
      Begin Shape Shape1 
         BorderColor     =   &H00FFFFFF&
         Height          =   720
         Left            =   3060
         Top             =   3525
         Width           =   3210
      End
      Begin Label Label 
         BackColor       =   &H00808080&
         BackStyle       =   0
         Caption         =   "Funds"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   12
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FFFFFF&
         Height          =   255
         Index           =   9
         Left            =   3180
         TabIndex        =   28
         Top             =   4590
         Width           =   855
      End
      Begin Label Label 
         BackColor       =   &H00808080&
         BackStyle       =   0
         Caption         =   "Friendly Code"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   12
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FFFFFF&
         Height          =   255
         Index           =   8
         Left            =   3180
         TabIndex        =   29
         Top             =   4300
         Width           =   1560
      End
      Begin Label Label 
         BackColor       =   &H00808080&
         BackStyle       =   0
         Caption         =   "Distance"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   12
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FFFFFF&
         Height          =   255
         Index           =   10
         Left            =   3180
         TabIndex        =   30
         Top             =   3885
         Width           =   975
      End
      Begin Label Label 
         BackColor       =   &H00808080&
         BackStyle       =   0
         Caption         =   "Scan"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   12
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FFFFFF&
         Height          =   255
         Index           =   11
         Left            =   3180
         TabIndex        =   31
         Top             =   3620
         Width           =   615
      End
      Begin Label Labels 
         BackColor       =   &H00808080&
         BackStyle       =   0
         Caption         =   "Colonists Are"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FFFFFF&
         Height          =   255
         Index           =   7
         Left            =   120
         TabIndex        =   32
         Top             =   5570
         Width           =   1425
      End
      Begin Label Labels 
         BackColor       =   &H00808080&
         BackStyle       =   0
         Caption         =   "Colony Tax Rate"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FFFFFF&
         Height          =   240
         Index           =   6
         Left            =   120
         TabIndex        =   33
         Top             =   5350
         Width           =   1425
      End
      Begin Label Labels 
         BackColor       =   &H00808080&
         BackStyle       =   0
         Caption         =   "Colony Pop"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FFFFFF&
         Height          =   240
         Index           =   5
         Left            =   120
         TabIndex        =   34
         Top             =   5100
         Width           =   1425
      End
      Begin Label Labels 
         BackColor       =   &H00808080&
         BackStyle       =   0
         Caption         =   "Natives Are"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FFFFFF&
         Height          =   240
         Index           =   4
         Left            =   120
         TabIndex        =   35
         Top             =   4860
         Width           =   1425
      End
      Begin Label Labels 
         BackColor       =   &H00808080&
         BackStyle       =   0
         Caption         =   "Native Tax Rate"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FFFFFF&
         Height          =   255
         Index           =   3
         Left            =   120
         TabIndex        =   36
         Top             =   4620
         Width           =   1425
      End
      Begin Label Labels 
         BackColor       =   &H00808080&
         BackStyle       =   0
         Caption         =   "Native Pop"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FFFFFF&
         Height          =   255
         Index           =   2
         Left            =   120
         TabIndex        =   37
         Top             =   4400
         Width           =   1185
      End
      Begin Label Labels 
         BackColor       =   &H00808080&
         BackStyle       =   0
         Caption         =   "Government"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FFFFFF&
         Height          =   240
         Index           =   1
         Left            =   120
         TabIndex        =   38
         Top             =   4125
         Width           =   1065
      End
      Begin Label Labels 
         BackColor       =   &H00808080&
         BackStyle       =   0
         Caption         =   "Native Race"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FFFFFF&
         Height          =   270
         Index           =   0
         Left            =   120
         TabIndex        =   39
         Top             =   3885
         Width           =   1065
      End
      Begin Label Label 
         BackColor       =   &H00808080&
         BackStyle       =   0
         Caption         =   "Supplies"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   12
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FFFFFF&
         Height          =   375
         Index           =   7
         Left            =   120
         TabIndex        =   40
         Top             =   3555
         Width           =   1185
      End
      Begin Label Label 
         BackColor       =   &H00808080&
         BackStyle       =   0
         Caption         =   "Molybd."
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   12
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FFFFFF&
         Height          =   325
         Index           =   6
         Left            =   120
         TabIndex        =   41
         Top             =   3165
         Width           =   1185
      End
      Begin Label Label 
         BackColor       =   &H00808080&
         BackStyle       =   0
         Caption         =   "Duranium"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   12
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FFFFFF&
         Height          =   270
         Index           =   4
         Left            =   120
         TabIndex        =   42
         Top             =   2715
         Width           =   1185
      End
      Begin Label Label 
         BackColor       =   &H00808080&
         BackStyle       =   0
         Caption         =   "Tritanium"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   12
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FFFFFF&
         Height          =   285
         Index           =   5
         Left            =   120
         TabIndex        =   43
         Top             =   2940
         Width           =   1185
      End
      Begin Label Label 
         BackColor       =   &H00808080&
         BackStyle       =   0
         Caption         =   "Neutronium"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   12
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FFFFFF&
         Height          =   255
         Index           =   3
         Left            =   120
         TabIndex        =   66
         Top             =   2475
         Width           =   1305
      End
      Begin Label Label 
         BackColor       =   &H00808080&
         BackStyle       =   0
         Caption         =   "Defense"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   12
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FFFFFF&
         Height          =   240
         Index           =   2
         Left            =   120
         TabIndex        =   65
         Top             =   2235
         Width           =   1185
      End
      Begin Label Label 
         BackColor       =   &H00808080&
         BackStyle       =   0
         Caption         =   "Factories"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   12
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FFFFFF&
         Height          =   255
         Index           =   1
         Left            =   120
         TabIndex        =   64
         Top             =   1995
         Width           =   1185
      End
      Begin Label Label 
         BackColor       =   &H00808080&
         BackStyle       =   0
         Caption         =   "Mines"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   12
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FFFFFF&
         Height          =   240
         Index           =   0
         Left            =   120
         TabIndex        =   63
         Top             =   1770
         Width           =   1080
      End
      Begin Shape Shape3 
         BorderColor     =   &H0000FFFF&
         Height          =   15
         Left            =   0
         Top             =   2490
         Width           =   2250
      End
      Begin Shape Shape4 
         BorderColor     =   &H0000FFFF&
         Height          =   15
         Left            =   120
         Top             =   3840
         Width           =   2010
      End
      Begin Shape Shape5 
         BorderColor     =   &H0000FFFF&
         Height          =   15
         Left            =   120
         Top             =   5100
         Width           =   2595
      End
      Begin Shape ledNOTE 
         BorderColor     =   &H0000FF00&
         BorderWidth     =   3
         Height          =   495
         Left            =   5775
         Top             =   4740
         Visible         =   0
         Width           =   480
      End
   End
End
' --------------------------------------------------------------------------
' PLANET.FRM - Main planet management window
' --------------------------------------------------------------------------
DefInt A-Z
Dim mVarI01A As Integer
' Sub BuildFormUI - Build Form UI
Sub BuildFormUI ()
   frmFcode.Tag = "PlanetX"
   frmFcode.txtFcode.Text = ""
   MsgTxt = Plan1.FCode
   Ans = 0
   frmFcode.Show 1
   lblFcode.Caption = " " + Plan1.FCode
   If giGa111A > 0 Then
      XLoadBaseD giGa1102(giGa111A)
      UpdPlanData2 giGa111A
   End If
   FuelUsage
   If Stat(7) = 1 Then MapBlue
End Sub

Sub cmdB_Click ()
   frmBuild.cmdRefresh = True
   Stat(2) = 1
   If frmNote.Visible = True Then
      Unload frmNote
   End If
   frmBuild.Show 1
   LoadPlanFrm
   If Stat(6) = 1 Then XBaseShowF
End Sub

Sub cmdBase_Click ()
   If giGa1146(giGa111A) > 0 Then
      PrepRace giGa1146(giGa111A)
      If Stat(6) <> 1 Then
         frmSbase.Show
         Stat(6) = 1
      End If
      XBaseShowF
      XStarOrbt
      XShowBas
      frmSbase.Show
      frmSbase.SetFocus
   End If
End Sub

Sub cmdChart_Click ()
   If Stat(7) <> 1 Then
      Sig 4
      Stat(7) = 1
      frmChart.Show
      frmChartPan.Show
   End If
   Ans = giGa111A
   NumV = 2
   frmChartPan.cmdFindRefresh.Value = True
End Sub

Sub cmdClose_Click ()
   If giGa111A > 0 Then
      XLoadBaseD giGa1102(giGa111A)
      UpdPlanData2 giGa111A
   End If
   If giGa1146(giGa111A) > 0 Then
      gsG1B02 = " Blue 9"
      WarnBase giGa1146(giGa111A)
   End If
   If WindowState = 0 Then
      Px(1) = frmPlanet.Left
      Py(1) = frmPlanet.Top
      glGa1248(1) = frmPlanet.Width
      glGa125E(1) = frmPlanet.Height
   End If
   giGa1274(1) = WindowState
   Stat(1) = -1
   If Stat(7) = 1 Then gi1D92 = 1
   frmPlanet.Hide
End Sub

Sub cmdD_Click ()
   If Stat(12) <> 1 Then
      Stat(12) = 1
      frmMDetect.Show
   Else
      frmMDetect.SetFocus
   End If
   Ans = giGa111A
   frmMDetect.cmdRefresh = True
End Sub

Sub cmdF_Click ()
   BuildFormUI
End Sub

Sub cmdFind_Click ()
   Sig 2
   frmFind.Show
   Stat(15) = 1
End Sub

Sub cmdHelp_Click ()
   DoHp Planetary_Command_Screen
End Sub

Sub cmdNorm_Click ()
   mVarI01A = 1
   frmPlanet.WindowState = 0
   Height = 6345
   Width = 7080
   mVarI01A = 0
   cmdResize_Click
End Sub

Sub cmdNote_Click ()
   If Stat(3) <> 1 Then
      frmNote.cmdLoadP = True
      Stat(3) = 1
   Else
      frmNote.cmdSave = True
      frmNote.cmdLoadP = True
      frmNote.SetFocus
   End If
End Sub

Sub cmdS_Click ()





   iVal1 = 0
   iVal2 = 0
   iVal3 = giGa104C(giGa111A)
   iVal4 = giGa1062(giGa111A)
   ItemShipWt iVal3, iVal4, 1, 1, iVal2, iVal5
   If iVal2 > 1 Then
      Ans = iVal5
      frmPickShip.Tag = "xjumpX"
      frmPickShip.Show 1
      iVal1 = Ans
   Else
      If iVal2 = 1 Then iVal1 = iVal5
   End If
   If iVal1 > 0 Then
      If Stat(5) <> 1 Then
         Stat(5) = 1
         frmShip.Show
      End If
      If giGa1118 > 0 Then
         If giGa10EC(giGa1118) > 0 Then
            ErrGhost giGa10EC(giGa1118)
            UpdSbaseDat2 giGa1118
         End If
      End If
      giGa1118 = iVal1
      If giGa10EC(giGa1118) > 0 Then
         WShowShip
         WDrawSh
         ShowOrbitLs
         giGa11FE = guDA4.XPosn
         giGa1200 = guDA4.YPosn
         If Stat(10) = 1 Then
            Ans = 0
            Obj = 0
            frmWayPoint.optMain = True
            Obj = 0
         End If
         frmShip.Show
      End If
   End If
End Sub

Sub cmdSBase_Click ()
   If giGa1146(giGa111A) = 0 Then
      If Plan1.BuildBase = 0 Then
         Stat(2) = 1
         frmBuildSB.Show 1
         XLoadBaseD giGa1102(giGa111A)
         UpdPlanData2 giGa111A
         LoadPlanFrm
      End If
   End If
End Sub

Sub cmdSellAll_Click ()
   If Plan1.Supp > 0 Then Sig 14
    Dim lVal1 As Long
   lVal1 = Plan1.Supp
   If lVal1 > 100 Then lVal1 = lVal1 - 100
   Plan1.Money = Plan1.Money + lVal1
   Plan1.Supp = Plan1.Supp - lVal1
   glG1D7C(giGa111A) = glG1D7C(giGa111A) + lVal1
   If Stat(6) = 1 Then
      frmSbase.cmdUpDateTech = True
   End If
   If Stat(14) = 1 Then
      guGaB44.Mc = guGaB44.Mc + lVal1
   End If
   If Stat(1) = 1 Then
      lblMoney.Caption = ZFmt(Str(Plan1.Money)) + " MC"
      lblEleS.Caption = ZFmt(Str(Plan1.Supp))
   End If
   If glG1D7C(giGa111A) > 0 Then cmdUNDOSELL.Visible = True
   XLoadBaseD giGa1102(giGa111A)
   UpdPlanData2 giGa111A
   gsG1B02 = " Blue 10"
   If giGa1146(giGa111A) > 0 Then
      WarnBase giGa1146(giGa111A)
   End If
End Sub

Sub cmdSurvey_Click ()
   frmSurvey.Show
   Stat(9) = 1
   frmSurvey.cmdRefresh = True
   frmSurvey.SetFocus
End Sub

Sub cmdT_Click ()
   iVal1 = giGa104C(giGa111A)
   iVal2 = giGa1062(giGa111A)
   ItemShipWt iVal1, iVal2, 1, 1, iVal3, iVal4
   If iVal3 > 1 Then
      frmPickShip.Move frmPlanet.Left + 700, frmPlanet.Top + 300
      frmPickShip.Tag = "PtransX"
      frmPickShip.Show 1
   Else
      If iVal3 = 1 Then
         If giGa1118 > 0 Then
            If giGa10EC(giGa1118) > 0 Then
               ErrGhost giGa10EC(giGa1118)
               UpdSbaseDat2 giGa1118
            End If
         End If
         giGa1118 = iVal4
         WShowShip
         WDrawSh
         ShowOrbitLs
         Ans = 1
      End If
   End If
   If Ans = 1 Then
      Stat(4) = 1
      frmPTrans.cmdGrab = True
      frmPTrans.Show 1
   End If
   Ans = 0
End Sub

Sub cmdUNDOSELL_Click ()
    Dim lVal1 As Long
   lVal1 = Plan1.Money
   If Plan1.Money > 0 Then Sig 14
   If Stat(14) = 1 Then
      sTex1$ = "Can not undo sell while you" + Chr$(13) + "are building a ship"
      iVal1 = MsgBox(sTex1$, 48, "Can Not Undo Now")
      Exit Sub
   End If
   If lVal1 > glG1D7C(giGa111A) Then
      lVal1 = glG1D7C(giGa111A)
   End If
   Plan1.Money = Plan1.Money - lVal1
   Plan1.Supp = Plan1.Supp + lVal1
   glG1D7C(giGa111A) = glG1D7C(giGa111A) - lVal1
   If Stat(6) = 1 Then
      frmSbase.cmdUpDateTech = True
   End If
   If Stat(1) = 1 Then
      lblMoney.Caption = ZFmt(Str(Plan1.Money)) + " MC"
      lblEleS.Caption = ZFmt(Str(Plan1.Supp))
   End If
   If glG1D7C(giGa111A) = 0 Then cmdUNDOSELL.Visible = False
   XLoadBaseD giGa1102(giGa111A)
   UpdPlanData2 giGa111A
   If giGa1146(giGa111A) > 0 Then
      WarnBase giGa1146(giGa111A)
   End If
End Sub

Sub cmdV_Click ()





   iVal1 = giGa104C(giGa111A) + glGa1128
   iVal2 = giGa1062(giGa111A) + glGa112C
   ItemShipWt iVal1, iVal2, 2, 1, iVal3, iVal4
   If iVal3 > 1 Then
      frmPickShip.Tag = "vscanpX"
      frmPickShip.Show 1
   Else
      If iVal3 = 1 Then Ans = iVal4
   End If
   If Ans > 0 Then
      If Stat(8) <> 1 Then
         Stat(8) = 1
         frmVScan.Show
      Else
         frmVScan.cmdRefresh = True
      End If
   End If
   DoEvents
   Sig 14
End Sub

Sub cmdX_Click ()
   If giGa11EE > 0 Then
      If giGa1078(giGa11EE) = gi10EA Then
         If giGa1102(giGa11EE) > 0 Then
            If giGa1146(giGa111A) > 0 Then
               gsG1B02 = " Blue 11"
               WarnBase giGa1146(giGa111A)
            End If
            XLoadBaseD giGa1102(giGa111A)
            UpdPlanData2 giGa111A
            giGa111A = giGa11EE
            ReadShipDt giGa1102(giGa111A)
            PrefDumpData giGa111A
            If giGa1146(giGa111A) > 0 Then
               PrepRace giGa1146(giGa111A)
            End If
            glGa1128 = 0
            glGa112C = 0
            LoadPlanFrm
            DrawPlanM
            FindOrbitP
            iVal1 = Stat(6)
            Stat(6) = 0
            vsbPlanet.Tag = "noloopX"
            vsbPlanet.Value = giGa111A
            vsbPlanet.Tag = ""
            Stat(6) = iVal1
            If Stat(6) = 1 Then
               If giGa1146(giGa111A) > 0 Then
                  PrepRace giGa1146(giGa111A)
                  XBaseShowF
                  XShowBas
                  XStarOrbt
               Else
                  Stat(6) = -1
                  frmSbase.Hide
               End If
               If Stat(14) <> 0 Then
                  Unload frmMakeShip
                  Stat(14) = 0
               End If
            End If
            frmPlanet.SetFocus
         End If
      End If
   End If
End Sub

Sub Form_Activate ()
   If giG1B06 = False Then
      panPlanet.Visible = True
   Else
      panPlanet.Visible = False
   End If
   FormActive = 1
End Sub

Sub Form_Deactivate ()







   panPlanet.Visible = False
End Sub

Sub Form_KeyDown (KeyCode As Integer, Shift As Integer)
    Static mVarI218 As Integer


   If mVarI218 = 1 Then Exit Sub
   mVarI218 = 1
   If KeyCode = KEY_PAGEUP Then
      vsbPlanet.Value = vsbPlanet.Value + 1
      KeyCode = 0
   End If
   If KeyCode = KEY_PAGEDOWN Then
      vsbPlanet.Value = vsbPlanet - 1
      KeyCode = 0
   End If
   If KeyCode = &H24 Then
     If frmRace.Visible = True Then frmRace.SetFocus
     If frmbutbar.Visible = True Then frmbutbar.SetFocus
   End If
   mVarI218 = 0
   If KeyCode = &H1B Then
      cmdClose = True
   End If
End Sub

Sub Form_KeyPress (KeyAscii As Integer)
   sTex1$ = LCase(Chr$(KeyAscii))
   Select Case sTex1$
      Case "+"
         vsbPlanet.Value = vsbPlanet.Value + 1
      Case "-"
         vsbPlanet.Value = vsbPlanet - 1
      Case "$"
         cmdSellAll = True
      Case "b", "u"
         If cmdBase.Visible = True Then
            cmdBase = True
         End If
         If giGa1146(giGa111A) = 0 Then
            If Plan1.BuildBase = 0 Then
               frmBuildSB.Show 1
            End If
         End If
      Case "h", "?"
         cmdHelp = True
      Case "g"
         cmdClose = True
      Case "s"
         If cmdS.Visible = True Then
            cmdS = True
         End If
      Case "z"
         cmdChart = True
      Case "q"
         cmdSurvey = True
      Case "d"
         cmdD = True
      Case "a"
         cmdNorm = True
      Case "j"
         cmdB = True
      Case "f"
         cmdF = True
      Case "'"
         If Stat(3) <> 1 Then
            frmNote.cmdLoadP = True
            Stat(3) = 1
         Else
            frmNote.cmdSave = True
            frmNote.cmdLoadP = True
            frmNote.SetFocus
         End If
      Case "t"
         If cmdT.Enabled = True Then
            cmdT = True
         End If
      Case "v"
         If cmdV.Enabled = True Then
            cmdV = True
         End If
      Case "x"
         If cmdX.Enabled = True Then
            cmdX = True
         End If
      Case "r", "*"
         cmdFind = True
   End Select
End Sub

Sub Form_Load ()



   cmdS.Tag = "Go to starship in orbit"
   cmdBase.Tag = "Go to starbase in orbit"
   spnNTR.Tag = "Change native tax rate"
   spnCTR.Tag = "Change colonist tax rate"
   cmdSellAll.Tag = "Sell all but 100 supplies"
   cmdB.Tag = "Build mines, factories and defense"
   cmdF.Tag = "Change planet friendly code"
   cmdFind.Tag = "Find object"
   vsbPlanet.Tag = "Next / prev planet"
   cmdClose.Tag = "Goodbye"
   cmdNorm.Tag = "Adjust window size to default size"
   cmdD.Tag = "Mineral detect"
   cmdSurvey.Tag = "Planetary mineral survey"
   cmdChart.Tag = "Show planet on main starchart"
   WindowState = giGa1274(1)
   If WindowState = 0 Then
      frmPlanet.Move Px(1), Py(1)
      If glGa1248(1) > 100 Then
         iVal1 = 0
         If Height <> glGa125E(1) Then iVal1 = 1
         If Width <> glGa1248(1) Then iVal1 = 1
         mVarI01A = 1
         frmPlanet.Height = glGa125E(1)
         frmPlanet.Width = glGa1248(1)
         Debug.Print "Pingw(1);"; glGa1248(1)
         mVarI01A = 0
         If iVal1 = 1 Then cmdResize_Click
      Else
         frmPlanet.cmdNorm = True
      End If
   End If
   RefreshPlanFm "X", 3
   If giG16DE = False Then
      VSElastic1.BackColor = &H404040&
      If giGa111A > 0 Then Shape2.Visible = False
   Else
      VSElastic1.BackColor = 0
      Shape2.Visible = True
   End If
   If Ans = -999 Then Exit Sub
   cmdResize = True
End Sub

Sub Form_Resize ()




   If mVarI01A = 0 Then cmdResize = True
End Sub

Sub Form_Unload (Cancel As Integer)
   If giGa111A > 0 Then
      XLoadBaseD giGa1102(giGa111A)
      UpdPlanData2 giGa111A
   End If
   If giGa1146(giGa111A) > 0 Then
      gsG1B02 = " Blue 12"
      WarnBase giGa1146(giGa111A)
   End If
   If WindowState = 0 Then
      Px(1) = frmPlanet.Left
      Py(1) = frmPlanet.Top
      glGa1248(1) = frmPlanet.Width
      glGa125E(1) = frmPlanet.Height
   End If
   giGa1274(1) = WindowState
   Stat(1) = 0
   If Stat(7) = 1 Then gi1D92 = 1
End Sub

Sub Label_Click (Index As Integer)
    Dim lVal1 As Long





   lVal1 = Plan1.Clan
   If lVal1 <= 200 Then
      iVal1 = lVal1
   Else
      iVal1 = 200 + Sqr(lVal1 - 200)
   End If
   iVal2 = iVal1
   If lVal1 <= 100 Then
      iVal1 = lVal1
   Else
      iVal1 = 100 + Sqr(lVal1 - 100)
   End If
   iVal3 = iVal1
   If lVal1 <= 50 Then
      iVal1 = lVal1
   Else
      iVal1 = 50 + Sqr(lVal1 - 50)
   End If
   iVal4 = iVal1
   iVal5 = 0
   Select Case Index
      Case 0
         If Plan1.Mines < iVal2 And Plan1.Money >= 4 And Plan1.Supp > 0 Then
            Plan1.Mines = Plan1.Mines + 1
            Plan1.Money = Plan1.Money - 4
            Plan1.Supp = Plan1.Supp - 1
            iVal5 = 1
         End If
      Case 1
         If Plan1.Factories < iVal3 And Plan1.Money >= 3 And Plan1.Supp > 0 Then
            Plan1.Factories = Plan1.Factories + 1
            Plan1.Money = Plan1.Money - 3
            Plan1.Supp = Plan1.Supp - 1
            iVal5 = 1
         End If
      Case 2
         If Plan1.Def < iVal4 And Plan1.Money >= 10 And Plan1.Supp > 0 Then
            Plan1.Def = Plan1.Def + 1
            Plan1.Money = Plan1.Money - 10
            Plan1.Supp = Plan1.Supp - 1
            iVal5 = 1
         End If
      Case 7
         If Plan1.Supp >= 10 Then
            Plan1.Supp = Plan1.Supp - 10
            Plan1.Money = Plan1.Money + 10
            iVal5 = 1
         End If
   End Select
   If iVal5 = 1 Then
      XLoadBaseD giGa1102(giGa111A)
      UpdPlanData2 giGa111A
      If giGa1146(giGa111A) > 0 Then
         gsG1B02 = " Blue 13"
         WarnBase giGa1146(giGa111A)
      End If
      LoadPlanFrm
   End If
End Sub

Sub lblFcode_Click ()
   BuildFormUI
End Sub

Sub lblHappy_Click ()
   giG1D7A = giG1D7A + 1
   If giG1D7A > 1 Then giG1D7A = 0
   If Plan1.Native > 0 Then
      If giG1D7A = 0 Then
         frmPlanet.lblNHappy.Caption = PaySt(Plan1.HappinessN)
      Else
         frmPlanet.lblNHappy.Caption = Str$(Plan1.HappinessN) + " Points"
      End If
   End If
   If giG1D7A = 0 Then
      frmPlanet.lblHappy.Caption = PaySt(Plan1.HappinessC)
   Else
      frmPlanet.lblHappy.Caption = Str$(Plan1.HappinessC) + " Points"
   End If
End Sub

Sub lblNHappy_Click ()












   lblHappy_Click
End Sub

' Sub NextPlanId - Next Plan Id
Sub NextPlanId ()




   If giGa111A > 0 Then
      If giGa1102(giGa111A) > 0 Then
         XLoadBaseD giGa1102(giGa111A)
         UpdPlanData2 giGa111A
      End If
      If giGa1146(giGa111A) > 0 Then
         gsG1B02 = " Blue 14"
         WarnBase giGa1146(giGa111A)
      End If
   End If
    Static mVarI290 As Integer
   If (mVarI290 = 1) Or (vsbPlanet.Tag = "noloopX") Then Exit Sub
   mVarI290 = 1
   glGa1128 = 0
   glGa112C = 0
   iVal1 = vsbPlanet.Value
   iVal2 = iVal1
   If iVal1 = 501 Then iVal1 = 500
   If iVal1 = 0 Then iVal1 = 1
   iVal3 = 0
   If iVal2 < giGa111A Then
      If iVal2 > 1 Then
         For iVal4 = iVal1 To 1 Step -1
            If giGa1078(iVal4) = gi10EA Then
               iVal3 = iVal4
               Exit For
            End If
         Next iVal4
      End If
      If iVal3 = 0 Then
         For iVal4 = 500 To iVal1 Step -1
            If giGa1078(iVal4) = gi10EA Then
               iVal3 = iVal4
               Exit For
            End If
         Next iVal4
      End If
   Else
      If iVal2 > giGa111A Then
         For iVal4 = iVal1 To 500
            If giGa1078(iVal4) = gi10EA Then
               iVal3 = iVal4
               Exit For
            End If
         Next iVal4
         If iVal3 = 0 Or iVal1 = giGa111A Then
            For iVal4 = 1 To iVal1
               If giGa1078(iVal4) = gi10EA Then
                  iVal3 = iVal4
                  Exit For
               End If
            Next iVal4
         End If
      End If
   End If
   If iVal3 > 0 Then
      If giGa1102(iVal3) > 0 Then
         If giGa1146(giGa111A) > 0 Then
            gsG1B02 = " Blue 15"
            WarnBase giGa1146(giGa111A)
         End If
         XLoadBaseD giGa1102(giGa111A)
         UpdPlanData2 giGa111A
         giGa111A = iVal3
         ReadShipDt giGa1102(giGa111A)
         PrefDumpData giGa111A
         If giGa1146(giGa111A) > 0 Then
            PrepRace giGa1146(giGa111A)
         End If
         LoadPlanFrm
         DrawPlanM
         FindOrbitP
         mVarI290 = 1
         vsbPlanet.Value = iVal3
      End If
   End If
   If Stat(6) = 1 Then
      If giGa1146(giGa111A) > 0 Then
         PrepRace giGa1146(giGa111A)
         XBaseShowF
         XShowBas
         XStarOrbt
      Else
         frmSbase.Hide
         Stat(6) = -1
      End If
      If Stat(14) <> 0 Then
         Unload frmMakeShip
         Stat(14) = 0
      End If
   End If
   If Stat(3) = 1 Then
      frmPlanet.SetFocus
   End If
   mVarI290 = 0
End Sub

Sub PicMap_MouseDown (Button As Integer, Shift As Integer, X As Single, Y As Single)
    iVal2 = 1 And Button
    iVal3 = 2 And Button
    SubMiniMp X, Y, iVal2, iVal3, 1
    If (4 And Button) <> 0 Or Shift = 1 Then
       If cmdX.Enabled = True Then
          cmdX = True
       End If
    End If
End Sub

Sub spnCTR_SpinDown ()
   Plan1.CTax = Plan1.CTax - 1
   If Plan1.CTax < 0 Then Plan1.CTax = 0
   lblTaxRate.Caption = Str(Plan1.CTax) + " %"
   TaxMoodP
End Sub

Sub spnCTR_SpinUp ()
   Plan1.CTax = Plan1.CTax + 1
   If Plan1.CTax > 100 Then Plan1.CTax = 100
   lblTaxRate.Caption = Str(Plan1.CTax) + " %"
   TaxMoodP
End Sub

Sub spnNTR_SpinDown ()
   Plan1.NTax = Plan1.NTax - 1
   If Plan1.NTax < 0 Then Plan1.NTax = 0
   lblNTaxRate.Caption = Str(Plan1.NTax) + " %"
   TaxMoodP
End Sub

Sub spnNTR_SpinUp ()
   Plan1.NTax = Plan1.NTax + 1
   If Plan1.NTax > 100 Then Plan1.NTax = 100
   lblNTaxRate.Caption = Str(Plan1.NTax) + " %"
   TaxMoodP
End Sub

Sub vsbPlanet_Change ()
   NextPlanId
End Sub

Sub VSElastic1_ResizeChildren ()
   imgPlanet.Width = panPlanet.Width
   imgPlanet.Height = panPlanet.Height
   If Ans <> -999 Then DrawPlanM
End Sub

Sub cmdResize_Click ()
    Static mVarI09A As Integer


   If mVarI09A = 0 Then
      mVarI09A = 1
      Exit Sub
   End If
   giG1D96 = 0
   If Height < glGa125E(1) Then giG1D96 = 1
   If Width < glGa1248(1) Then giG1D96 = 1
   VSElastic1.Visible = False
   fValu1! = frmPlanet.ScaleHeight
   fValu2! = frmPlanet.ScaleWidth
   fVal3! = fValu1! / 390
   fVal4! = fValu2! / 450
   fVal3! = Int(fVal3! * 4) / 4
   fVal4! = Int(fVal4! * 4) / 4
   If fVal3! < fVal4! Then
      fVal5! = fVal3!
   Else
      fVal5! = fVal4!
   End If
   fVal6! = giG16C8(3)
   fVal6! = fVal6! / 100
   fVal5! = fVal5! * fVal6!
   If fVal5! < .1 Then fVal5! = .1
   If giG1D98 = 1 Then
      If fVal5! < 1 Then fVal5! = 1
   End If
   fVal7! = fVal5! * 9.75
   fVal8! = fVal5! * 12
   fVal9! = fVal5! * 8.25
   fVal10! = fVal5! * 10
   For iVal1 = 0 To 7
      Labels(iVal1).FontSize = fVal7!
   Next iVal1
   For iVal1 = 0 To 11
      Label(iVal1).FontSize = fVal10!
   Next iVal1
   Labelvs.FontSize = fVal9!
   lblName.FontSize = fVal7!
   lblID.FontSize = fVal10!
   lblTemp.FontSize = fVal9!
   lblMines.FontSize = fVal10!
   lblFactories.FontSize = fVal10!
   lblDefense.FontSize = fVal10!
   lblEleN.FontSize = fVal10!
   lblEleD.FontSize = fVal10!
   lblEleT.FontSize = fVal10!
   lblEleM.FontSize = fVal10!
   lblEleS.FontSize = fVal10!
   lblNRace.FontSize = fVal7!
   lblNGov.FontSize = fVal7!
   lblNPop.FontSize = fVal7!
   lblNTaxRate.FontSize = fVal7!
   lblNHappy.FontSize = fVal7!
   lblPop.FontSize = fVal9!
   lblTaxRate.FontSize = fVal9!
   lblHappy.FontSize = fVal9!
   lblScan.FontSize = fVal7!
   lblDist.FontSize = fVal7!
   lblFcode.FontSize = fVal9!
   lblMoney.FontSize = fVal10!
   cmdF.FontSize = fVal7!
   cmdHelp.FontSize = fVal8!
   cmdUNDOSELL.FontSize = fVal7!
   cmdSBase.FontSize = fVal7!
   cmdSurvey.FontSize = fVal8!
   cmdX.FontSize = fVal8!
   cmdV.FontSize = fVal8!
   cmdT.FontSize = fVal8!
   panPlanet.FontSize = fVal10!
   VSElastic1.Visible = True
   frmPlanet.Refresh
   VSElastic1.Refresh
   If Stat(7) = 1 And giG1D96 = 1 Then
      If frmChartPan.chkWayPoint.Value = True Then
         gi1D92 = 1
      End If
   End If
End Sub

