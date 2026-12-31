' WinHelp
Declare Function WinHelp Lib "User" (ByVal h As Integer, ByVal f As String, ByVal w As Integer, ByVal d As Any) As Integer
Global Const HELP_CONTEXT = 1
Global Const HELP_QUIT = 2
Global Const HELP_HELPONHELP = 4
Global Const HELP_CONTEXTPOPUP = 8
Global Const HELP_FORCEFILE = 9
Global Const HELP_KEY = 257




Global Const HELP_PARTIALKEY = 261
' Sub DoHp - Do Hp
Sub DoHp (x As Long)


  HelpCmd HELP_CONTEXT, x
End Sub

' Sub HelpCmd - Help Cmd
Sub HelpCmd (b As Integer, x As Long)






  Screen.MousePointer = 11
  ForceHelpFile
  c% = WinHelp(Screen.ActiveForm.hWnd, App.HelpFile, b, ByVal x)
  Screen.MousePointer = 0
End Sub

' Sub HelpKey - Help Key
Sub HelpKey (e As String)


  ForceHelpFile
  y% = WinHelp(Screen.ActiveForm.hWnd, App.HelpFile, HELP_KEY, ByVal e)
End Sub

' Sub HelpQuit - Help Quit
Sub HelpQuit ()


  y% = WinHelp(Screen.ActiveForm.hWnd, App.HelpFile, HELP_QUIT, " ")
End Sub

' Sub HelpSearch - Help Search
Sub HelpSearch ()


  HelpCmd HELP_PARTIALKEY, 0
End Sub

' Sub ForceHelpFile - Force Help File
Sub ForceHelpFile ()





  y% = WinHelp(Screen.ActiveForm.hWnd, App.HelpFile, HELP_FORCEFILE, " ")
  DoEvents
End Sub

