VERSION 2.00
Begin Form frmMakeTorp 
   BackColor       =   &H00400000&
   BorderStyle     =   3
   Caption         =   "Build Torpedoes and Fighters"
   ClientHeight    =   5700
   ClientLeft      =   60
   ClientTop       =   345
   ClientWidth     =   6510
   Height          =   6105
   Icon            =   MAKETORP.FRX:0000
   KeyPreview      =   -1
   Left            =   0
   LinkTopic       =   "Form1"
   MaxButton       =   0
   MinButton       =   0
   ScaleMode       =   3
   Top             =   0
   Width           =   6630
   Begin SSCommand cmdClose 
      Height          =   495
      Left            =   5280
      Picture         =   MAKETORP.FRX:0302
      TabIndex        =   58
      Top             =   5160
      Width           =   1095
   End
   Begin CommandButton cmdHelp 
      Caption         =   "&Help"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Left            =   2880
      TabIndex        =   15
      Top             =   5160
      Width           =   855
   End
   Begin CommandButton cmdB100 
      Caption         =   "100"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Left            =   5280
      TabIndex        =   14
      Top             =   4560
      Width           =   975
   End
   Begin CommandButton cmdB10 
      Caption         =   "10"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Left            =   4200
      TabIndex        =   13
      Top             =   4560
      Width           =   975
   End
   Begin CommandButton cmdB1 
      Caption         =   "1"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Left            =   3120
      TabIndex        =   12
      Top             =   4560
      Width           =   975
   End
   Begin OptionButton optTorp 
      BackColor       =   &H00400000&
      Caption         =   "Option11"
      ForeColor       =   &H0000FF00&
      Height          =   255
      Index           =   0
      Left            =   3120
      TabIndex        =   11
      Top             =   3840
      Width           =   255
   End
   Begin OptionButton optTorp 
      BackColor       =   &H00400000&
      Caption         =   "Option10"
      ForeColor       =   &H0000FF00&
      Height          =   255
      Index           =   10
      Left            =   3120
      TabIndex        =   10
      Top             =   3360
      Width           =   255
   End
   Begin OptionButton optTorp 
      BackColor       =   &H00400000&
      Caption         =   "Option9"
      ForeColor       =   &H0000FF00&
      Height          =   255
      Index           =   9
      Left            =   3120
      TabIndex        =   9
      Top             =   3000
      Width           =   255
   End
   Begin OptionButton optTorp 
      BackColor       =   &H00400000&
      Caption         =   "Option8"
      ForeColor       =   &H0000FF00&
      Height          =   255
      Index           =   6
      Left            =   3120
      TabIndex        =   6
      Top             =   1920
      Width           =   255
   End
   Begin OptionButton optTorp 
      BackColor       =   &H00400000&
      Caption         =   "Option7"
      ForeColor       =   &H0000FF00&
      Height          =   255
      Index           =   7
      Left            =   3120
      TabIndex        =   7
      Top             =   2280
      Width           =   255
   End
   Begin OptionButton optTorp 
      BackColor       =   &H00400000&
      Caption         =   "Option6"
      ForeColor       =   &H0000FF00&
      Height          =   255
      Index           =   5
      Left            =   3120
      TabIndex        =   5
      Top             =   1560
      Width           =   255
   End
   Begin OptionButton optTorp 
      BackColor       =   &H00400000&
      Caption         =   "Option5"
      ForeColor       =   &H0000FF00&
      Height          =   255
      Index           =   8
      Left            =   3120
      TabIndex        =   8
      Top             =   2640
      Width           =   255
   End
   Begin OptionButton optTorp 
      BackColor       =   &H00400000&
      Caption         =   "Option4"
      ForeColor       =   &H0000FF00&
      Height          =   255
      Index           =   4
      Left            =   3120
      TabIndex        =   4
      Top             =   1200
      Width           =   255
   End
   Begin OptionButton optTorp 
      BackColor       =   &H00400000&
      Caption         =   "Option3"
      ForeColor       =   &H0000FF00&
      Height          =   255
      Index           =   3
      Left            =   3120
      TabIndex        =   3
      Top             =   840
      Width           =   255
   End
   Begin OptionButton optTorp 
      BackColor       =   &H00400000&
      Caption         =   "Option2"
      ForeColor       =   &H0000FF00&
      Height          =   255
      Index           =   2
      Left            =   3120
      TabIndex        =   2
      Top             =   480
      Width           =   255
   End
   Begin OptionButton optTorp 
      BackColor       =   &H00400000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Index           =   1
      Left            =   3120
      TabIndex        =   1
      Top             =   120
      Width           =   255
   End
   Begin CommandButton cmdUndo 
      Caption         =   "&Undo"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Left            =   3960
      TabIndex        =   16
      Top             =   5160
      Width           =   975
   End
   Begin Line Line3 
      BorderColor     =   &H00FF0000&
      BorderWidth     =   5
      X1              =   312
      X2              =   312
      Y1              =   288
      Y2              =   296
   End
   Begin Shape Shape2 
      BackColor       =   &H00FF0000&
      BorderColor     =   &H00FF0000&
      BorderWidth     =   3
      Height          =   615
      Left            =   3000
      Top             =   4440
      Width           =   3375
   End
   Begin Shape Shape1 
      BackColor       =   &H00FF0000&
      BorderColor     =   &H00FF0000&
      BorderWidth     =   2
      Height          =   255
      Left            =   240
      Top             =   120
      Width           =   3255
   End
   Begin Line Line2 
      BorderColor     =   &H00FF0000&
      BorderWidth     =   5
      X1              =   232
      X2              =   232
      Y1              =   288
      Y2              =   16
   End
   Begin Label lblNeedMoney 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   5400
      TabIndex        =   27
      Top             =   3720
      Width           =   975
   End
   Begin Label lblNeedEleM 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   5400
      TabIndex        =   38
      Top             =   3360
      Width           =   975
   End
   Begin Label lblNeedEleT 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   5400
      TabIndex        =   39
      Top             =   3000
      Width           =   975
   End
   Begin Label lblNeedEleD 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   5400
      TabIndex        =   40
      Top             =   2640
      Width           =   975
   End
   Begin Label lblExplosive 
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
      Left            =   5400
      TabIndex        =   41
      Top             =   2160
      Width           =   975
   End
   Begin Label lblKill 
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
      Left            =   5400
      TabIndex        =   42
      Top             =   1800
      Width           =   975
   End
   Begin Label lblmc 
      BackStyle       =   0
      Caption         =   "Credits Needed:"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   3600
      TabIndex        =   43
      Top             =   3720
      Width           =   1695
   End
   Begin Label lblm 
      BackStyle       =   0
      Caption         =   "Molybdenum Needed:"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   3600
      TabIndex        =   44
      Top             =   3360
      Width           =   1815
   End
   Begin Label lbltt 
      BackStyle       =   0
      Caption         =   "Tritanium Needed:"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Index           =   0
      Left            =   3600
      TabIndex        =   45
      Top             =   3000
      Width           =   1695
   End
   Begin Label lbld 
      BackStyle       =   0
      Caption         =   "Duranium Needed:"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   3600
      TabIndex        =   46
      Top             =   2640
      Width           =   1695
   End
   Begin Label Label3 
      BackStyle       =   0
      Caption         =   "Explosive Power:"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H000000FF&
      Height          =   255
      Left            =   3840
      TabIndex        =   47
      Top             =   2160
      Width           =   1455
   End
   Begin Label Label2 
      BackStyle       =   0
      Caption         =   "Kill Power:"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H000000FF&
      Height          =   255
      Left            =   3840
      TabIndex        =   48
      Top             =   1800
      Width           =   975
   End
   Begin Label lblT 
      BackStyle       =   0
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FFFF&
      Height          =   255
      Index           =   1
      Left            =   960
      TabIndex        =   57
      Top             =   120
      Width           =   2055
   End
   Begin Image imgFish 
      Height          =   1425
      Left            =   4080
      Top             =   120
      Width           =   1695
   End
   Begin Label lblMoney 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   1560
      TabIndex        =   56
      Top             =   5280
      Width           =   1095
   End
   Begin Label lblEleM 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   1560
      TabIndex        =   55
      Top             =   4920
      Width           =   1095
   End
   Begin Label lblEleT 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   1560
      TabIndex        =   54
      Top             =   4560
      Width           =   1095
   End
   Begin Label lblEleD 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   255
      Left            =   1560
      TabIndex        =   53
      Top             =   4200
      Width           =   1095
   End
   Begin Label Label37 
      BackStyle       =   0
      Caption         =   "Megacredits:"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Left            =   240
      TabIndex        =   52
      Top             =   5280
      Width           =   1215
   End
   Begin Label Label36 
      BackStyle       =   0
      Caption         =   "Molybdenum:"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Left            =   240
      TabIndex        =   51
      Top             =   4920
      Width           =   1215
   End
   Begin Label Label35 
      BackStyle       =   0
      Caption         =   "Tritanium:"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Left            =   240
      TabIndex        =   50
      Top             =   4560
      Width           =   1215
   End
   Begin Label Label34 
      BackStyle       =   0
      Caption         =   "Duranium:"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Left            =   240
      TabIndex        =   49
      Top             =   4200
      Width           =   1215
   End
   Begin Line Line1 
      BorderColor     =   &H00FF0000&
      BorderWidth     =   4
      X1              =   232
      X2              =   312
      Y1              =   288
      Y2              =   288
   End
   Begin Label lblF 
      BackStyle       =   0
      Caption         =   "Fighter Craft"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FFFF&
      Height          =   255
      Left            =   960
      TabIndex        =   37
      Top             =   3840
      Width           =   1935
   End
   Begin Label lblT 
      BackStyle       =   0
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FFFF&
      Height          =   255
      Index           =   10
      Left            =   960
      TabIndex        =   36
      Top             =   3360
      Width           =   2100
   End
   Begin Label lblT 
      BackStyle       =   0
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FFFF&
      Height          =   255
      Index           =   9
      Left            =   960
      TabIndex        =   35
      Top             =   3000
      Width           =   2100
   End
   Begin Label lblT 
      BackStyle       =   0
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FFFF&
      Height          =   255
      Index           =   8
      Left            =   960
      TabIndex        =   34
      Top             =   2640
      Width           =   2100
   End
   Begin Label lblT 
      BackStyle       =   0
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FFFF&
      Height          =   255
      Index           =   7
      Left            =   960
      TabIndex        =   33
      Top             =   2280
      Width           =   2100
   End
   Begin Label lblT 
      BackStyle       =   0
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FFFF&
      Height          =   255
      Index           =   6
      Left            =   960
      TabIndex        =   32
      Top             =   1920
      Width           =   2100
   End
   Begin Label lblT 
      BackStyle       =   0
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FFFF&
      Height          =   255
      Index           =   5
      Left            =   960
      TabIndex        =   31
      Top             =   1560
      Width           =   2100
   End
   Begin Label lblT 
      BackStyle       =   0
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FFFF&
      Height          =   255
      Index           =   4
      Left            =   960
      TabIndex        =   30
      Top             =   1200
      Width           =   2100
   End
   Begin Label lblT 
      BackStyle       =   0
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FFFF&
      Height          =   255
      Index           =   3
      Left            =   960
      TabIndex        =   29
      Top             =   840
      Width           =   2100
   End
   Begin Label lblT 
      BackStyle       =   0
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FFFF&
      Height          =   255
      Index           =   2
      Left            =   960
      TabIndex        =   28
      Top             =   480
      Width           =   2100
   End
   Begin Label lblFighter 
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
      Left            =   240
      TabIndex        =   26
      Top             =   3840
      Width           =   600
   End
   Begin Label lblTorp 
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
      Index           =   1
      Left            =   240
      TabIndex        =   17
      Top             =   120
      Width           =   600
   End
   Begin Label lblTorp 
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
      Index           =   9
      Left            =   240
      TabIndex        =   25
      Top             =   3000
      Width           =   600
   End
   Begin Label lblTorp 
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
      Index           =   8
      Left            =   240
      TabIndex        =   24
      Top             =   2640
      Width           =   600
   End
   Begin Label lblTorp 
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
      Index           =   7
      Left            =   240
      TabIndex        =   23
      Top             =   2280
      Width           =   600
   End
   Begin Label lblTorp 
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
      Index           =   6
      Left            =   240
      TabIndex        =   22
      Top             =   1920
      Width           =   600
   End
   Begin Label lblTorp 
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
      Index           =   5
      Left            =   240
      TabIndex        =   21
      Top             =   1560
      Width           =   600
   End
   Begin Label lblTorp 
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
      Index           =   4
      Left            =   240
      TabIndex        =   20
      Top             =   1200
      Width           =   600
   End
   Begin Label lblTorp 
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
      Index           =   3
      Left            =   240
      TabIndex        =   19
      Top             =   840
      Width           =   600
   End
   Begin Label lblTorp 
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
      Index           =   2
      Left            =   240
      TabIndex        =   18
      Top             =   480
      Width           =   600
   End
   Begin Label lblTorp 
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
      Index           =   10
      Left            =   240
      TabIndex        =   0
      Top             =   3360
      Width           =   600
   End
End
' --------------------------------------------------------------------------
' MAKETORP.FRM - Starbase torpedo tube and torpedo construction dialog
' --------------------------------------------------------------------------
DefInt A-Z
Dim mi1C As Integer
Dim mVa1E(10) As Integer
Dim mVa34 As Integer
Dim mVa36 As Long
Dim mVa3A As Long
Dim mVa3E As Long
Dim mVa42 As Long
Dim mVa46 As Integer
' Sub BuyTp - Buy Tp
Sub BuyTp (pAr2 As Integer)

   For iV1 = 1 To pAr2
      If mVa46 > 0 Then
         iV3 = gu118E(mVa46).Cost
         If mVa36 > 0 Then
            If mVa3A > 0 Then
               If mVa3E > 0 Then
                  If mVa42 >= iV3 Then
                     mVa36 = mVa36 - 1
                     mVa3A = mVa3A - 1
                     mVa3E = mVa3E - 1
                     mVa42 = mVa42 - iV3
                     mVa1E(mVa46) = mVa1E(mVa46) + 1
                  End If
               End If
            End If
         End If
      Else
         If mVa3A > 2 Then
            If mVa3E > 1 Then
               If mVa42 >= 100 And mVa34 < 60 Then
                  mVa3A = mVa3A - 3
                  mVa3E = mVa3E - 2
                  mVa42 = mVa42 - 100
                  mVa34 = mVa34 + 1
               End If
            End If
         End If
      End If
   Next iV1
   If mVa46 > 0 Then
      lblTorp(mVa46).Caption = Str(mVa1E(mVa46))
   Else
      lblFighter.Caption = Str(mVa34)
   End If
   lblEleD.Caption = Str(mVa36)
   lblEleT.Caption = Str(mVa3A)
   lblEleM.Caption = Str(mVa3E)
   lblMoney.Caption = Str(mVa42)
   frmSbase.lblMoney.Caption = "MC: " + ZFmt(Str(mVa42))
   If mVa42 < Base1.ETech * 100 Or Base1.ETech >= giGa11D8 Then
      frmSbase.cmdE.Enabled = False
   Else
      frmSbase.cmdE.Enabled = True
   End If
   If mVa42 < Base1.HTech * 100 Or Base1.HTech >= giGa11D8 Then
      frmSbase.cmdH.Enabled = False
   Else
      frmSbase.cmdH.Enabled = True
   End If
   If mVa42 < Base1.TTech * 100 Or Base1.TTech >= giGa11D8 Then
      frmSbase.cmdT.Enabled = False
   Else
      frmSbase.cmdT.Enabled = True
   End If
   If mVa42 < Base1.BTech * 100 Or Base1.BTech >= giGa11D8 Then
      frmSbase.cmdW.Enabled = False
   Else
      frmSbase.cmdW.Enabled = True
   End If
End Sub

Sub cmdB1_Click ()
   BuyTp 1
End Sub

Sub cmdB10_Click ()
   BuyTp 10
End Sub

Sub cmdB100_Click ()
   BuyTp 100
End Sub

Sub cmdClose_Click ()
   For iV1 = 1 To 10
      Base1.TorpStored(iV1) = mVa1E(iV1)
   Next iV1
   Base1.Fightr = mVa34
   Plan1.Dura = mVa36
   Plan1.Trit = mVa3A
   Plan1.Moly = mVa3E
   Plan1.Money = mVa42
   If giGa111A > 0 Then
      XLoadBaseD giGa1102(giGa111A)
      UpdPlanData2 giGa111A
      gsG1B02 = " Blue 1"
      WarnBase giGa1146(giGa111A)
   End If
   If Stat(7) = 1 Then gi1D92 = 1
   Unload frmMakeTorp
End Sub

Sub cmdHelp_Click ()
   If mVa46 > 0 Then
      DoHp Torpedo_Construction
   Else
      DoHp Fighters
   End If
End Sub

Sub cmdUndo_Click ()
   ShowTorpBuy
End Sub

' Function CountAvail - Count Avail
Function CountAvail% ()
   Select Case gi10EA
      Case 1
         iV1 = 34
      Case 2
         iV1 = 81
      Case 3, 4
         iV1 = 82
      Case 5
         iV1 = 80
      Case 5
         iV1 = 80
      Case 6
         iV1 = 92
      Case 7
         iV1 = 96
      Case 8
         iV1 = 111
      Case 9
         iV1 = 125
      Case 10
         iV1 = 130
      Case 11
         iV1 = 145
   End Select
   CountAvail = iV1
End Function

Sub Form_KeyPress (KeyAscii As Integer)
    s1$ = LCase(Chr$(KeyAscii))
    Select Case s1$
       Case "h"
          cmdHelp = True
       Case "u"
          cmdUndo = True
       Case "g"
          cmdClose = True
    End Select
End Sub

Sub Form_Load ()
   If Stat(14) <> 0 Then
      Unload frmMakeShip
      Stat(14) = 0
   End If
   frmMakeTorp.Move frmMakeShip.Left, frmMakeShip.Top
   s1$ = gsGa11F2 + "bmp\vpl" + Trim(Str(CountAvail())) + ".BMP"
   If giG1B06 = False Then imgFish.Picture = LoadPicture(s1$)
   mi1C = 2
   optTorp(0).Value = True
   For iV1 = 1 To 10
      lblT(iV1) = gu118E(iV1).Nm
      If Base1.TTech >= gu118E(iV1).Tech Then
         optTorp(iV1).Enabled = True
      Else
         optTorp(iV1).Enabled = False
      End If
   Next iV1
   ShowTorpBuy
End Sub

Sub Form_Unload (Cancel As Integer)
   For iV1 = 1 To 10
      Base1.TorpStored(iV1) = mVa1E(iV1)
   Next iV1
   Base1.Fightr = mVa34
   Plan1.Dura = mVa36
   Plan1.Trit = mVa3A
   Plan1.Moly = mVa3E
   Plan1.Money = mVa42
   If giGa111A > 0 Then
      gsG1B02 = " Blue 28"
      WarnBase giGa1146(giGa111A)
      XLoadBaseD giGa1102(giGa111A)
      UpdPlanData2 giGa111A
   End If
   Set frmMakeTorp = Nothing
End Sub

Sub lblF_Click ()
   optTorp(0).Value = True
End Sub

Sub lblFighter_Click ()
   optTorp(0).Value = True
End Sub

Sub lblT_Click (Index As Integer)
   If gu118E(Index).Tech <= Base1.TTech Then
      optTorp(Index).Value = True
   End If
End Sub

Sub lblTorp_Click (Index As Integer)
   If gu118E(Index).Tech <= Base1.TTech Then
      optTorp(Index).Value = True
   End If
End Sub

Sub optTorp_Click (Index As Integer)
   If Index = 0 Then
      UpdCost 0
   Else
      If Index > 0 And Index < 11 Then
         i2 = gu118E(Index).Tech
         If i2 <= Base1.TTech Then
            UpdCost Index
         Else
            If i2 > 0 Then
               optTorp(i2).Value = True
            End If
         End If
      End If
   End If
End Sub

' Sub ShowTorpBuy - Show Torp Buy
Sub ShowTorpBuy ()
   For iV1 = 1 To 10
      mVa1E(iV1) = Base1.TorpStored(iV1)
      lblTorp(iV1).Caption = Str(mVa1E(iV1))
      If gu118E(iV1).Tech <= Base1.TTech Then
         optTorp(iV1).Enabled = True
         optTorp(iV1).ForeColor = QBColor(10)
         lblT(iV1).ForeColor = QBColor(14)
      Else
         optTorp(iV1).Enabled = False
         optTorp(iV1).ForeColor = QBColor(8)
         lblT(iV1).ForeColor = QBColor(8)
      End If
   Next iV1
   mVa34 = Base1.Fightr
   mVa36 = Plan1.Dura
   mVa3A = Plan1.Trit
   mVa3E = Plan1.Moly
   mVa42 = Plan1.Money
   lblFighter.Caption = Str(mVa34)
   lblEleD.Caption = Str(mVa36)
   lblEleT.Caption = Str(mVa3A)
   lblEleM.Caption = Str(mVa3E)
   lblMoney.Caption = Str(mVa42)
   frmSbase.cmdUpDateTech = True
   frmSbase.lblMoney.Caption = "MC: " + ZFmt(Str(mVa42))
End Sub

' Sub UpdCost - Upd Cost
Sub UpdCost (pi1 As Integer)
   If pi1 > 0 And pi1 < 11 Then
      If gu118E(pi1).Tech > Base1.TTech Then Exit Sub
      lblKill.Caption = Str(gu118E(pi1).Kill) + " gw"
      lblExplosive.Caption = Str(gu118E(pi1).Destr) + " gw"
      lblNeedMoney.Caption = Str(gu118E(pi1).Cost) + " mc"
      If mi1C = 2 Then
         lblNeedEleD.Caption = "1 kt"
         lblNeedEleT.Caption = "1 kt"
         lblNeedEleM.Caption = "1 kt"
         s1$ = gsGa11F2 + "bmp\torp.bmp"
         imgFish.Picture = LoadPicture(s1$)
         mi1C = 1
      End If
      mVa46 = pi1
   End If
   If pi1 = 0 Then
      lblNeedEleD.Caption = "0 kt"
      lblNeedEleT.Caption = "3 kt"
      lblNeedEleM.Caption = "2 kt"
      lblKill.Caption = "1 gw"
      lblExplosive.Caption = "1 gw"
      lblNeedMoney.Caption = "100 mc"
      s1$ = gsGa11F2 + "bmp\vpl" + Trim(Str(CountAvail())) + ".bmp"
      If giG1B06 = False Then imgFish.Picture = LoadPicture(s1$)
      mi1C = 2
      mVa46 = 0
   End If
   Line2.Y2 = optTorp(pi1).Top
   Shape1.Top = optTorp(pi1).Top
End Sub

