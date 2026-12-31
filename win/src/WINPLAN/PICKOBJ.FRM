VERSION 2.00
Begin Form frmPickOBJ 
   BackColor       =   &H00C0C0C0&
   BorderStyle     =   3
   Caption         =   "Map Objects"
   ClientHeight    =   2760
   ClientLeft      =   75
   ClientTop       =   360
   ClientWidth     =   4845
   Height          =   3165
   Icon            =   PICKOBJ.FRX:0000
   KeyPreview      =   -1
   Left            =   15
   LinkTopic       =   "Form1"
   MaxButton       =   0
   MinButton       =   0
   ScaleMode       =   3
   Top             =   15
   Width           =   4965
   Begin SSCommand cmdClose 
      Height          =   495
      Left            =   3240
      Picture         =   PICKOBJ.FRX:0302
      TabIndex        =   2
      Top             =   2160
      Width           =   1335
   End
   Begin CommandButton cmdOK 
      Caption         =   "&OK"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Left            =   120
      TabIndex        =   1
      Top             =   2280
      Width           =   1455
   End
   Begin ListBox lstOBJ 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Courier New"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   1920
      Left            =   120
      TabIndex        =   0
      Top             =   120
      Width           =   4455
   End
End
' --------------------------------------------------------------------------
' PICKOBJ.FRM - Overlapping starmap object disambiguation dialog
' --------------------------------------------------------------------------
DefLng A-Z
Sub cmdClose_Click ()
   If Stat(7) = 1 Then gi1D92 = 1
   Unload frmPickOBJ
End Sub

Sub cmdOK_Click ()
   ShowObjs
End Sub

Sub Form_Activate ()
    Dim iVa1 As Integer





   lstOBJ.Clear
   For iVa1 = 1 To 500
    Dim lVa1 As Long
    Dim lVa2 As Long
      lVa1 = Cx
      lVa1 = Abs(lVa1 - giGa104C(iVa1))
      If lVa1 < 100 Then
         lVa2 = Cy
         lVa2 = Abs(lVa2 - giGa1062(iVa1))
         If lVa2 < 100 Then
            lV3 = lVa1 ^ 2 + lVa2 ^ 2
            If lV3 < 285 Then
               sT1$ = "p" + Right$("00" + Trim(Str(iVa1)), 3) + "  " + SClip(iVa1)
               lstOBJ.AddItem sT1$
            End If
         End If
      End If
   Next iVa1
   For iVa1 = 1 To giG1D70
      lVa1 = Cx
      lVa1 = Abs(lVa1 - giGa1092(iVa1))
      If lVa1 < 100 Then
         lVa2 = Cy
         lVa2 = Abs(lVa2 - giGa10A8(iVa1))
         If lVa2 < 100 Then
            lV3 = lVa1 ^ 2 + lVa2 ^ 2
            If lV3 < 285 Then
               sT1$ = "s" + Right$("00" + Trim(Str(iVa1)), 3) + "  " + ObjNm(iVa1)
               lstOBJ.AddItem sT1$
            End If
         End If
      End If
   Next iVa1
   If frmChartPan.chkMine = True Then
      For iVa1 = 1 To giG1D6E
         lVa1 = Cx
         lVa1 = Abs(lVa1 - giG12DE(iVa1)) - Cnt13A(iVa1)
         If lVa1 < Cnt13A(iVa1) + 10 Then
            lVa2 = Cy
            lVa2 = Abs(lVa2 - giG12F4(iVa1)) - Cnt13A(iVa1)
            If lVa2 < Cnt13A(iVa1) + 10 Then
               If lVa1 < 0 Then lVa1 = 0
               If lVa2 < 0 Then lVa2 = 0
               lV3 = Sqr(lVa1 ^ 2 + lVa2 ^ 2)
               If lV3 < Cnt13A(iVa1) + 10 Then
                  sT1$ = "m" + Right$("00" + Trim(Str(iVa1)), 3) + "   Mine Field"
                  lstOBJ.AddItem sT1$
               End If
            End If
         End If
      Next iVa1
   End If
   If frmChartPan.chkION = True Then
      For iVa1 = 1 To 50
         If giG13BC(iVa1) > 0 Then
            lVa1 = Cx
            lVa1 = Abs(lVa1 - giG137A(iVa1)) - giG13A6(iVa1)
            If lVa1 < giG13A6(iVa1) + 10 Then
               lVa2 = Cy
               lVa2 = Abs(lVa2 - giG1390(iVa1)) - giG13A6(iVa1)
               If lVa2 < giG13A6(iVa1) + 10 Then
                  If lVa1 < 0 Then lVa1 = 0
                  If lVa2 < 0 Then lVa2 = 0
                  lV3 = Sqr(lVa1 ^ 2 + lVa2 ^ 2)
                  If lV3 < giG13A6(iVa1) + 10 Then
                     sT1$ = "i" + Right$("00" + Trim(Str(iVa1)), 3) + "   Ion Storm"
                     lstOBJ.AddItem sT1$
                  End If
               End If
            End If
         End If
      Next iVa1
   End If
   If frmChartPan.chkBoom = True Then
      For iVa1 = 1 To 50
         lVa1 = Cx
         lVa1 = Abs(lVa1 - giG142A(iVa1))
         If lVa1 < 100 Then
            lVa2 = Cy
            lVa2 = Abs(lVa2 - giG1440(iVa1))
            If lVa2 < 100 Then
               lV3 = lVa1 ^ 2 + lVa2 ^ 2
               If lV3 < 285 Then
                  sT1$ = "x" + Right$("00" + Trim(Str(iVa1)), 3) + "   Explosion"
                  lstOBJ.AddItem sT1$
               End If
            End If
         End If
      Next iVa1
   End If
   For iVa1 = 1 To ObjN
      If Objs(iVa1).ObjTyp > 0 Then
         lVa1 = Cx
         lVa1 = Abs(lVa1 - Objs(iVa1).X)
         If lVa1 < 100 Then
            lVa2 = Cy
            lVa2 = Abs(lVa2 - Objs(iVa1).Y)
            If lVa2 < 100 Then
               lV3 = lVa1 ^ 2 + lVa2 ^ 2
               If lV3 < 285 Then
                  sT1$ = "u" + Right$("00" + Trim(Str(iVa1)), 3) + "  " + Objs(iVa1).Nm
                  lstOBJ.AddItem sT1$
               End If
            End If
         End If
      End If
   Next iVa1
   lstOBJ.Selected(0) = True
End Sub

Sub Form_KeyPress (KeyAscii As Integer)
   sT1$ = LCase(Chr$(KeyAscii))
   Select Case sT1$
      Case "o"
         cmdOK = True
      Case "g"
         cmdClose = True
   End Select
   If KeyAscii = 13 Then cmdOK = True
End Sub

Sub Form_Load ()
   frmPickOBJ.Move frmChartPan.Left, frmChartPan.Top
End Sub

Sub Form_Unload (Cancel As Integer)
   Set frmPickOBJ = Nothing
End Sub

Sub lstOBJ_DblClick ()
  ShowObjs
End Sub

' Sub ShowObjs - Show Objs
Sub ShowObjs ()
   lVa1 = lstOBJ.ListIndex
   If lVa1 > -1 Then
      sT1$ = lstOBJ.List(lVa1)
      lVa2 = Val(Mid(sT1$, 2, 3))
      If lVa2 > 0 Then
         SelP = 0
         SelS = 0
         SelE = 0
         SelX = 0
         SelM = 0
         SelU = 0
         Select Case Left(sT1$, 1)
            Case "p"
               SelP = lVa2
            Case "i"
               SelS = lVa2
            Case "s"
               SelE = lVa2
            Case "x"
               SelX = lVa2
            Case "m"
               SelM = lVa2
            Case "u"
               SelU = lVa2
         End Select
      End If
   End If
   Unload frmPickOBJ
End Sub

