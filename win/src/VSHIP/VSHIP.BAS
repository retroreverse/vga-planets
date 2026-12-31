' VSHIP.BAS - hull data and race names
Global AppPath As String
Global BmpPath As String
Global Race As Integer
Global ShNam(105) As String
Global TrHulls(20, 11) As Integer
Global HullN As Integer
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
   RecLn = 60
   Ps = (Ship - 1) * RecLn + 1
   f = FreeFile
   Open AppPath + "HULLSPEC.DAT" For Binary As #f
      Get #f, Ps, Hull
   Close #f
   If Ship = 88 Then Hull.Nm = "GUARDIAN CLASS DESTROYER  "
   If Ship = 65 Then Hull.Nm = "TOPAZ CLASS GUNBOAT  "
End Sub

' Function RaceN - Race N
Function RaceN$ (Race As Integer, Kind As Integer)
    ' RACE.NM holds 11 long, 11 short and 11 adjective names
    ' Kind 1 = long name (30), 2 = short name (20), 3 = adjective (12)


   If Race < 1 Or Race > 11 Then Exit Function
   Select Case Kind
      Case 1
         RecLn = 30
         Ps = (Race - 1) * 30 + 1
      Case 2
         RecLn = 20
         Ps = (Race - 1) * 20 + 331
      Case 3
         RecLn = 12
         Ps = (Race - 1) * 12 + 551
      Case Else
         Exit Function
   End Select
   Nm$ = String$(RecLn, 32)
   Open AppPath + "RACE.NM" For Binary As #1
      Get #1, Ps, Nm$
   Close #1
   RaceN = RTrim$(LTrim$(Nm$))
End Function

' Sub SetParam - Set Param
Sub SetParam (Ini As String, Key As String, Value As String)


   L = Len(Ini$)
   NL$ = Chr$(13) + Chr$(10)
   N$ = Key$ + " = " + Value$ + NL$
   For i = 1 To L
      C$ = Mid$(Ini$, i, 1)
      If C$ = Chr$(13) Or C$ = Chr$(10) Then
         If C$ = Chr$(13) Then
            Ln$ = Ln$ + NL$
            GoSub Save:
         End If
      Else
         Ln$ = Ln$ + C$
      End If
   Next i
   If L = 0 Or Hit = 0 Then Out$ = Out$ + N$
   Ini$ = Out$
   Exit Sub

Save:
   If Len(Ln$) > 0 Then
      j = InStr(Ln$, Key$)
      If j > 0 Then
         Ln$ = N$
         Hit = 1
      End If
      Out$ = Out$ + Ln$
      Ln$ = ""
   End If
Return
End Sub

