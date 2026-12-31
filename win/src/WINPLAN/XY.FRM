VERSION 2.00
Begin Form frmXY 
   BackColor       =   &H00808080&
   BorderStyle     =   3
   Caption         =   "Enter (x,y)"
   ClientHeight    =   5850
   ClientLeft      =   120
   ClientTop       =   375
   ClientWidth     =   4890
   ClipControls    =   0
   ControlBox      =   0
   Height          =   6255
   Icon            =   XY.FRX:0000
   KeyPreview      =   -1
   Left            =   60
   LinkTopic       =   "Form1"
   MaxButton       =   0
   MinButton       =   0
   ScaleMode       =   2
   Top             =   30
   Width           =   5010
   Begin silgEdit numPlanet 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   15
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   375
      Justification   =   XY.FRX:0004
      Left            =   720
      TabIndex        =   6
      Text            =   " 1"
      Top             =   1320
      Width           =   855
   End
   Begin silgEdit numX 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   375
      Justification   =   XY.FRX:004A
      Left            =   840
      TabIndex        =   0
      Text            =   " 2,000"
      Top             =   120
      Width           =   1215
   End
   Begin silgEdit numY 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FF00&
      Height          =   375
      Justification   =   XY.FRX:0090
      Left            =   3000
      TabIndex        =   1
      Text            =   " 2,000"
      Top             =   120
      Width           =   1215
   End
   Begin CommandButton cmdCancel 
      Caption         =   "&Cancel"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   9.75
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Left            =   360
      TabIndex        =   8
      Top             =   600
      Width           =   1455
   End
   Begin ListBox lstPlanet 
      BackColor       =   &H00000000&
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      ForeColor       =   &H0000FFFF&
      Height          =   3450
      Left            =   600
      Sorted          =   -1
      TabIndex        =   7
      Top             =   2040
      Width           =   3615
   End
   Begin CommandButton cmdLock 
      BackColor       =   &H00000000&
      Caption         =   "&Lock to planet ID"
      Height          =   375
      Left            =   2280
      TabIndex        =   5
      Top             =   1320
      Width           =   1935
   End
   Begin CommandButton cmdEnter 
      Caption         =   "&Enter"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   12
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Left            =   2760
      TabIndex        =   4
      Top             =   600
      Width           =   1815
   End
   Begin Line Line2 
      BorderColor     =   &H00FF0000&
      BorderWidth     =   5
      X1              =   0
      X2              =   246
      Y1              =   90
      Y2              =   90
   End
   Begin Line Line1 
      BorderColor     =   &H00FF0000&
      BorderWidth     =   5
      X1              =   0
      X2              =   246
      Y1              =   54
      Y2              =   54
   End
   Begin Label Label2 
      Alignment       =   2
      BackColor       =   &H00808080&
      Caption         =   "Y:"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   15
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Left            =   2400
      TabIndex        =   3
      Top             =   120
      Width           =   495
   End
   Begin Label Label1 
      Alignment       =   2
      BackColor       =   &H00808080&
      Caption         =   "X:"
      FontBold        =   -1
      FontItalic      =   0
      FontName        =   "Times New Roman"
      FontSize        =   15
      FontStrikethru  =   0
      FontUnderline   =   0
      Height          =   375
      Left            =   240
      TabIndex        =   2
      Top             =   120
      Width           =   495
   End
End
' --------------------------------------------------------------------------
' XY.FRM - Direct X/Y coordinate entry dialog
' --------------------------------------------------------------------------
DefInt A-Z
Sub cmdCancel_Click ()
   If Tag = "FleetX" Then Ans = -666
   Unload frmXY
End Sub

Sub cmdEnter_Click ()
    Dim u26 As Double
    Dim dVal2 As Double
    Dim dVal1 As Double



















   If numX.Value > 3500 Then numX.Value = 3500
   If numX.Value < 0 Then numX.Value = 0
   If numY.Value > 3500 Then numY.Value = 3500
   If numY.Value < 0 Then numY.Value = 0
   If frmXY.Tag = "AuxX" Then
      guF72.XPos(Obj) = numX.Value
      guF72.YPos(Obj) = numY.Value
      giGa11FE = numX.Value
      giGa1200 = numY.Value
   End If
   If frmXY.Tag = "MainWPX" Then
      iVal1 = 0
      dVal1 = numX.Value - guDA4.XPosn
      dVal2 = numY.Value - guDA4.YPosn
      guDA4.XDis = dVal1
      guDA4.YDis = dVal2
      giG134E(giGa1118) = guDA4.XDis
      giG1364(giGa1118) = guDA4.YDis
      MapPickPt 1
      iVal2 = giGa11E2
      iVal3 = 0
      WDrawSh
      ShowOrbitLs
      iVal3 = iVal2
      If Stat(7) = 1 Then
         If frmChartPan.chkWayPoint.Value = True Then
            gi1D92 = 1
         End If
      End If
      If iVal1 = 1 Then Ans = -45
   End If
   If frmXY.Tag = "FleetX" Then
      Ans = numX.Value
      NumV = numY.Value
   End If
   lstPlanet.Clear
   Unload frmXY
End Sub

Sub cmdLock_Click ()



   iVal1 = numPlanet.Value
   If iVal1 > 0 And iVal1 < 501 Then
      numX.Value = giGa104C(iVal1)
      numY.Value = giGa1062(iVal1)
   End If
   iVal2 = -1
   iVal3 = 0
   While iVal2 = -1 And iVal3 <= 500
      sTex1$ = lstPlanet.List(iVal3)
      iVa4 = 0
      sTe2$ = ""
      For iVa5 = 1 To Len(sTex1$)
         sTe3$ = Mid$(sTex1$, iVa5, 1)
         If sTe3$ = ")" Then iVa4 = 2
         If iVa4 = 1 Then sTe2$ = sTe2$ + sTe3$
         If sTe3$ = "(" Then iVa4 = 1
      Next iVa5
      iVal1 = Val(sTe2$)
      If iVal1 = numPlanet.Value Then iVal2 = iVal3
      iVal3 = iVal3 + 1
   Wend
   If iVal2 >= 0 And iVal2 < 500 Then lstPlanet.ListIndex = iVal2
End Sub

Sub Form_Activate ()
    Dim qBu1 As String * 20
   For iVal1 = 1 To 500
      iVal2 = (iVal1 - 1) * 20 + 1
      Get #giG128A(8), iVal2, qBu1
      sTex1$ = qBu1 + " (" + Str(iVal1) + " )"
      lstPlanet.AddItem sTex1$
   Next iVal1
   numX.SetFocus
   FormActive = 1
End Sub

Sub Form_KeyPress (KeyAscii As Integer)
   sTex1$ = LCase(Chr$(KeyAscii))
End Sub

Sub Form_Unload (Cancel As Integer)
   Set frmXY = Nothing
End Sub

Sub lstPlanet_Click ()
   numPlanet.Value = lstPlanet.ListIndex
   sTex1$ = lstPlanet.List(lstPlanet.ListIndex)
   iVal1 = 0
   For iVal2 = 1 To Len(sTex1$)
      sTe2$ = Mid$(sTex1$, iVal2, 1)
      If sTe2$ = ")" Then iVal1 = 2
      If iVal1 = 1 Then sTe3$ = sTe3$ + sTe2$
      If sTe2$ = "(" Then iVal1 = 1
   Next iVal2
   iVal3 = Val(sTe3$)
   numPlanet.Value = iVal3
   numX.Value = giGa104C(iVal3)
   numY.Value = giGa1062(iVal3)
End Sub

Sub numPlanet_GotFocus ()
   numPlanet.SelStart = 0
   numPlanet.SelLength = Len(numPlanet.Text)
End Sub

Sub numPlanet_KeyPress (KeyAscii As Integer)
   If KeyAscii = 13 Then cmdLock = True
End Sub

Sub numX_GotFocus ()
   numX.SelStart = 0
   numX.SelLength = Len(numX.Text)
End Sub

Sub numX_KeyPress (KeyAscii As Integer)
   If KeyAscii = 13 Then numY.SetFocus
End Sub

Sub numY_GotFocus ()
   numY.SelStart = 0
   numY.SelLength = Len(numY.Text)
End Sub

Sub numY_KeyPress (KeyAscii As Integer)
   If KeyAscii = 13 Then cmdEnter.SetFocus
End Sub

