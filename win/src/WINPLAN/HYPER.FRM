VERSION 2.00
Begin Form frmHyper 
   BackColor       =   &H00FF8080&
   BorderStyle     =   3
   Caption         =   "HYP Calculation"
   ClientHeight    =   4335
   ClientLeft      =   60
   ClientTop       =   360
   ClientWidth     =   2760
   ClipControls    =   0
   Height          =   4740
   Icon            =   HYPER.FRX:0000
   KeyPreview      =   -1
   Left            =   0
   LinkTopic       =   "Form1"
   MaxButton       =   0
   MinButton       =   0
   ScaleMode       =   1
   Top             =   15
   Width           =   2880
   Begin SSCommand cmdClose 
      Height          =   615
      Left            =   600
      Picture         =   HYPER.FRX:0302
      TabIndex        =   3
      Top             =   3600
      Width           =   1455
   End
   Begin CommandButton cmdEnter 
      Caption         =   "&Set Course"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "MS Sans Serif"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   495
      Left            =   120
      TabIndex        =   1
      Top             =   3000
      Width           =   2535
   End
   Begin ListBox lstPlanet 
      Height          =   2760
      Left            =   120
      TabIndex        =   0
      Top             =   120
      Width           =   2535
   End
   Begin Label lblNO 
      Alignment       =   2
      BackColor       =   &H000000FF&
      Caption         =   "No planets in hyperjump range"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "MS Sans Serif"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H00000000&
      Height          =   1215
      Left            =   120
      TabIndex        =   2
      Top             =   600
      Width           =   2535
   End
End
' --------------------------------------------------------------------------
' HYPER.FRM - Hyperjump target coordinate entry dialog
' --------------------------------------------------------------------------
DefInt A-Z
Sub cmdClose_Click ()
   If Stat(7) = 1 Then gi1D92 = 1
   Unload frmHyper
End Sub

Sub cmdEnter_Click ()
















   iVal1 = lstPlanet.ListIndex
   If iVal1 > -1 Then
      sTex1$ = lstPlanet.List(iVal1)
      iVal2 = Val(Mid(sTex1$, 2, 3))
   End If
   If iVal2 > 0 Then
      fVal1! = giGa104C(iVal2) - guDA4.XPosn
      fVal2! = giGa1062(iVal2) - guDA4.YPosn
      guDA4.XDis = Int(fVal1!)
      guDA4.YDis = Int(fVal2!)
      MapPickPt 1
      iVal3 = giGa11E2
      iVa4 = 0
      WDrawSh
      ShowOrbitLs
      iVa4 = iVal3
      giG134E(giGa1118) = guDA4.XDis
      giG1364(giGa1118) = guDA4.YDis
      If Stat(7) = 1 Then
         MapBlue
         MapBx 1
      End If
      Sig 2
   End If
   cmdClose = True
End Sub

Sub Form_Activate ()
   lstPlanet.Clear
   lstPlanet.Visible = True
   lblNO.Visible = False
   fVal1! = 350 ^ 2
   For iVal1 = 1 To 500
      fVal2! = giGa104C(iVal1) - guDA4.XPosn
      fVa3! = giGa1062(iVal1) - guDA4.YPosn
      fVa4! = Abs(fVal2! ^ 2 + fVa3! ^ 2 - fVal1!)
      If fVa4! < 20000 Then
         fVa4! = Abs(Sqr(fVal2! ^ 2 + fVa3! ^ 2) - 350)
         If fVa4! < 2 Then
            sTex1$ = "(" + Right$("00" + Trim(Str(iVal1)), 3) + ") " + SClip(iVal1)
            lstPlanet.AddItem sTex1$
            iVal2 = 1
         End If
      End If
   Next iVal1
   If iVal2 = 0 Then
      lblNO.Visible = True
      lstPlanet.Visible = False
   End If
   FormActive = 1
End Sub

Sub Form_KeyPress (KeyAscii As Integer)
   sTex1$ = LCase(Chr$(KeyAscii))
   If KeyAscii = 13 Then sTex1$ = "s"
   Select Case sTex1$
      Case "g"
         cmdClose = True
      Case "s"
         cmdEnter = True
   End Select
End Sub

Sub lstPlanet_DblClick ()
   cmdEnter = True
End Sub

