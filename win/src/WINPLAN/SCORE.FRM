VERSION 2.00
Begin Form frmScore 
   BackColor       =   &H00C0C0C0&
   BorderStyle     =   3
   Caption         =   "Score"
   ClientHeight    =   4995
   ClientLeft      =   105
   ClientTop       =   375
   ClientWidth     =   6585
   ClipControls    =   0
   Height          =   5400
   Icon            =   SCORE.FRX:0000
   KeyPreview      =   -1
   Left            =   45
   LinkTopic       =   "Form2"
   MaxButton       =   0
   MinButton       =   0
   ScaleMode       =   3
   Top             =   30
   Width           =   6705
   Begin SSCommand cmdClose 
      Height          =   495
      Left            =   5640
      Picture         =   SCORE.FRX:0302
      TabIndex        =   73
      Top             =   4440
      Width           =   855
   End
   Begin Label Label9 
      Alignment       =   1
      BackColor       =   &H00C0C0C0&
      Caption         =   "Total Ships In Game:"
      Height          =   255
      Left            =   1560
      TabIndex        =   81
      Top             =   4560
      Width           =   2175
   End
   Begin Label lblTShips 
      Alignment       =   2
      BackColor       =   &H00000000&
      ForeColor       =   &H000000FF&
      Height          =   255
      Left            =   3840
      TabIndex        =   80
      Top             =   4560
      Width           =   975
   End
   Begin Label Label7 
      Alignment       =   1
      BackStyle       =   0
      Caption         =   "Totals:"
      Height          =   255
      Left            =   1080
      TabIndex        =   79
      Top             =   3840
      Width           =   1575
   End
   Begin Label lblTFreighters 
      Alignment       =   2
      BackColor       =   &H00000000&
      ForeColor       =   &H000000FF&
      Height          =   255
      Left            =   5760
      TabIndex        =   78
      Top             =   3840
      Width           =   615
   End
   Begin Label lblTWAR 
      Alignment       =   2
      BackColor       =   &H00000000&
      ForeColor       =   &H000000FF&
      Height          =   255
      Left            =   5040
      TabIndex        =   77
      Top             =   3840
      Width           =   615
   End
   Begin Label lblTBases 
      Alignment       =   2
      BackColor       =   &H00000000&
      ForeColor       =   &H000000FF&
      Height          =   255
      Left            =   4320
      TabIndex        =   76
      Top             =   3840
      Width           =   615
   End
   Begin Label lblTPlanets 
      Alignment       =   2
      BackColor       =   &H00000000&
      ForeColor       =   &H000000FF&
      Height          =   255
      Left            =   3600
      TabIndex        =   75
      Top             =   3840
      Width           =   615
   End
   Begin Label lblTScore 
      Alignment       =   2
      BackColor       =   &H00000000&
      ForeColor       =   &H000000FF&
      Height          =   255
      Left            =   2760
      TabIndex        =   74
      Top             =   3840
      Width           =   735
   End
   Begin Label lblTurnNumber 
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
      TabIndex        =   66
      Top             =   3480
      Width           =   735
   End
   Begin Label Label2 
      BackStyle       =   0
      Caption         =   "Turn Number:"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   255
      Left            =   240
      TabIndex        =   72
      Top             =   3480
      Width           =   1215
   End
   Begin Label Label62 
      Alignment       =   2
      BackStyle       =   0
      Caption         =   "Freighters"
      Height          =   255
      Left            =   5640
      TabIndex        =   71
      Top             =   360
      Width           =   855
   End
   Begin Label Label61 
      Alignment       =   2
      BackStyle       =   0
      Caption         =   "War Ships"
      Height          =   255
      Left            =   4680
      TabIndex        =   70
      Top             =   120
      Width           =   1455
   End
   Begin Label Label60 
      Alignment       =   2
      BackStyle       =   0
      Caption         =   "Bases"
      Height          =   255
      Left            =   4200
      TabIndex        =   69
      Top             =   360
      Width           =   855
   End
   Begin Label Label59 
      Alignment       =   2
      BackStyle       =   0
      Caption         =   "Planets"
      Height          =   255
      Left            =   3480
      TabIndex        =   68
      Top             =   120
      Width           =   855
   End
   Begin Label Label58 
      Alignment       =   2
      BackStyle       =   0
      Caption         =   "Score"
      Height          =   255
      Left            =   2640
      TabIndex        =   67
      Top             =   360
      Width           =   975
   End
   Begin Label lblFre 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Index           =   11
      Left            =   5760
      TabIndex        =   65
      Top             =   3000
      Width           =   615
   End
   Begin Label lblWar 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Index           =   11
      Left            =   5040
      TabIndex        =   64
      Top             =   3000
      Width           =   615
   End
   Begin Label lblBase 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Index           =   11
      Left            =   4320
      TabIndex        =   63
      Top             =   3000
      Width           =   615
   End
   Begin Label lblPlan 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Index           =   11
      Left            =   3600
      TabIndex        =   62
      Top             =   3000
      Width           =   615
   End
   Begin Label lblFre 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Index           =   10
      Left            =   5760
      TabIndex        =   61
      Top             =   2760
      Width           =   615
   End
   Begin Label lblWar 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Index           =   10
      Left            =   5040
      TabIndex        =   60
      Top             =   2760
      Width           =   615
   End
   Begin Label lblBase 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Index           =   10
      Left            =   4320
      TabIndex        =   59
      Top             =   2760
      Width           =   615
   End
   Begin Label lblPlan 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Index           =   10
      Left            =   3600
      TabIndex        =   58
      Top             =   2760
      Width           =   615
   End
   Begin Label lblFre 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Index           =   9
      Left            =   5760
      TabIndex        =   57
      Top             =   2520
      Width           =   615
   End
   Begin Label lblWar 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Index           =   9
      Left            =   5040
      TabIndex        =   56
      Top             =   2520
      Width           =   615
   End
   Begin Label lblBase 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Index           =   9
      Left            =   4320
      TabIndex        =   55
      Top             =   2520
      Width           =   615
   End
   Begin Label lblPlan 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Index           =   9
      Left            =   3600
      TabIndex        =   54
      Top             =   2520
      Width           =   615
   End
   Begin Label lblFre 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Index           =   8
      Left            =   5760
      TabIndex        =   53
      Top             =   2280
      Width           =   615
   End
   Begin Label lblWar 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Index           =   8
      Left            =   5040
      TabIndex        =   52
      Top             =   2280
      Width           =   615
   End
   Begin Label lblBase 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Index           =   8
      Left            =   4320
      TabIndex        =   51
      Top             =   2280
      Width           =   615
   End
   Begin Label lblPlan 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Index           =   8
      Left            =   3600
      TabIndex        =   50
      Top             =   2280
      Width           =   615
   End
   Begin Label lblFre 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Index           =   7
      Left            =   5760
      TabIndex        =   49
      Top             =   2040
      Width           =   615
   End
   Begin Label lblWar 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Index           =   7
      Left            =   5040
      TabIndex        =   48
      Top             =   2040
      Width           =   615
   End
   Begin Label lblBase 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Index           =   7
      Left            =   4320
      TabIndex        =   47
      Top             =   2040
      Width           =   615
   End
   Begin Label lblPlan 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Index           =   7
      Left            =   3600
      TabIndex        =   46
      Top             =   2040
      Width           =   615
   End
   Begin Label lblFre 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Index           =   6
      Left            =   5760
      TabIndex        =   45
      Top             =   1800
      Width           =   615
   End
   Begin Label lblWar 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Index           =   6
      Left            =   5040
      TabIndex        =   44
      Top             =   1800
      Width           =   615
   End
   Begin Label lblBase 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Index           =   6
      Left            =   4320
      TabIndex        =   43
      Top             =   1800
      Width           =   615
   End
   Begin Label lblPlan 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Index           =   6
      Left            =   3600
      TabIndex        =   42
      Top             =   1800
      Width           =   615
   End
   Begin Label lblFre 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Index           =   5
      Left            =   5760
      TabIndex        =   41
      Top             =   1560
      Width           =   615
   End
   Begin Label lblWar 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Index           =   5
      Left            =   5040
      TabIndex        =   40
      Top             =   1560
      Width           =   615
   End
   Begin Label lblBase 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Index           =   5
      Left            =   4320
      TabIndex        =   39
      Top             =   1560
      Width           =   615
   End
   Begin Label lblPlan 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Index           =   5
      Left            =   3600
      TabIndex        =   38
      Top             =   1560
      Width           =   615
   End
   Begin Label lblFre 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Index           =   4
      Left            =   5760
      TabIndex        =   37
      Top             =   1320
      Width           =   615
   End
   Begin Label lblWar 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Index           =   4
      Left            =   5040
      TabIndex        =   36
      Top             =   1320
      Width           =   615
   End
   Begin Label lblBase 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Index           =   4
      Left            =   4320
      TabIndex        =   35
      Top             =   1320
      Width           =   615
   End
   Begin Label lblPlan 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Index           =   4
      Left            =   3600
      TabIndex        =   34
      Top             =   1320
      Width           =   615
   End
   Begin Label lblFre 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Index           =   3
      Left            =   5760
      TabIndex        =   33
      Top             =   1080
      Width           =   615
   End
   Begin Label lblWar 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Index           =   3
      Left            =   5040
      TabIndex        =   32
      Top             =   1080
      Width           =   615
   End
   Begin Label lblBase 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Index           =   3
      Left            =   4320
      TabIndex        =   31
      Top             =   1080
      Width           =   615
   End
   Begin Label lblPlan 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Index           =   3
      Left            =   3600
      TabIndex        =   30
      Top             =   1080
      Width           =   615
   End
   Begin Label lblFre 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Index           =   2
      Left            =   5760
      TabIndex        =   29
      Top             =   840
      Width           =   615
   End
   Begin Label lblWar 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Index           =   2
      Left            =   5040
      TabIndex        =   28
      Top             =   840
      Width           =   615
   End
   Begin Label lblBase 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Index           =   2
      Left            =   4320
      TabIndex        =   27
      Top             =   840
      Width           =   615
   End
   Begin Label lblPlan 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Index           =   2
      Left            =   3600
      TabIndex        =   26
      Top             =   840
      Width           =   615
   End
   Begin Label lblFre 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Index           =   1
      Left            =   5760
      TabIndex        =   25
      Top             =   600
      Width           =   615
   End
   Begin Label lblWar 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Index           =   1
      Left            =   5040
      TabIndex        =   24
      Top             =   600
      Width           =   615
   End
   Begin Label lblBase 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Index           =   1
      Left            =   4320
      TabIndex        =   23
      Top             =   600
      Width           =   615
   End
   Begin Label lblPlan 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Index           =   1
      Left            =   3600
      TabIndex        =   22
      Top             =   600
      Width           =   615
   End
   Begin Label lblScore 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FFFF&
      Height          =   255
      Index           =   10
      Left            =   2760
      TabIndex        =   21
      Top             =   2760
      Width           =   735
   End
   Begin Label lblScore 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FFFF&
      Height          =   255
      Index           =   9
      Left            =   2760
      TabIndex        =   20
      Top             =   2520
      Width           =   735
   End
   Begin Label lblScore 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FFFF&
      Height          =   255
      Index           =   8
      Left            =   2760
      TabIndex        =   19
      Top             =   2280
      Width           =   735
   End
   Begin Label lblScore 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FFFF&
      Height          =   255
      Index           =   7
      Left            =   2760
      TabIndex        =   18
      Top             =   2040
      Width           =   735
   End
   Begin Label lblScore 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FFFF&
      Height          =   255
      Index           =   6
      Left            =   2760
      TabIndex        =   17
      Top             =   1800
      Width           =   735
   End
   Begin Label lblScore 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FFFF&
      Height          =   255
      Index           =   5
      Left            =   2760
      TabIndex        =   16
      Top             =   1560
      Width           =   735
   End
   Begin Label lblScore 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FFFF&
      Height          =   255
      Index           =   4
      Left            =   2760
      TabIndex        =   15
      Top             =   1320
      Width           =   735
   End
   Begin Label lblScore 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FFFF&
      Height          =   255
      Index           =   3
      Left            =   2760
      TabIndex        =   14
      Top             =   1080
      Width           =   735
   End
   Begin Label lblScore 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FFFF&
      Height          =   255
      Index           =   2
      Left            =   2760
      TabIndex        =   13
      Top             =   840
      Width           =   735
   End
   Begin Label lblScore 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FFFF&
      Height          =   255
      Index           =   1
      Left            =   2760
      TabIndex        =   12
      Top             =   600
      Width           =   735
   End
   Begin Label lblScore 
      Alignment       =   2
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FFFF&
      Height          =   255
      Index           =   11
      Left            =   2760
      TabIndex        =   11
      Top             =   3000
      Width           =   735
   End
   Begin Label lblName 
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
      Index           =   10
      Left            =   120
      TabIndex        =   10
      Top             =   2760
      Width           =   2415
   End
   Begin Label lblName 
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
      Index           =   9
      Left            =   120
      TabIndex        =   9
      Top             =   2520
      Width           =   2415
   End
   Begin Label lblName 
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
      Index           =   8
      Left            =   120
      TabIndex        =   8
      Top             =   2280
      Width           =   2415
   End
   Begin Label lblName 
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
      Index           =   7
      Left            =   120
      TabIndex        =   7
      Top             =   2040
      Width           =   2415
   End
   Begin Label lblName 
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
      Index           =   6
      Left            =   120
      TabIndex        =   6
      Top             =   1800
      Width           =   2415
   End
   Begin Label lblName 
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
      Index           =   5
      Left            =   120
      TabIndex        =   5
      Top             =   1560
      Width           =   2415
   End
   Begin Label lblName 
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
      Index           =   4
      Left            =   120
      TabIndex        =   4
      Top             =   1320
      Width           =   2415
   End
   Begin Label lblName 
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
      Index           =   3
      Left            =   120
      TabIndex        =   3
      Top             =   1080
      Width           =   2415
   End
   Begin Label lblName 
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
      Index           =   2
      Left            =   120
      TabIndex        =   2
      Top             =   840
      Width           =   2415
   End
   Begin Label lblName 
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
      Index           =   1
      Left            =   120
      TabIndex        =   1
      Top             =   600
      Width           =   2415
   End
   Begin Label lblName 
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
      Index           =   11
      Left            =   120
      TabIndex        =   0
      Top             =   3000
      Width           =   2415
   End
End
' --------------------------------------------------------------------------
' SCORE.FRM - Player scoreboard and universe standings dialog
' --------------------------------------------------------------------------
DefInt A-Z
Dim mi1A(11) As Integer
Dim mi30(11) As Integer
Dim mi46(11) As Integer
Dim mi5C(11) As Integer
Dim ml72(11) As Long
Sub cmdClose_Click ()
   Stat(19) = 0
   If Stat(7) = 1 Then gi1D92 = 1
   Unload frmScore
End Sub

Sub Form_Activate ()
   FormActive = 1
End Sub

Sub Form_KeyPress (KeyAscii As Integer)
   s1$ = LCase(Chr$(KeyAscii))
   If s1$ = "g" Then cmdClose = True
End Sub

Sub Form_Load ()
   frmScore.Move Px(19), Py(19)
   Stat(19) = 1
   ShowScores
End Sub

Sub Form_Unload (Cancel As Integer)
   Px(19) = Left
   Py(19) = Top
   Stat(19) = 0
   Set frmScore = Nothing
End Sub

' Sub ShowScores - Show Scores
Sub ShowScores ()
    Dim l6 As Long




   i1 = 19
   i2 = FreeFile
   Open gs11F6 + "GEN" + LTrim$(Str$(gi10EA)) + ".DAT" For Binary As #i2
      For i3 = 1 To 11
         Get #i2, i1, mi1A(i3)
         i1 = i1 + 2
         Get #i2, i1, mi30(i3)
         i1 = i1 + 2
         Get #i2, i1, mi46(i3)
         i1 = i1 + 2
         Get #i2, i1, mi5C(i3)
         i1 = i1 + 2
         l1& = mi1A(i3)
         l2& = mi30(i3)
         l3& = mi46(i3)
         l4& = mi5C(i3)
         ml72(i3) = l1& * 10 + l2& * 10 + l3& + l4& * 120
      Next i3
   Close #i2
   lblTurnNumber = giG1578
   For i3 = 1 To 11
      l5& = 0
      i4 = 0
      For i5 = 1 To 11
         If ml72(i5) >= 0 Then
            If ml72(i5) >= l5& Then
               i4 = i5
               l5& = ml72(i5)
            End If
         End If
      Next i5
      If i4 > 0 Then
         lblName(i3) = Tribe(i4, 3)
         lblScore(i3) = ml72(i4)
         lblPlan(i3) = mi1A(i4)
         lblBase(i3) = mi5C(i4)
         lblWar(i3) = mi30(i4)
         lblFre(i3) = mi46(i4)
         l6 = l6 + ml72(i4)
         i6 = i6 + mi1A(i4)
         i7 = i7 + mi5C(i4)
         i8 = i8 + mi30(i4)
         i9 = i9 + mi46(i4)
         ml72(i4) = -1
      End If
   Next i3
   i10 = i8 + i9
   lblTShips = Str$(i10)
   lblTScore = Str$(l6)
   lblTPlanets = Str$(i6)
   lblTBases = Str$(i7)
   lblTWAR = Str$(i8)
   lblTFreighters = Str$(i9)
End Sub

