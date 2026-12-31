VERSION 2.00
Begin Form frmMDetect 
   BackColor       =   &H00C0C0C0&
   Caption         =   "Mineral Report"
   ClientHeight    =   5625
   ClientLeft      =   105
   ClientTop       =   390
   ClientWidth     =   4080
   ClipControls    =   0
   Height          =   6030
   Icon            =   MDETECT.FRX:0000
   KeyPreview      =   -1
   Left            =   45
   LinkTopic       =   "Form1"
   MinButton       =   0
   ScaleMode       =   3
   Top             =   45
   Width           =   4200
   Begin VideoSoftElastic VSElastic1 
      Align           =   5
      AutoSizeChildren =   7
      BackColor       =   &H00C0C0C0&
      ConvInfo        =   MDETECT.FRX:0302
      Height          =   5625
      Left            =   0
      TabIndex        =   44
      Top             =   0
      Width           =   4080
      Begin CommandButton cmdResize 
         Height          =   195
         Left            =   3705
         TabIndex        =   49
         Top             =   4920
         Visible         =   0
         Width           =   255
      End
      Begin SSCommand cmdClose 
         Height          =   495
         Left            =   2865
         Picture         =   MDETECT.FRX:0311
         TabIndex        =   48
         Top             =   5040
         Width           =   615
      End
      Begin SSCommand cmdNorm 
         Height          =   375
         Left            =   3585
         Picture         =   MDETECT.FRX:051B
         TabIndex        =   47
         Top             =   5160
         Width           =   375
      End
      Begin SpinButton spnPlanet 
         BackColor       =   &H0000FF00&
         Height          =   855
         Left            =   2865
         SpinBackColor   =   &H0000FF00&
         Top             =   4080
         Width           =   375
      End
      Begin SSCommand cmdPlanet 
         Height          =   615
         Left            =   3345
         Picture         =   MDETECT.FRX:0685
         TabIndex        =   46
         Top             =   4200
         Width           =   615
      End
      Begin CommandButton cmdRefresh 
         Caption         =   "refresh"
         Height          =   195
         Left            =   3450
         TabIndex        =   45
         Top             =   120
         Visible         =   0
         Width           =   255
      End
      Begin Label lblMGP 
         BackColor       =   &H00C0C0C0&
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FF0000&
         Height          =   255
         Left            =   3465
         TabIndex        =   54
         Top             =   1560
         Width           =   495
      End
      Begin Label lblTGP 
         BackColor       =   &H00C0C0C0&
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FF0000&
         Height          =   255
         Left            =   3465
         TabIndex        =   53
         Top             =   1320
         Width           =   495
      End
      Begin Label lblDGP 
         BackColor       =   &H00C0C0C0&
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FF0000&
         Height          =   255
         Left            =   3465
         TabIndex        =   52
         Top             =   1080
         Width           =   495
      End
      Begin Label lblNGP 
         BackColor       =   &H00C0C0C0&
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FF0000&
         Height          =   255
         Left            =   3465
         TabIndex        =   51
         Top             =   840
         Width           =   495
      End
      Begin Label Label1 
         Alignment       =   2
         BackColor       =   &H00C0C0C0&
         Caption         =   "%"
         Height          =   255
         Left            =   3465
         TabIndex        =   50
         Top             =   480
         Width           =   495
      End
      Begin Label Label 
         Alignment       =   2
         BackStyle       =   0
         Caption         =   "Surface"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00000000&
         Height          =   255
         Index           =   0
         Left            =   1320
         TabIndex        =   0
         Top             =   480
         Width           =   840
      End
      Begin Label Label 
         Alignment       =   2
         BackStyle       =   0
         Caption         =   "In Ground"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00000000&
         Height          =   255
         Index           =   1
         Left            =   2385
         TabIndex        =   1
         Top             =   480
         Width           =   975
      End
      Begin Label Label 
         BackStyle       =   0
         Caption         =   "Neutronium"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00000000&
         Height          =   255
         Index           =   2
         Left            =   120
         TabIndex        =   2
         Top             =   840
         Width           =   1095
      End
      Begin Label Label 
         BackStyle       =   0
         Caption         =   "Duranium"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00000000&
         Height          =   255
         Index           =   3
         Left            =   120
         TabIndex        =   3
         Top             =   1080
         Width           =   1095
      End
      Begin Label Label 
         BackStyle       =   0
         Caption         =   "Tritanium"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00000000&
         Height          =   255
         Index           =   4
         Left            =   120
         TabIndex        =   4
         Top             =   1320
         Width           =   1095
      End
      Begin Label Label 
         BackStyle       =   0
         Caption         =   "Molybdenum"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00000000&
         Height          =   255
         Index           =   5
         Left            =   120
         TabIndex        =   5
         Top             =   1560
         Width           =   1095
      End
      Begin Label Label 
         BackStyle       =   0
         Caption         =   "Colonists"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00000000&
         Height          =   255
         Index           =   6
         Left            =   120
         TabIndex        =   6
         Top             =   1920
         Width           =   1800
      End
      Begin Label Label 
         BackStyle       =   0
         Caption         =   "Colonist Happiness"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00000000&
         Height          =   255
         Index           =   7
         Left            =   120
         TabIndex        =   7
         Top             =   2160
         Width           =   1800
      End
      Begin Label Label 
         BackStyle       =   0
         Caption         =   "Natives"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00000000&
         Height          =   255
         Index           =   9
         Left            =   120
         TabIndex        =   8
         Top             =   2760
         Width           =   1800
      End
      Begin Label Label 
         BackStyle       =   0
         Caption         =   "Native Happiness"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00000000&
         Height          =   255
         Index           =   10
         Left            =   120
         TabIndex        =   9
         Top             =   3000
         Width           =   1800
      End
      Begin Label Label 
         BackStyle       =   0
         Caption         =   "Supplies"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00000000&
         Height          =   255
         Index           =   15
         Left            =   120
         TabIndex        =   10
         Top             =   4320
         Width           =   1335
      End
      Begin Label Label 
         BackStyle       =   0
         Caption         =   "MegaCredits"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00000000&
         Height          =   255
         Index           =   14
         Left            =   120
         TabIndex        =   11
         Top             =   4080
         Width           =   1335
      End
      Begin Label Label 
         BackStyle       =   0
         Caption         =   "Climate"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00000000&
         Height          =   255
         Index           =   16
         Left            =   120
         TabIndex        =   12
         Top             =   4560
         Width           =   1335
      End
      Begin Label Label 
         BackStyle       =   0
         Caption         =   "Government"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00000000&
         Height          =   255
         Index           =   11
         Left            =   120
         TabIndex        =   13
         Top             =   3240
         Width           =   1800
      End
      Begin Label Label 
         BackStyle       =   0
         Caption         =   "Mineral Mines"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00000000&
         Height          =   255
         Index           =   17
         Left            =   120
         TabIndex        =   14
         Top             =   4800
         Width           =   1335
      End
      Begin Label Label 
         BackStyle       =   0
         Caption         =   "Factories"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00000000&
         Height          =   255
         Index           =   18
         Left            =   120
         TabIndex        =   15
         Top             =   5040
         Width           =   1335
      End
      Begin Label Label 
         BackStyle       =   0
         Caption         =   "Defense"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00000000&
         Height          =   255
         Index           =   19
         Left            =   120
         TabIndex        =   16
         Top             =   5280
         Width           =   1335
      End
      Begin Label Label 
         BackStyle       =   0
         Caption         =   "Colonist Tax Rate"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00000000&
         Height          =   255
         Index           =   8
         Left            =   120
         TabIndex        =   17
         Top             =   2400
         Width           =   1800
      End
      Begin Label Label 
         BackStyle       =   0
         Caption         =   "Native Tax Rate"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00000000&
         Height          =   255
         Index           =   12
         Left            =   120
         TabIndex        =   18
         Top             =   3480
         Width           =   1800
      End
      Begin Line Line1 
         X1              =   120
         X2              =   4080
         Y1              =   1920
         Y2              =   1920
      End
      Begin Line Line2 
         X1              =   120
         X2              =   4080
         Y1              =   2760
         Y2              =   2760
      End
      Begin Line Line3 
         X1              =   120
         X2              =   4080
         Y1              =   3960
         Y2              =   3960
      End
      Begin Label lblN 
         BackColor       =   &H00FFFFFF&
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FF0000&
         Height          =   255
         Left            =   1320
         TabIndex        =   19
         Top             =   840
         Width           =   840
      End
      Begin Label lblNG 
         BackColor       =   &H00FFFFFF&
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FF0000&
         Height          =   255
         Left            =   2385
         TabIndex        =   20
         Top             =   840
         Width           =   975
      End
      Begin Label lblD 
         BackColor       =   &H00FFFFFF&
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FF0000&
         Height          =   255
         Left            =   1320
         TabIndex        =   21
         Top             =   1080
         Width           =   840
      End
      Begin Label lblDG 
         BackColor       =   &H00FFFFFF&
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FF0000&
         Height          =   255
         Left            =   2385
         TabIndex        =   22
         Top             =   1080
         Width           =   975
      End
      Begin Label lblT 
         BackColor       =   &H00FFFFFF&
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FF0000&
         Height          =   255
         Left            =   1320
         TabIndex        =   23
         Top             =   1320
         Width           =   825
      End
      Begin Label lblTG 
         BackColor       =   &H00FFFFFF&
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FF0000&
         Height          =   255
         Left            =   2385
         TabIndex        =   24
         Top             =   1320
         Width           =   975
      End
      Begin Label lblM 
         BackColor       =   &H00FFFFFF&
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FF0000&
         Height          =   255
         Left            =   1320
         TabIndex        =   25
         Top             =   1560
         Width           =   840
      End
      Begin Label lblMG 
         BackColor       =   &H00FFFFFF&
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FF0000&
         Height          =   255
         Left            =   2370
         TabIndex        =   26
         Top             =   1560
         Width           =   990
      End
      Begin Label lblC 
         BackColor       =   &H00FFFFFF&
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FF0000&
         Height          =   255
         Left            =   1905
         TabIndex        =   27
         Top             =   1920
         Width           =   2055
      End
      Begin Label lblCH 
         BackColor       =   &H00FFFFFF&
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FF0000&
         Height          =   255
         Left            =   1905
         TabIndex        =   28
         Top             =   2160
         Width           =   2055
      End
      Begin Label lblCTax 
         BackColor       =   &H00FFFFFF&
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FF0000&
         Height          =   255
         Left            =   1905
         TabIndex        =   29
         Top             =   2400
         Width           =   2055
      End
      Begin Label lblNative 
         BackColor       =   &H00FFFFFF&
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FF0000&
         Height          =   255
         Left            =   1905
         TabIndex        =   30
         Top             =   2760
         Width           =   2055
      End
      Begin Label lblNH 
         BackColor       =   &H00FFFFFF&
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FF0000&
         Height          =   255
         Left            =   1905
         TabIndex        =   31
         Top             =   3000
         Width           =   2055
      End
      Begin Label lblNGov 
         BackColor       =   &H00FFFFFF&
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FF0000&
         Height          =   255
         Left            =   1905
         TabIndex        =   32
         Top             =   3240
         Width           =   2040
      End
      Begin Label lblNtax 
         BackColor       =   &H00FFFFFF&
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FF0000&
         Height          =   255
         Left            =   1905
         TabIndex        =   33
         Top             =   3480
         Width           =   2055
      End
      Begin Label lblMC 
         BackColor       =   &H00FFFFFF&
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FF0000&
         Height          =   255
         Left            =   1440
         TabIndex        =   34
         Top             =   4080
         Width           =   1320
      End
      Begin Label lblS 
         BackColor       =   &H00FFFFFF&
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FF0000&
         Height          =   255
         Left            =   1440
         TabIndex        =   35
         Top             =   4320
         Width           =   1320
      End
      Begin Label lblClim 
         BackColor       =   &H00FFFFFF&
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FF0000&
         Height          =   255
         Left            =   1440
         TabIndex        =   36
         Top             =   4560
         Width           =   1320
      End
      Begin Label lblMine 
         BackColor       =   &H00FFFFFF&
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FF0000&
         Height          =   255
         Left            =   1440
         TabIndex        =   37
         Top             =   4800
         Width           =   1320
      End
      Begin Label lblFactory 
         BackColor       =   &H00FFFFFF&
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FF0000&
         Height          =   255
         Left            =   1440
         TabIndex        =   38
         Top             =   5040
         Width           =   1320
      End
      Begin Label lblDefense 
         BackColor       =   &H00FFFFFF&
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FF0000&
         Height          =   255
         Left            =   1440
         TabIndex        =   39
         Top             =   5280
         Width           =   1320
      End
      Begin Label lblPID 
         BackColor       =   &H00000000&
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FFFF&
         Height          =   255
         Left            =   240
         TabIndex        =   40
         Top             =   480
         Width           =   975
      End
      Begin Label lblPlanet 
         BackColor       =   &H00000000&
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H0000FFFF&
         Height          =   255
         Left            =   240
         TabIndex        =   41
         Top             =   120
         Width           =   2985
      End
      Begin Line Line4 
         X1              =   2265
         X2              =   2265
         Y1              =   1920
         Y2              =   360
      End
      Begin Label Label 
         BackStyle       =   0
         Caption         =   "Native Race"
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   8.25
         FontStrikethru  =   0
         FontUnderline   =   0
         Height          =   255
         Index           =   13
         Left            =   120
         TabIndex        =   42
         Top             =   3720
         Width           =   1800
      End
      Begin Label lblNRace 
         BackStyle       =   0
         FontBold        =   -1
         FontItalic      =   0
         FontName        =   "Times New Roman"
         FontSize        =   9.75
         FontStrikethru  =   0
         FontUnderline   =   0
         ForeColor       =   &H00FF0000&
         Height          =   255
         Left            =   1905
         TabIndex        =   43
         Top             =   3720
         Width           =   2055
      End
   End
End
' --------------------------------------------------------------------------
' MDETECT.FRM - Planet mineral density and surface/core scanner dialog
' --------------------------------------------------------------------------
DefInt A-Z
Dim ba As Integer
Dim x As Integer
Sub cmdClose_Click ()
   Stat(12) = 0
   If Stat(7) = 1 Then gi1D92 = 1
   Unload frmMDetect
End Sub

Sub cmdNorm_Click ()
   x = 1
   WindowState = 0
   Width = 4200
   Height = 6030
   x = 0
   cmdResize_Click
End Sub

Sub cmdPlanet_Click ()
   If giGa111A > 0 Then
      If giGa1102(giGa111A) > 0 Then
         XLoadBaseD giGa1102(giGa111A)
         UpdPlanData2 giGa111A
         gsG1B02 = " Blue 25"
         If giGa1146(giGa111A) > 0 Then WarnBase giGa1146(giGa111A)
      End If
   End If
   giGa111A = ba
   If giGa1102(giGa111A) > 0 Then
      If Stat(1) <> 1 Then
         frmPlanet.Show
         Stat(1) = 1
      End If
      LoadPlanFrm
      DrawPlanM
      FindOrbitP
      frmPlanet.vsbPlanet.Value = giGa111A
      If giGa1146(giGa111A) > 0 Then PrepRace giGa1146(giGa111A)
      frmPlanet.SetFocus
   End If
End Sub

Sub cmdRefresh_Click ()
   ba = Ans
   WriteCargo
End Sub

Sub Form_Activate ()
   FormActive = 1
End Sub

Sub Form_KeyDown (KeyCode As Integer, Shift As Integer)




   If KeyCode = KEY_PAGEDOWN Then
      i2 = ba
      While i3 = 0
         i2 = i2 - 1
         i4 = i4 + 1
         If i2 < 1 Then i2 = 500
         If giGa1102(i2) > 0 Then i3 = i2
         If i4 > 600 Then ListErrM "mineral detect error"
      Wend
      ba = i3
      WriteCargo
   End If
   If KeyCode = KEY_PAGEUP Then
      i2 = ba
      While i3 = 0
         i2 = i2 + 1
         i4 = i4 + 1
         If i2 > 500 Then i2 = 1
         If giGa1102(i2) > 0 Then i3 = i2
         If i4 > 600 Then ListErrM "mineral detect error"
      Wend
      ba = i3
      WriteCargo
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
   s1$ = LCase(Chr$(KeyAscii))
   Select Case s1$
      Case "p"
         If cmdPlanet.Visible = True Then cmdPlanet = True
      Case "a"
         cmdNorm = True
      Case "g"
         cmdClose = True
   End Select
End Sub

Sub Form_Load ()
   WindowState = giGa1274(12)
   If WindowState = 0 Then
      frmMDetect.Move Px(12), Py(12)
   End If
   cmdResize = True
End Sub

Sub Form_Resize ()
   If x = 0 Then cmdResize = True
End Sub

Sub Form_Unload (Cancel As Integer)
   If WindowState = 0 Then
      Px(12) = Left
      Py(12) = Top
   End If
   giGa1274(12) = WindowState
   Stat(12) = 0
End Sub

Sub spnPlanet_SpinDown ()
   i1 = ba
   While i2 = 0
      i1 = i1 - 1
      i3 = i3 + 1
      If i1 < 1 Then i1 = 500
      If giGa1102(i1) > 0 Then i2 = i1
      If i3 > 600 Then ListErrM "mineral detect error"
   Wend
   ba = i2
   WriteCargo
End Sub

Sub spnPlanet_SpinUp ()
   i1 = ba
   While i2 = 0
      i1 = i1 + 1
      i3 = i3 + 1
      If i1 > 500 Then i1 = 1
      If giGa1102(i1) > 0 Then i2 = i1
      If i3 > 600 Then ListErrM "mineral detect error"
   Wend
   ba = i2
   WriteCargo
End Sub

Sub cmdResize_Click ()
    Static ca As Integer


   If ca = 0 Then
      ca = 1
      Exit Sub
   End If
   giG1D96 = 0
   If Height < glGa125E(12) Then giG1D96 = 1
   If Width < glGa1248(12) Then giG1D96 = 1
   VSElastic1.Visible = False
   f1! = frmMDetect.ScaleHeight
   f2! = frmMDetect.ScaleWidth
   f3! = f1! / 370
   f4! = f2! / 240
   f3! = Int(f3! * 4) / 4
   f4! = Int(f4! * 4) / 4
   If f3! < f4! Then
      f5! = f3!
   Else
      f5! = f4!
   End If
   f6! = giG16C8(6)
   f6! = f6! / 100
   f5! = f5! * f6!
   If f5! < .1 Then f5! = .1
   If giG1D98 = 1 Then
      If f5! < 1 Then f5! = 1
   End If
   f7! = f5! * 9.75
   f8! = f5! * 8.25
   f9! = f5! * 12
   For i1 = 0 To 19
      Label(i1).FontSize = f8!
   Next i1
   lblN.FontSize = f7!
   lblD.FontSize = f7!
   lblT.FontSize = f7!
   lblM.FontSize = f7!
   lblNG.FontSize = f7!
   lblDG.FontSize = f7!
   lblTG.FontSize = f7!
   lblMG.FontSize = f7!
   lblNGP.FontSize = f7!
   lblDGP.FontSize = f7!
   lblTGP.FontSize = f7!
   lblMGP.FontSize = f7!
   lblC.FontSize = f7!
   lblCH.FontSize = f7!
   lblCTax.FontSize = f7!
   lblNative.FontSize = f7!
   lblNH.FontSize = f7!
   lblNGov.FontSize = f7!
   lblNtax.FontSize = f7!
   lblNRace.FontSize = f7!
   lblMC.FontSize = f7!
   lblS.FontSize = f7!
   lblClim.FontSize = f7!
   lblMine.FontSize = f7!
   lblFactory.FontSize = f7!
   lblDefense.FontSize = f7!
   VSElastic1.Visible = True
   If Stat(7) = 1 And giG1D96 = 1 Then
      gi1D92 = 1
   End If
End Sub

' Sub WriteCargo - Write Cargo
Sub WriteCargo ()
   lblPlanet.Caption = SClip(ba)
   lblPlanet.Refresh
   lblPID.Caption = "ID " + Str(ba)
   If giGa1102(ba) > 0 Then
      ReadShipMod giGa1102(ba)
      lblN.Caption = ZFmt(Str(guGaC10.Neut))
      lblNG.Caption = ZFmt(Str(guGaC10.GNeu))
      lblNGP.Caption = Str$(guGaC10.DNeut)
      lblD.Caption = ZFmt(Str(guGaC10.Dura))
      lblDG.Caption = ZFmt(Str(guGaC10.GDur))
      lblDGP = Str$(guGaC10.DDura)
      lblT.Caption = ZFmt(Str(guGaC10.Trit))
      lblTG.Caption = ZFmt(Str(guGaC10.GTri))
      lblTGP = Str$(guGaC10.DTrit)
      lblM.Caption = ZFmt(Str(guGaC10.Moly))
      lblMG.Caption = ZFmt(Str(guGaC10.GMol))
      lblMGP = Str$(guGaC10.DMoly)
      i1 = guGaC10.HappinessC
      lblCH.Caption = PaySt(i1) + " (" + Str(i1) + " )"
      lblC.Caption = ZFmt(Str(guGaC10.Clan) + "00")
      lblCTax.Caption = Str(guGaC10.CTax) + " %"
      If guGaC10.Native > 0 Then
         lblNGov.Caption = "  " + NtvGov(guGaC10.Gov)
         lblNative.Caption = ZFmt(Str(guGaC10.Native * 100))
         i1 = guGaC10.HappinessN
         lblNH.Caption = PaySt(i1) + " (" + Str(i1) + " )"
         lblNtax.Caption = Str(guGaC10.NTax) + " %"
         lblNRace.Caption = "  " + NativeRace(guGaC10.NatRace)
      Else
         lblNGov.Caption = "None"
         lblNative.Caption = "None"
         lblNH.Caption = "N/A"
         lblNtax.Caption = "N/A"
         lblNRace.Caption = "None"
      End If
      lblMC.Caption = ZFmt(Str(guGaC10.Money)) + " mc"
      lblS.Caption = ZFmt(Str(guGaC10.Supp)) + " kt"
      lblClim.Caption = Str(100 - guGaC10.Climate)
      lblMine.Caption = Str(guGaC10.Mines)
      lblFactory.Caption = Str(guGaC10.Factories)
      lblDefense.Caption = Str(guGaC10.Def)
   End If
End Sub

