VERSION 2.00
Begin Form frmSbase 
   BackColor       =   &H00000000&
   Caption         =   "Starbases"
   ClientHeight    =   5910
   ClientLeft      =   75
   ClientTop       =   375
   ClientWidth     =   7050
   ClipControls    =   0
   Height          =   6315
   Icon            =   SBASE.FRX:0000
   KeyPreview      =   -1
   Left            =   15
   LinkTopic       =   "Form5"
   MinButton       =   0
   ScaleMode       =   3
   Top             =   30
   Width           =   7170
   Begin VideoSoftElastic VSElastic1 
      Align           =   5
      AutoSizeChildren =   7
      BackColor       =   &H00404040&
      BevelInnerWidth =   0
      BevelOuter      =   0
      BevelOuterWidth =   0
      BorderWidth     =   0
      ConvInfo        =   SBASE.FRX:0302
      Height          =   5910
      IntBkg          =   &H00404040&
      Left            =   0
      TabIndex        =   47
      Top             =   0
      Width           =   7050
      Begin CommandButton cmdFCODE 
         Caption         =   "fcode"
         Height          =   255
         Left            =   5520
         TabIndex        =   57
         Top             =   4440
         Width           =   735
      End
      Begin CommandButton cmdBuildTech 
         Height          =   255
         Left            =   480
         TabIndex        =   56
         Top             =   5040
         Visible         =   0
         Width           =   375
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
         Left            =   600
         TipAlignment    =   0
         Top             =   5760
         UseTag          =   -1
         Width           =   540
         XOffset         =   4
         YOffset         =   16
      End
      Begin SSCommand cmdSellAll 
         Height          =   375
         Left            =   4440
         Picture         =   SBASE.FRX:0311
         TabIndex        =   55
         Top             =   5520
         Width           =   495
      End
      Begin SSCommand cmdSell 
         Height          =   375
         Left            =   4920
         Picture         =   SBASE.FRX:0463
         TabIndex        =   53
         Top             =   5520
         Width           =   495
      End
      Begin CommandButton cmdResize 
         Height          =   195
         Left            =   120
         TabIndex        =   52
         Top             =   5040
         Visible         =   0
         Width           =   255
      End
      Begin SSCommand cmdClose 
         Height          =   495
         Left            =   6000
         Picture         =   SBASE.FRX:05FD
         TabIndex        =   51
         Top             =   5400
         Width           =   975
      End
      Begin SSCommand cmdNorm 
         Height          =   375
         Left            =   5520
         Picture         =   SBASE.FRX:0807
         TabIndex        =   50
         Top             =   5520
         Width           =   375
      End
      Begin PictureBox picmap 
         AutoRedraw      =   -1
         BackColor       =   &H00000000&
         Height          =   3495
         Left            =   3000
         ScaleMode       =   3
         TabIndex        =   49
         Top             =   0
         Width           =   4035
         Begin Line Line3 
            X1              =   0
            X2              =   0
            Y1              =   232
            Y2              =   304
         End
      End
      Begin CommandButton cmdBuildTorp 
         BackColor       =   &H00000000&
         Caption         =   "&Build T. / F."
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   375
         Left            =   2520
         TabIndex        =   18
         Top             =   5520
         Width           =   1935
      End
      Begin CommandButton cmdFix 
         BackColor       =   &H00000000&
         Caption         =   "F&ix"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   375
         Left            =   120
         TabIndex        =   14
         Top             =   4680
         Width           =   495
      End
      Begin CommandButton cmdRecycle 
         BackColor       =   &H00000000&
         Caption         =   "&Recycle"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   375
         Left            =   720
         TabIndex        =   15
         Top             =   4680
         Width           =   885
      End
      Begin CommandButton cmdBuildShip 
         BackColor       =   &H00000000&
         Caption         =   "Build &New Ship"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   375
         Left            =   840
         TabIndex        =   17
         Top             =   5520
         Width           =   1575
      End
      Begin CommandButton cmdP 
         BackColor       =   &H00000000&
         Caption         =   "P&O"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   375
         Left            =   840
         TabIndex        =   16
         Top             =   5160
         Width           =   525
      End
      Begin CommandButton cmdLoadTorp 
         BackColor       =   &H00000000&
         Caption         =   "&Load Torps/Fighters"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   255
         Left            =   2400
         TabIndex        =   13
         Top             =   4440
         Width           =   2565
      End
      Begin CommandButton cmdH 
         BackColor       =   &H00000000&
         Caption         =   "&H"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   375
         Left            =   1950
         TabIndex        =   7
         Top             =   3120
         Width           =   375
      End
      Begin CommandButton cmdW 
         BackColor       =   &H00000000&
         Caption         =   "&W"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   375
         Left            =   1950
         TabIndex        =   9
         Top             =   3840
         Width           =   375
      End
      Begin CommandButton cmdT 
         BackColor       =   &H00000000&
         Caption         =   "&T"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   375
         Left            =   1950
         TabIndex        =   10
         Top             =   4200
         Width           =   375
      End
      Begin CommandButton cmdE 
         BackColor       =   &H00000000&
         Caption         =   "&E"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   375
         Left            =   1950
         TabIndex        =   8
         Top             =   3480
         Width           =   375
      End
      Begin SpinButton spnBase 
         BorderColor     =   &H0000FF00&
         Height          =   975
         Left            =   720
         Top             =   1080
         Width           =   390
      End
      Begin CommandButton cmdV 
         BackColor       =   &H00000000&
         Caption         =   "&V"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   375
         Left            =   2550
         TabIndex        =   5
         Top             =   2640
         Width           =   390
      End
      Begin CommandButton cmdX 
         BackColor       =   &H00000000&
         Caption         =   "&X"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   375
         Left            =   2550
         TabIndex        =   6
         Top             =   3000
         Width           =   390
      End
      Begin SSCommand cmdPlanet 
         Height          =   495
         Left            =   120
         Picture         =   SBASE.FRX:0971
         TabIndex        =   1
         Top             =   1560
         Width           =   495
      End
      Begin SSCommand cmdShip 
         Height          =   495
         Left            =   120
         Picture         =   SBASE.FRX:0B7B
         TabIndex        =   0
         Top             =   1080
         Width           =   495
      End
      Begin SSCommand cmdChart 
         Height          =   350
         Left            =   2880
         Picture         =   SBASE.FRX:0D85
         TabIndex        =   12
         Top             =   4050
         Width           =   615
      End
      Begin CommandButton cmdHelp 
         BackColor       =   &H00000000&
         Caption         =   "?"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   375
         Left            =   2190
         TabIndex        =   4
         Tag             =   "Help"
         Top             =   2640
         Width           =   375
      End
      Begin CommandButton cmdDefense 
         BackColor       =   &H00000000&
         Caption         =   "D&1"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   375
         Left            =   2400
         TabIndex        =   3
         Top             =   2280
         Width           =   525
      End
      Begin SSCommand cmdMineral 
         Height          =   400
         Left            =   3000
         Picture         =   SBASE.FRX:12EB
         TabIndex        =   11
         Top             =   3600
         Width           =   480
      End
      Begin CommandButton cmdD10 
         BackColor       =   &H00000000&
         Caption         =   "D1&0"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   375
         Left            =   1920
         TabIndex        =   2
         Top             =   2280
         Width           =   495
      End
      Begin CommandButton cmdUpDateTech 
         Height          =   255
         Left            =   0
         TabIndex        =   48
         Top             =   5760
         Visible         =   0
         Width           =   255
      End
      Begin Label lblFcode 
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FFFFFF&
         Height          =   255
         Left            =   6360
         TabIndex        =   54
         Top             =   4440
         Width           =   615
      End
      Begin Shape Shape2 
         BorderColor     =   &H00FFFFFF&
         Height          =   3520
         Left            =   2960
         Top             =   0
         Width           =   4095
      End
      Begin Shape ledNOTE 
         BorderColor     =   &H0000FF00&
         BorderWidth     =   3
         Height          =   495
         Left            =   2400
         Top             =   3480
         Width           =   495
      End
      Begin Label lblPlanet 
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FFFF&
         Height          =   255
         Left            =   240
         TabIndex        =   19
         Top             =   120
         Width           =   2580
      End
      Begin Label Label 
         BackStyle       =   0
         Caption         =   "( Starbase and space dock )"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00C0C0C0&
         Height          =   255
         Index           =   0
         Left            =   240
         TabIndex        =   20
         Top             =   360
         Width           =   2460
      End
      Begin Label lblID 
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
         TabIndex        =   21
         Top             =   720
         Width           =   990
      End
      Begin Image Image1 
         Height          =   1425
         Left            =   1230
         Stretch         =   -1
         Top             =   720
         Width           =   1680
      End
      Begin Label Label 
         BackColor       =   &H00FFFFFF&
         BackStyle       =   0
         Caption         =   "Defense:"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FFFFFF&
         Height          =   255
         Index           =   1
         Left            =   120
         TabIndex        =   22
         Top             =   2280
         Width           =   870
      End
      Begin Label Label 
         BackColor       =   &H00FFFFFF&
         BackStyle       =   0
         Caption         =   "Damage:"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FFFFFF&
         Height          =   255
         Index           =   2
         Left            =   120
         TabIndex        =   23
         Top             =   2520
         Width           =   870
      End
      Begin Label Label 
         BackColor       =   &H00FFFFFF&
         BackStyle       =   0
         Caption         =   "Fighters:"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FFFFFF&
         Height          =   255
         Index           =   3
         Left            =   120
         TabIndex        =   24
         Top             =   2760
         Width           =   870
      End
      Begin Label Label 
         BackStyle       =   0
         Caption         =   "[ Tech Levels ]"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00C0C0C0&
         Height          =   255
         Index           =   4
         Left            =   240
         TabIndex        =   25
         Top             =   3240
         Width           =   1485
      End
      Begin Label Label 
         BackColor       =   &H00FFFFFF&
         BackStyle       =   0
         Caption         =   "Hulls:"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FFFFFF&
         Height          =   255
         Index           =   5
         Left            =   120
         TabIndex        =   26
         Top             =   3480
         Width           =   870
      End
      Begin Label Label 
         BackColor       =   &H00FFFFFF&
         BackStyle       =   0
         Caption         =   "Engines:"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FFFFFF&
         Height          =   255
         Index           =   6
         Left            =   120
         TabIndex        =   27
         Top             =   3720
         Width           =   990
      End
      Begin Label Label 
         BackColor       =   &H00FFFFFF&
         BackStyle       =   0
         Caption         =   "Torpedoes:"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FFFFFF&
         Height          =   255
         Index           =   8
         Left            =   120
         TabIndex        =   28
         Top             =   4200
         Width           =   1095
      End
      Begin Label Label 
         BackColor       =   &H00FFFFFF&
         BackStyle       =   0
         Caption         =   "Weapons:"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FFFFFF&
         Height          =   255
         Index           =   7
         Left            =   120
         TabIndex        =   29
         Top             =   3960
         Width           =   990
      End
      Begin Label Label 
         BackColor       =   &H00FFFFFF&
         BackStyle       =   0
         Caption         =   "Scan:"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FFFFFF&
         Height          =   255
         Index           =   10
         Left            =   3660
         TabIndex        =   30
         Top             =   3600
         Width           =   615
      End
      Begin Label Label 
         BackColor       =   &H00FFFFFF&
         BackStyle       =   0
         Caption         =   "Distance:"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FFFFFF&
         Height          =   255
         Index           =   11
         Left            =   3660
         TabIndex        =   31
         Top             =   3960
         Width           =   870
      End
      Begin Label lblFixRecycle 
         BackColor       =   &H00FFFFFF&
         BackStyle       =   0
         Caption         =   "lblFixRecycle"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FFFFFF&
         Height          =   255
         Left            =   1710
         TabIndex        =   32
         Top             =   4800
         Width           =   945
      End
      Begin Label lblShipname 
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FF00&
         Height          =   255
         Left            =   2760
         TabIndex        =   33
         Top             =   4800
         Width           =   2610
      End
      Begin Line Line1 
         BorderColor     =   &H0000FFFF&
         X1              =   1800
         X2              =   0
         Y1              =   3120
         Y2              =   3120
      End
      Begin Line Line2 
         BorderColor     =   &H0000FFFF&
         X1              =   1800
         X2              =   0
         Y1              =   4560
         Y2              =   4560
      End
      Begin Line Line5 
         BorderColor     =   &H0000FFFF&
         X1              =   3540
         X2              =   7020
         Y1              =   4320
         Y2              =   4320
      End
      Begin Label Label 
         BackColor       =   &H00FFFFFF&
         BackStyle       =   0
         Caption         =   "Primary Orders:"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FFFFFF&
         Height          =   255
         Index           =   9
         Left            =   1470
         TabIndex        =   34
         Top             =   5160
         Width           =   1545
      End
      Begin Label lblSBmission 
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FF00&
         Height          =   255
         Left            =   2925
         TabIndex        =   35
         Top             =   5160
         Width           =   2445
      End
      Begin Label lblHtech 
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FF00&
         Height          =   255
         Left            =   1230
         TabIndex        =   36
         Top             =   3480
         Width           =   495
      End
      Begin Label lblEtech 
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FF00&
         Height          =   255
         Left            =   1230
         TabIndex        =   37
         Top             =   3720
         Width           =   495
      End
      Begin Label lblWtech 
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FF00&
         Height          =   255
         Left            =   1230
         TabIndex        =   38
         Top             =   3960
         Width           =   495
      End
      Begin Label lblTtech 
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FF00&
         Height          =   255
         Left            =   1230
         TabIndex        =   39
         Top             =   4200
         Width           =   495
      End
      Begin Label lblDefense 
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FF00&
         Height          =   255
         Left            =   1080
         TabIndex        =   40
         Top             =   2280
         Width           =   630
      End
      Begin Label lblDamage 
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FF00&
         Height          =   255
         Left            =   1080
         TabIndex        =   41
         Top             =   2520
         Width           =   630
      End
      Begin Label lblFighters 
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FF00&
         Height          =   255
         Left            =   1080
         TabIndex        =   42
         Top             =   2760
         Width           =   630
      End
      Begin Label lblScan 
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FF00&
         Height          =   255
         Left            =   4350
         TabIndex        =   43
         Top             =   3600
         Width           =   2580
      End
      Begin Label lblDistance 
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FF00&
         Height          =   255
         Left            =   4710
         TabIndex        =   44
         Top             =   3960
         Width           =   2205
      End
      Begin Label lblEleS 
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FF00&
         Height          =   255
         Left            =   5595
         TabIndex        =   45
         Top             =   5040
         Width           =   1365
      End
      Begin Line Line4 
         BorderColor     =   &H0000FFFF&
         X1              =   3540
         X2              =   3540
         Y1              =   4320
         Y2              =   3480
      End
      Begin Label lblMoney 
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FF00&
         Height          =   255
         Left            =   5595
         TabIndex        =   46
         Top             =   4800
         Width           =   1365
      End
      Begin Line Line6 
         BorderColor     =   &H0000FFFF&
         X1              =   5475
         X2              =   5475
         Y1              =   4320
         Y2              =   5880
      End
      Begin Image cmdNote 
         Height          =   480
         Left            =   2400
         Picture         =   SBASE.FRX:1419
         Top             =   3480
         Width           =   480
      End
      Begin Image imgBuild 
         Height          =   735
         Left            =   0
         Top             =   5160
         Width           =   855
      End
   End
End
' --------------------------------------------------------------------------
' SBASE.FRM - Main starbase management window
' --------------------------------------------------------------------------
DefInt A-Z
Dim mVar1A As Integer
' Sub BuildFormUI - Build Form UI
Sub BuildFormUI ()
   iVa1 = Stat(1)
   Stat(1) = 1
   frmFcode.Tag = "SBaseX"
   frmFcode.txtFcode.Text = ""
   MsgTxt = Plan1.FCode
   Ans = 0
   frmFcode.Show 1
   lblFcode.Caption = " " + Plan1.FCode
   Stat(1) = iVa1
   If giGa111A > 0 Then
      XLoadBaseD giGa1102(giGa111A)
      UpdPlanData2 giGa111A
   End If
   FuelUsage
   If Stat(7) = 1 Then MapBlue
End Sub

Sub cmdBuildShip_Click ()




   If Stat(14) <> 0 Then
      Unload frmMakeShip
      Stat(14) = 0
   End If
   frmMakeShip.Show
   Stat(14) = 1
   frmMakeShip.cmdUpdate = True
   DoEvents
   If Stat(14) = -1 Then
   Unload frmMakeShip
      Stat(14) = 0
   End If
End Sub

Sub cmdBuildTech_Click ()
   If guGaB44.Mc < Base1.ETech * 100 Or Base1.ETech >= giGa11D8 Then
      cmdE.Enabled = False
   Else
      cmdE.Enabled = True
   End If
   If guGaB44.Mc < Base1.HTech * 100 Or Base1.HTech >= giGa11D8 Then
      cmdH.Enabled = False
   Else
      cmdH.Enabled = True
   End If
   If guGaB44.Mc < Base1.TTech * 100 Or Base1.TTech >= giGa11D8 Then
      cmdT.Enabled = False
   Else
      cmdT.Enabled = True
   End If
   If guGaB44.Mc < Base1.BTech * 100 Or Base1.BTech >= giGa11D8 Then
      cmdW.Enabled = False
   Else
      cmdW.Enabled = True
   End If
   frmSbase.lblMoney = "MC: " + ZFmt(Str(guGaB44.Mc))
   frmSbase.lblEleS = "Sup: " + ZFmt(Str(Plan1.Supp))
End Sub

Sub cmdBuildTorp_Click ()
   If Stat(14) <> 0 Then
      Unload frmMakeShip
      Stat(14) = 0
   End If
   frmMakeTorp.Show 1
   Unload frmMakeTorp
   lblMoney.Caption = "MC: " + Str(Plan1.Money)
   lblFighters.Caption = Str(Base1.Fightr)
   If Stat(1) = 1 Then
      frmPlanet.lblEleD.Caption = ZFmt(Str(Plan1.Dura))
      frmPlanet.lblEleT.Caption = ZFmt(Str(Plan1.Trit))
      frmPlanet.lblEleM.Caption = ZFmt(Str(Plan1.Moly))
      frmPlanet.lblMoney.Caption = ZFmt(Str(Plan1.Money)) + " MC"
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
   NumV = 3
   frmChartPan.cmdFindRefresh.Value = True
End Sub

Sub cmdClose_Click ()
   Stat(6) = -1
   If giGa111A > 0 Then
      If giGa1146(giGa111A) > 0 Then
         gsG1B02 = " Blue 16"
         WarnBase giGa1146(giGa111A)
         XLoadBaseD giGa1102(giGa111A)
         UpdPlanData2 giGa111A
      End If
   End If
   frmSbase.Hide
   If Stat(14) <> 0 Then
      Unload frmMakeShip
      Stat(14) = 0
   End If
   If WindowState = 0 Then
      Px(6) = frmSbase.Left
      Py(6) = frmSbase.Top
      glGa1248(6) = frmSbase.Width
      glGa125E(6) = frmSbase.Height
   End If
   giGa1274(6) = WindowState
   If Stat(7) = 1 Then gi1D92 = 1
End Sub

Sub cmdD10_Click ()
   If Stat(14) <> 0 Then
      Unload frmMakeShip
      Stat(14) = 0
   End If
   If Plan1.Money >= 100 And Base1.Defense <= 190 Then
      If Plan1.Dura >= 10 Then
         Plan1.Money = Plan1.Money - 100
         Plan1.Dura = Plan1.Dura - 10
         Base1.Defense = Base1.Defense + 10
         TechUpgrade
         If Stat(1) = 1 Then
            frmPlanet.lblEleD.Caption = Str$(Plan1.Dura)
         End If
         If Stat(12) = 1 Then
            frmMDetect.lblD.Caption = Str$(Plan1.Dura)
         End If
         frmSbase.lblDefense.Caption = Str$(Base1.Defense)
      Else
         Sig 1
      End If
   Else
      Sig 1
   End If
   gsG1B02 = " Blue 18"
   WarnBase giGa1146(giGa111A)
   XLoadBaseD giGa1102(giGa111A)
   UpdPlanData2 giGa111A
End Sub

Sub cmdDefense_Click ()
   If Stat(14) <> 0 Then
      Unload frmMakeShip
      Stat(14) = 0
   End If
   If Plan1.Money >= 10 And Base1.Defense <= 199 Then
      If Plan1.Dura >= 1 Then
         Plan1.Money = Plan1.Money - 10
         Plan1.Dura = Plan1.Dura - 1
         Base1.Defense = Base1.Defense + 1
         TechUpgrade
         If Stat(1) = 1 Then
            frmPlanet.lblEleD.Caption = Str$(Plan1.Dura)
         End If
         If Stat(12) = 1 Then
            frmMDetect.lblD.Caption = Str$(Plan1.Dura)
         End If
         frmSbase.lblDefense.Caption = Str$(Base1.Defense)
      Else
         Sig 1
      End If
   Else
      Sig 1
   End If
   gsG1B02 = " Blue 19"
   WarnBase giGa1146(giGa111A)
   XLoadBaseD giGa1102(giGa111A)
   UpdPlanData2 giGa111A
End Sub

Sub cmdE_Click ()
   If Stat(14) <> 0 Then
      Unload frmMakeShip
      Stat(14) = 0
   End If
   iVa1 = Base1.ETech
   iVa2 = iVa1 * 100
   sTe1$ = "Tech Upgrade Cost " + Str$(iVa2) + "mc  Do you wish to spend this?"
   sTe2$ = "Engine Tech"
   iVa3 = 36
   iVa4 = MsgBox(sTe1$, iVa3, sTe2$)
   If iVa4 <> 6 Then
      Exit Sub
   End If
   If iVa1 < giGa11D8 Then
      If iVa2 <= Plan1.Money Then
         Plan1.Money = Plan1.Money - iVa2
         Base1.ETech = Base1.ETech + 1
         TechUpgrade
         lblEtech.Caption = Str(Base1.ETech)
      Else
        Sig 1
      End If
   Else
      Sig 1
   End If
   UpdMiscQty
End Sub

Sub cmdFCODE_Click ()
   BuildFormUI
End Sub

Sub cmdFix_Click ()

   iVa1 = 0
   iVa2 = 0
   iVa3 = giGa104C(giGa111A)
   iVa4 = giGa1062(giGa111A)
   ItemShipWt iVa3, iVa4, 1, 1, iVa2, iVa5
   If iVa2 > 1 Then
      Ans = iVa5
      frmPickShip.Tag = "sbaseX"
      frmPickShip.Show 1
      iVa1 = Ans
   Else
      If iVa2 = 1 Then iVa1 = iVa5
   End If
   If giGa10EC(iVa1) > 0 Then
      Base1.RecycleShpID = iVa1
      Base1.RecycleOperation = 1
      lblFixRecycle.Caption = "Fix/Crew"
      ReadUnitRec giGa10EC(iVa1)
      lblShipname.Caption = guGaE12.Nm
   End If
End Sub

Sub cmdH_Click ()
   If Stat(14) <> 0 Then
      Unload frmMakeShip
      Stat(14) = 0
   End If
   iVa1 = Base1.HTech
   iVa2 = iVa1 * 100
   sTe1$ = "Tech Upgrade Cost " + Str$(iVa2) + "mc  Do you wish to spend this?"
   sTe2$ = "Hull Tech"
   iVa3 = 36
   iVa4 = MsgBox(sTe1$, iVa3, sTe2$)
   If iVa4 <> 6 Then
      Exit Sub
   End If
   If iVa1 < giGa11D8 Then
      If iVa2 <= Plan1.Money Then
         Plan1.Money = Plan1.Money - iVa2
         Base1.HTech = Base1.HTech + 1
         TechUpgrade
         lblHtech.Caption = Str(Base1.HTech)
      Else
         Sig 1
      End If
   Else
      Sig 1
   End If
   UpdMiscQty
End Sub

Sub cmdHelp_Click ()
   DoHp Starbases
End Sub

Sub cmdLoadTorp_Click ()
   iVa1 = 0
   iVa2 = 0
   iVa3 = giGa104C(giGa111A)
   iVa4 = giGa1062(giGa111A)
   ItemShipWt iVa3, iVa4, 1, 1, iVa2, iVa5
   If iVa2 > 1 Then
      Ans = iVa5
      frmPickShip.Tag = "loadftX"
      frmPickShip.Show 1
      iVa1 = Ans
   Else
      If iVa2 = 1 Then iVa1 = iVa5
   End If
   If iVa1 > 0 Then
      If giGa10EC(giGa1118) > 0 Then
         ErrGhost giGa10EC(giGa1118)
         UpdSbaseDat2 giGa1118
      End If
      giGa1118 = iVa1
      If giGa10EC(giGa1118) > 0 Then
         ReadSurf giGa10EC(giGa1118)
         PrefReadData giGa1118
         If Stat(5) = 1 Then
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
         End If
         frmLoadTorp.Show 1
         Unload frmLoadTorp
      End If
   End If
End Sub

Sub cmdMineral_Click ()
   If Stat(12) <> 1 Then
      Stat(12) = 1
      frmMDetect.Show
   Else
      frmMDetect.SetFocus
   End If
   Ans = giGa111A
   frmMDetect.cmdRefresh = True
End Sub

Sub cmdNorm_Click ()
   frmSbase.WindowState = 0
   mVar1A = 1
   Height = 6315
   Width = 7170
   mVar1A = 0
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

Sub cmdP_Click ()
   frmSBMission.Show 1
   Unload frmSBMission
   lblSBmission.Caption = BaseMs(Base1.Mission)
End Sub

Sub cmdPlanet_Click ()
   If Stat(1) <> 1 Then
      frmPlanet.Show
      LoadPlanFrm
      DrawPlanM
      FindOrbitP
      frmPlanet.vsbPlanet.Value = giGa111A
      Stat(1) = 1
   Else
      frmPlanet.SetFocus
   End If
End Sub

Sub cmdRecycle_Click ()

   iVa1 = 0
   iVa2 = 0
   iVa3 = giGa104C(giGa111A)
   iVa4 = giGa1062(giGa111A)
   ItemShipWt iVa3, iVa4, 1, 1, iVa2, iVa5
   If iVa2 > 1 Then
      Ans = iVa5
      frmPickShip.Tag = "sbaseX"
      frmPickShip.Show 1
      iVa1 = Ans
   Else
      If iVa2 = 1 Then iVa1 = iVa5
   End If
   If giGa10EC(iVa1) > 0 Then
      Base1.RecycleShpID = iVa1
      Base1.RecycleOperation = 2
      lblFixRecycle.Caption = "Recycle"
      ReadUnitRec giGa10EC(iVa1)
      lblShipname.Caption = guGaE12.Nm
   End If
End Sub

Sub cmdSell_Click ()

   frmBuild.cmdRefresh = True
   Stat(2) = 1
   frmBuild.Show 1
   If Stat(1) = 1 Then LoadPlanFrm
   XBaseShowF
End Sub

Sub cmdSellAll_Click ()
   If Plan1.Supp > 0 Then Sig 14
    Dim lV1 As Long
   lV1 = Plan1.Supp
   If lV1 > 100 Then lV1 = lV1 - 100
   Plan1.Money = Plan1.Money + lV1
   Plan1.Supp = Plan1.Supp - lV1
   glG1D7C(giGa111A) = glG1D7C(giGa111A) + lV1
   If Stat(14) = 1 Then
      guGaB44.Mc = guGaB44.Mc + lV1
   End If
   If Stat(1) = 1 Then
      frmPlanet.lblMoney.Caption = ZFmt(Str(Plan1.Money)) + " MC"
      frmPlanet.lblEleS.Caption = ZFmt(Str(Plan1.Supp))
      If glG1D7C(giGa111A) > 0 Then frmPlanet.cmdUNDOSELL.Visible = True
   End If
   UpdMiscQty
End Sub

Sub cmdShip_Click ()




   iVa1 = 0
   iVa2 = 0
   iVa3 = giGa104C(giGa111A)
   iVa4 = giGa1062(giGa111A)
   ItemShipWt iVa3, iVa4, 1, 1, iVa2, iVa5
   If iVa2 > 1 Then
      Ans = iVa5
      frmPickShip.Tag = "xjumpX"
      frmPickShip.Show 1
      iVa1 = Ans
   Else
      If iVa2 = 1 Then iVa1 = iVa5
   End If
   If iVa1 > 0 Then
      If Stat(5) <> 1 Then
         Stat(5) = 1
         frmShip.Show
      End If
      If giGa10EC(giGa1118) > 0 Then
         ErrGhost giGa10EC(giGa1118)
         UpdSbaseDat2 giGa1118
      End If
      giGa1118 = iVa1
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

Sub cmdT_Click ()
   If Stat(14) <> 0 Then
      Unload frmMakeShip
      Stat(14) = 0
   End If
   iVa1 = Base1.TTech
   iVa2 = iVa1 * 100
   sTe1$ = "Tech Upgrade Cost " + Str$(iVa2) + "mc  Do you wish to spend this?"
   sTe2$ = "Torpedo Tech"
   iVa3 = 36
   iVa4 = MsgBox(sTe1$, iVa3, sTe2$)
   If iVa4 <> 6 Then
      Exit Sub
   End If
   If iVa1 < giGa11D8 Then
      If iVa2 <= Plan1.Money Then
         Plan1.Money = Plan1.Money - iVa2
         Base1.TTech = Base1.TTech + 1
         TechUpgrade
         lblTtech.Caption = Str(Base1.TTech)
      Else
        Sig 1
      End If
   Else
      Sig 1
   End If
   UpdMiscQty
End Sub

Sub cmdUpDateTech_Click ()
   UpdMiscQty
End Sub

Sub cmdV_Click ()
   iVa1 = giGa104C(giGa111A) + glGa1128
   iVa2 = giGa1062(giGa111A) + glGa112C
   ItemShipWt iVa1, iVa2, 2, 1, iVa3, iVa4
   If iVa3 > 1 Then
      frmPickShip.Tag = "vscanpX"
      frmPickShip.Show 1
   Else
      If iVa3 = 1 Then Ans = iVa4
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

Sub cmdW_Click ()
   If Stat(14) <> 0 Then
      Unload frmMakeShip
      Stat(14) = 0
   End If
   iVa1 = Base1.BTech
   iVa2 = iVa1 * 100
   sTe1$ = "Tech Upgrade Cost " + Str$(iVa2) + "mc  Do you wish to spend this?"
   sTe2$ = "Beam Weapon Tech"
   iVa3 = 36
   iVa4 = MsgBox(sTe1$, iVa3, sTe2$)
   If iVa4 <> 6 Then
      Exit Sub
   End If
   If iVa1 < giGa11D8 Then
      If iVa2 <= Plan1.Money Then
         Plan1.Money = Plan1.Money - iVa2
         Base1.BTech = Base1.BTech + 1
         TechUpgrade
         lblWtech.Caption = Str(Base1.BTech)
      Else
        Sig 1
      End If
   Else
      Sig 1
   End If
   UpdMiscQty
End Sub

Sub cmdX_Click ()


   If giGa11EE > 0 Then
      If giGa1078(giGa11EE) = gi10EA Then
         If giGa1102(giGa11EE) > 0 Then
            If giGa1146(giGa111A) > 0 Then
               gsG1B02 = " Blue 20"
               If Stat(14) <> 0 Then
                  If giGa1146(giGa111A) > 0 Then
                     Unload frmMakeShip
                     Stat(14) = 0
                  End If
               End If
               WarnBase giGa1146(giGa111A)
               XLoadBaseD giGa1102(giGa111A)
               UpdPlanData2 giGa111A
               giGa111A = giGa11EE
               ReadShipDt giGa1102(giGa111A)
               PrefDumpData giGa111A
               If giGa1146(giGa111A) > 0 Then PrepRace giGa1146(giGa111A)
               glGa1128 = 0
               glGa112C = 0
               LoadPlanFrm
               DrawPlanM
               FindOrbitP
               iVa1 = Stat(6)
               Stat(6) = 0
               frmPlanet.vsbPlanet.Tag = "noloopX"
               frmPlanet.vsbPlanet.Value = giGa111A
               frmPlanet.vsbPlanet.Tag = ""
               Stat(6) = iVa1
               If giGa1146(giGa111A) > 0 Then
                  XBaseShowF
                  XShowBas
                  XStarOrbt
               Else
                  Stat(6) = -1
                  frmSbase.Hide
               End If
            End If
         End If
      End If
   End If
End Sub

Sub Form_Activate ()
   If giG1B06 = False Then
      Image1.Visible = True
   Else
      Image1.Visible = False
   End If
   FormActive = 1
End Sub

Sub Form_Deactivate ()
   If WindowState = 0 Then
      Px(6) = frmSbase.Left
      Py(6) = frmSbase.Top
      glGa1248(6) = frmSbase.Width
      glGa125E(6) = frmSbase.Height
   End If
   giGa1274(6) = WindowState
End Sub

Sub Form_KeyDown (KeyCode As Integer, Shift As Integer)






   If KeyCode = KEY_PAGEUP Then
      iVa2 = giGa111A + 1
      iVa3 = 0
      iVa4 = 0
      While iVa4 = 0 And iVa3 < 500
         If iVa2 > 500 Then iVa2 = 1
         If giGa1146(iVa2) > 0 And giGa1102(iVa2) > 0 Then iVa4 = iVa2
         iVa3 = iVa3 + 1
         iVa2 = iVa2 + 1
      Wend
      If iVa4 <> giGa111A Then UpdMainDisp iVa4
   End If
   If KeyCode = KEY_PAGEDOWN Then
      iVa2 = giGa111A - 1
      iVa3 = 0
      iVa4 = 0
      While iVa4 = 0 And iVa3 < 500
         If iVa2 < 1 Then iVa2 = 500
         If giGa1146(iVa2) > 0 Then iVa4 = iVa2
         iVa3 = iVa3 + 1
         iVa2 = iVa2 - 1
      Wend
      If iVa4 <> giGa111A Then UpdMainDisp iVa4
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
      Case "$"
         cmdSellAll = True
      Case "s"
         If cmdShip.Visible = True Then
            cmdShip = True
         End If
      Case "p"
         cmdPlanet = True
      Case "0"
         If cmdD10.Enabled = True Then
            cmdD10 = True
         End If
      Case "1"
         If cmdDefense.Enabled = True Then
            cmdDefense = True
         End If
      Case "?"
         cmdHelp = True
      Case "v"
         If cmdV.Enabled = True Then
            cmdV = True
         End If
      Case "x"
         If cmdX.Enabled = True Then
            cmdX = True
         End If
      Case "h"
         If cmdH.Enabled = True Then
            cmdH = True
         End If
      Case "e"
         If cmdE.Enabled = True Then
            cmdE = True
         End If
      Case "w"
         If cmdW.Enabled = True Then
            cmdW = True
         End If
      Case "t"
         If cmdT.Enabled = True Then
            cmdT = True
         End If
      Case "l"
         If cmdLoadTorp.Enabled = True Then
            cmdLoadTorp = True
         End If
      Case "d"
         cmdMineral = True
      Case "'"
         If Stat(3) <> 1 Then
            frmNote.cmdLoadP = True
            Stat(3) = 1
         Else
            frmNote.cmdSave = True
            frmNote.cmdLoadP = True
            frmNote.SetFocus
         End If
      Case "z"
         cmdChart = True
      Case "r"
         cmdRecycle = True
      Case "i"
         cmdFix = True
      Case "o"
         cmdP = True
      Case "n"
         cmdBuildShip = True
      Case "f"
         BuildFormUI
      Case "j"
         cmdSell = True
      Case "a"
         cmdNorm = True
      Case "g"
         cmdClose = True
      Case "b"
         cmdBuildTorp = True
      Case "+"
         iVa2 = giGa111A + 1
         iVa3 = 0
         iVa4 = 0
         While iVa4 = 0 And iVa3 < 500
            If iVa2 > 500 Then iVa2 = 1
            If giGa1146(iVa2) > 0 And giGa1102(iVa2) > 0 Then iVa4 = iVa2
            iVa3 = iVa3 + 1
            iVa2 = iVa2 + 1
         Wend
         If iVa4 <> giGa111A Then UpdMainDisp iVa4
      Case "-"
         iVa2 = giGa111A - 1
         iVa3 = 0
         iVa4 = 0
         While iVa4 = 0 And iVa3 < 500
            If iVa2 < 1 Then iVa2 = 500
            If giGa1146(iVa2) > 0 Then iVa4 = iVa2
            iVa3 = iVa3 + 1
            iVa2 = iVa2 - 1
         Wend
         If iVa4 <> giGa111A Then UpdMainDisp iVa4
   End Select
End Sub

Sub Form_Load ()



   cmdClose.Tag = "Goodbye"
   cmdNorm.Tag = "Adjust window size to default"
   cmdSell.Tag = "Build mines, factories and defense"
   cmdSellAll.Tag = "Sell all but 100 supplies"
   cmdLoadTorp.Tag = "Load torps or fighters onto starship"
   cmdBuildTorp.Tag = "Build torpedoes and fighters"
   cmdP.Tag = "Set starbase primary orders"
   cmdFix.Tag = "Fix and recrew a starship at this base"
   cmdRecycle.Tag = "Recycle starship for parts"
   cmdT.Tag = "Up torpedo tech"
   cmdChart.Tag = "Show base on main starchart"
   cmdMineral.Tag = "Mineral detect"
   cmdW.Tag = "Up the beam weapon tech"
   cmdE.Tag = "Up the engine tech"
   cmdH.Tag = "Up the hull tech"
   cmdX.Tag = "Jump to another starbase on the starbase starchart"
   cmdV.Tag = "Visual scan of starship"
   cmdDefense.Tag = "Increase starbase defense by one"
   cmdD10.Tag = "Increase starbase defense by 10"
   cmdPlanet.Tag = "Go to planet's surface"
   cmdShip.Tag = "Go to ship at this starbase"
   WindowState = giGa1274(6)
   If WindowState = 0 Then
      frmSbase.Move Px(6), Py(6)
      If glGa1248(6) > 100 Then
         iVa1 = 0
         If Height <> glGa125E(6) Then iVa1 = 1
         If Width <> glGa1248(6) Then iVa1 = 1
         mVar1A = 1
         frmSbase.Height = glGa125E(6)
         frmSbase.Width = glGa1248(6)
         mVar1A = 0
         cmdResize_Click
      Else
         frmSbase.cmdNorm = True
      End If
   End If
   sTe1$ = gsGa11F2 + "bmp\vpl23.bmp"
   If giG1B06 = False Then
      Image1.Picture = LoadPicture(sTe1$)
   Else
      Image1.Visible = False
   End If
   If giG16DE = False Then
      VSElastic1.BackColor = &H404040&
      If giGa111A > 0 Then Shape2.Visible = False
   Else
      VSElastic1.BackColor = 0
      Shape2.Visible = True
   End If
   If Ans = -999 Then Exit Sub
   frmSbase.cmdResize = True
End Sub

Sub Form_Resize ()





   If mVar1A = 0 Then cmdResize = True
End Sub

Sub Form_Unload (Cancel As Integer)
   Stat(6) = 0
   If giGa111A > 0 Then
      gsG1B02 = " Blue 21"
      WarnBase giGa1146(giGa111A)
      XLoadBaseD giGa1102(giGa111A)
      UpdPlanData2 giGa111A
   End If
   If Stat(14) <> 0 Then
      Unload frmMakeShip
      Stat(14) = 0
   End If
   If WindowState = 0 Then
      Px(6) = frmSbase.Left
      Py(6) = frmSbase.Top
      glGa1248(6) = frmSbase.Width
      glGa125E(6) = frmSbase.Height
   End If
   giGa1274(6) = WindowState
   If Stat(7) = 1 Then gi1D92 = 1
End Sub

Sub lblFcode_Click ()
   BuildFormUI
End Sub

Sub picmap_MouseDown (Button As Integer, Shift As Integer, X As Single, Y As Single)
    iVa2 = 1 And Button
    iVa3 = 2 And Button
    SubMiniMp X, Y, iVa2, iVa3, 0
    If (4 And Button) <> 0 Then
       If cmdX.Enabled = True Then
          cmdX = True
       End If
    End If
End Sub

Sub spnBase_SpinDown ()
   iVa1 = giGa111A - 1
   iVa2 = 0
   iVa3 = 0
   While iVa3 = 0 And iVa2 < 500
      If iVa1 < 1 Then iVa1 = 500
      If giGa1146(iVa1) > 0 Then iVa3 = iVa1
      iVa2 = iVa2 + 1
      iVa1 = iVa1 - 1
   Wend
   If iVa3 <> giGa111A Then UpdMainDisp iVa3
End Sub

Sub spnBase_SpinUp ()
   iVa1 = giGa111A + 1
   iVa2 = 0
   iVa3 = 0
   While iVa3 = 0 And iVa2 < 500
      If iVa1 > 500 Then iVa1 = 1
      If giGa1146(iVa1) > 0 And giGa1102(iVa1) > 0 Then iVa3 = iVa1
      iVa2 = iVa2 + 1
      iVa1 = iVa1 + 1
   Wend
   If iVa3 <> giGa111A Then UpdMainDisp iVa3
End Sub

Sub VSElastic1_ResizeChildren ()
   If Ans <> -999 Then XShowBas
End Sub

Sub cmdResize_Click ()
    Static mVar154 As Integer




   If mVar154 = 0 Then
      mVar154 = 1
      Exit Sub
   End If
   giG1D96 = 0
   If Height < glGa125E(6) Then giG1D96 = 1
   If Width < glGa1248(6) Then giG1D96 = 1
   VSElastic1.Visible = False
   fVa1! = frmSbase.ScaleHeight
   fVa2! = frmSbase.ScaleWidth
   fVa3! = fVa1! / 380
   fVa4! = fVa2! / 440
   fVa3! = Int(fVa3! * 4) / 4
   fVa4! = Int(fVa4! * 4) / 4
   If fVa3! < fVa4! Then
      fVa5! = fVa3!
   Else
      fVa5! = fVa4!
   End If
   fVa6! = giG16C8(4)
   fVa6! = fVa6! / 100
   fVa5! = fVa5! * fVa6!
   If fVa5! < .1 Then fVa5! = .1
   If giG1D98 = 1 Then
      If fVa5! < 1 Then fVa5! = 1
   End If
   fVa7! = fVa5! * 9.75
   fVa8! = fVa5! * 12
   fVa9! = fVa5! * 8.25
   fV10! = fVa5! * 10
   For iVa1 = 0 To 11
      Label(iVa1).FontSize = fV10!
   Next iVa1
   lblFcode.FontSize = fVa9!
   lblPlanet.FontSize = fVa9!
   lblID.FontSize = fV10!
   lblDefense.FontSize = fVa9!
   lblDamage.FontSize = fVa9!
   lblFighters.FontSize = fVa9!
   lblHtech.FontSize = fVa9!
   lblEtech.FontSize = fVa9!
   lblWtech.FontSize = fVa9!
   lblTtech.FontSize = fVa9!
   lblFixRecycle.FontSize = fVa9!
   lblScan.FontSize = fVa9!
   lblDistance.FontSize = fVa9!
   lblSBmission.FontSize = fVa9!
   lblMoney.FontSize = fVa9!
   lblEleS.FontSize = fVa9!
   lblShipname.FontSize = fVa9!
   cmdFCODE.FontSize = fVa9!
   cmdSell.FontSize = fVa9!
   cmdBuildTorp.FontSize = fVa9!
   cmdBuildShip.FontSize = fVa9!
   cmdP.FontSize = fVa9!
   cmdFix.FontSize = fVa9!
   cmdRecycle.FontSize = fVa9!
   cmdLoadTorp.FontSize = fVa9!
   cmdT.FontSize = fVa7!
   cmdW.FontSize = fVa7!
   cmdE.FontSize = fVa7!
   cmdH.FontSize = fVa7!
   cmdX.FontSize = fVa7!
   cmdV.FontSize = fVa7!
   cmdHelp.FontSize = fVa7!
   cmdDefense.FontSize = fVa7!
   cmdD10.FontSize = fVa9!
   VSElastic1.Visible = True
   If Stat(7) = 1 And giG1D96 = 1 Then
      gi1D92 = 1
   End If
End Sub

' Sub TechUpgrade - Tech Upgrade
Sub TechUpgrade ()


   sTe1$ = ZFmt(Str(Plan1.Money))
   If Stat(1) = 1 Then frmPlanet.lblMoney.Caption = sTe1$
   If Stat(4) = 1 Then frmPTrans.lblPMC.Caption = sTe1$
   lblMoney.Caption = "MC: " + ZFmt(Str(Plan1.Money))
End Sub

' Sub UpdMainDisp - Upd Main Disp
Sub UpdMainDisp (pAr1 As Integer)




   If Stat(14) <> 0 Then
      Unload frmMakeShip
      Stat(14) = 0
   End If
   If Base1.Defense >= 200 Then
      cmdD10.Enabled = False
      cmdDefense.Enabled = False
   Else
      cmdD10.Enabled = True
      cmdDefense.Enabled = True
   End If
   If giGa111A > 0 Then
      If giGa1102(giGa111A) > 0 Then
         XLoadBaseD giGa1102(giGa111A)
         UpdPlanData2 giGa111A
      End If
   End If
   gsG1B02 = " Blue 22"
   If giGa1146(giGa111A) > 0 Then WarnBase giGa1146(giGa111A)
   If pAr1 > 0 Then
      giGa111A = pAr1
      ReadShipDt giGa1102(giGa111A)
      PrefDumpData giGa111A
      If giGa1146(giGa111A) > 0 Then PrepRace giGa1146(giGa111A)
      glGa1128 = 0
      glGa112C = 0
      If Stat(1) = 1 Then
         Stat(6) = -1
         frmPlanet.vsbPlanet.Tag = "noloopX"
         frmPlanet.vsbPlanet.Value = giGa111A
         frmPlanet.vsbPlanet.Tag = ""
         LoadPlanFrm
         DrawPlanM
         FindOrbitP
         Stat(6) = 1
      End If
      If giGa1146(giGa111A) > 0 Then
         If Stat(6) = 1 Then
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
   End If
   If Base1.BuildHull > 0 Then
      iVa2 = giGa115C(Base1.BuildHull)
      iVa3 = gu11A6(iVa2).Pic
      GetBmpA iVa3
      frmSbase.imgBuild = LoadPicture(gsGa11F2 + "temp.bmp")
   Else
      frmSbase.imgBuild = LoadPicture("")
   End If
   If Stat(3) = 1 Then
      frmSbase.SetFocus
   End If
End Sub

' Sub UpdMiscQty - Upd Misc Qty
Sub UpdMiscQty ()
   If Plan1.Money < Base1.ETech * 100 Or Base1.ETech >= giGa11D8 Then
      cmdE.Enabled = False
   Else
      cmdE.Enabled = True
   End If
   If Base1.Defense >= 200 Then
      cmdD10.Enabled = False
      cmdDefense.Enabled = False
   Else
      cmdD10.Enabled = True
      cmdDefense.Enabled = True
   End If
   If Plan1.Money < Base1.HTech * 100 Or Base1.HTech >= giGa11D8 Then
      cmdH.Enabled = False
   Else
      cmdH.Enabled = True
   End If
   If Plan1.Money < Base1.TTech * 100 Or Base1.TTech >= giGa11D8 Then
      cmdT.Enabled = False
   Else
      cmdT.Enabled = True
   End If
   If Plan1.Money < Base1.BTech * 100 Or Base1.BTech >= giGa11D8 Then
      cmdW.Enabled = False
   Else
      cmdW.Enabled = True
   End If
   frmSbase.lblMoney = "MC: " + ZFmt(Str(Plan1.Money))
   frmSbase.lblEleS = "Sup: " + ZFmt(Str(Plan1.Supp))
   gsG1B02 = " Blue 23"
   If giGa1146(giGa111A) > 0 Then WarnBase giGa1146(giGa111A)
   XLoadBaseD giGa1102(giGa111A)
   UpdPlanData2 giGa111A
End Sub

