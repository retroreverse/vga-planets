' SHIPS.BAS - hull data, race names and SHIPS.INI
Global DataFileDir As String
Global BmpPath As String
Global AppPath As String
Global Race As Integer
Global ShNm(105) As String
Global Hulls(20, 11) As Integer
Type HullSpec
    Nm As String * 30
    Pic As Integer
    Dam As Integer
    Trit As Integer
    Dura As Integer
    Moly As Integer
    Fuel As Integer
    Crew As Integer
    Engines As Integer
    Mass As Integer
    Tech As Integer
    Cargo As Integer
    Bays As Integer
    Tube As Integer
    Weapon As Integer
    Cost As Integer
End Type

Global Hull As HullSpec
Global HullN As Integer
' Function IsCloak - Is Cloak
Function IsCloak% (Ship As Integer)
   Select Case Ship
      Case 21, 22, 25, 26, 27, 28, 29, 47, 31, 32, 33, 45
         IsCloak = 1
      Case 38, 36, 43, 46, 44, 45
         IsCloak = 1
      Case Else
         IsCloak = 0
   End Select
End Function

' Sub LoadHull - Load Hull
Sub LoadHull (Ship As Integer)
   RecLen = 60
   Ps = (Ship - 1) * RecLen + 1
   Open AppPath + "HULLSPEC.DAT" For Binary As #1
      Get #1, Ps, Hull
   Close #1
   If Ship = 88 Then Hull.Nm = "GUARDIAN CLASS DESTROYER  "
   If Ship = 65 Then Hull.Nm = "TOPAZ CLASS GUNBOAT  "
End Sub

' Sub NeedDir - Need Dir
Sub NeedDir (File As String, Pattern As String, Key As String)
   If Len(Dir$("ships.ini")) > 1 Then
      Open "ships.ini" For Binary As #1
         L = LOF(1)
         Ini$ = String$(L, 32)
         Get #1, 1, Ini$
      Close #1
      Ini$ = UCase$(Ini$)
      i = InStr(Ini$, Key$)
      If i = 0 Then
         GoSub Need
         Path$ = DataFileDir
         Chg = 1
      Else
         Done = 0
         InVal = 0
         j = i
         While Done = 0 And j < L
            C$ = Mid$(Ini$, j, 1)
            j = j + 1
            If C$ = Chr$(13) Or C$ = Chr$(10) Then
               Done = 1
            Else
               If InVal = 1 Then Path$ = Path$ + C$
            End If
            If C$ = "=" Then InVal = 1
         Wend
         Path$ = LTrim$(RTrim$(Path$))
      End If
      If Len(Path$) > 0 Then
         If Right$(Path$, 1) <> "\" Then Path$ = Path$ + "\"
      End If
      If Len(Dir$(Path$ + File$)) < 1 Then
         GoSub Need
      Else
         DataFileDir = Path$
         Chg = Chg + 1
      End If
   Else
      GoSub Need
   End If
   If Chg <> 1 Then
      C$ = DataFileDir
      SetParam Ini$, Key$, C$
      Open "ships.ini" For Binary As #1
         Put #1, 1, Ini$
      Close #1
   End If
   Exit Sub

Need:
   OK = 0
   While OK = 0
      frmPath.lblMess.Caption = "Path to " + File$ + " Needed"
      frmPath.File1.Pattern = Pattern$
      frmPath.Show 1
      If Right$(DataFileDir, 1) <> "\" Then DataFileDir = DataFileDir + "\"
      If Len(Dir$(DataFileDir + File$)) > 0 Then OK = 1
   Wend
Return
End Sub

' Function RaceN - Race N
Function RaceN$ (RaceNo As Integer, N As Integer)
    ' RACE.NM holds 11 long, 11 short and 11 adjective names
    ' Kind 1 = long name (30), 2 = short name (20), 3 = adjective (12)


   If RaceNo < 1 Or RaceNo > 11 Then Exit Function
   Select Case N
      Case 1
         RecLen = 30
         Ps = (RaceNo - 1) * 30 + 1
      Case 2
         RecLen = 20
         Ps = (RaceNo - 1) * 20 + 331
      Case 3
         RecLen = 12
         Ps = (RaceNo - 1) * 12 + 551
      Case Else
         Exit Function
   End Select
   Nm$ = String$(RecLen, 32)
   Open AppPath + "RACE.NM" For Binary As #1
      Get #1, Ps, Nm$
   Close #1
   RaceN = RTrim$(LTrim$(Nm$))
End Function

' Sub SetParam - Set Param
Sub SetParam (Ini As String, Key As String, V As String)


   L = Len(Ini$)
   CR$ = Chr$(13) + Chr$(10)
   NewLn$ = Key$ + " = " + V$ + CR$
   For i = 1 To L
      C$ = Mid$(Ini$, i, 1)
      If C$ = Chr$(13) Or C$ = Chr$(10) Then
         If C$ = Chr$(13) Then
            Ln$ = Ln$ + CR$
            GoSub Save:
         End If
      Else
         Ln$ = Ln$ + C$
      End If
   Next i
   If L = 0 Or Found = 0 Then Out$ = Out$ + NewLn$
   Ini$ = Out$
   Exit Sub

Save:
   If Len(Ln$) > 0 Then
      j = InStr(Ln$, Key$)
      If j > 0 Then
         Ln$ = NewLn$
         Found = 1
      End If
      Out$ = Out$ + Ln$
      Ln$ = ""
   End If
Return
End Sub

