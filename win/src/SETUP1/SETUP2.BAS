' --------------------------------------------------------------------------
' SETUP2.BAS - Installer bitmap helper and progress bar routines
' --------------------------------------------------------------------------
Declare Function GetModuleUsage Lib "Kernel" (ByVal hModule As Integer) As Integer
' InstBMP joins the split bitmap libraries with SORT.BAT; PctBar draws a percentage bar

Sub InstBMP (destPath$)
Dim batchDir As String
Dim r As Integer
   StatusDlg.Show
   StatusDlg.Label1 = "Installing BMP files"

   batchDir = destPath$
   If Right$(batchDir, 1) <> "\" Then batchDir = batchDir + "\"
   batchFile$ = batchDir + "SORT.BAT"
   x% = Shell(batchFile$, 3)
   While GetModuleUsage(x%) > 0
      z% = DoEvents()
   Wend

   DoEvents
   MsgBox msg + "Ready to continue", 48, title$
   StatusDlg.Hide
End Sub

' Sub PctBar - Pct Bar
Sub PctBar (pos As Integer)
    percent = pos \ 6
    If percent > 100 Then
        percent = 100
    End If
    StatusDlg.Picture2.Cls
    StatusDlg.Picture2.Line (0, 0)-((percent * (StatusDlg.Picture2.ScaleWidth / 100)), StatusDlg.Picture2.ScaleHeight), QBColor(4), BF

    Txt$ = Format$(CLng(percent)) + "%"
    StatusDlg.Picture2.CurrentX = (StatusDlg.Picture2.ScaleWidth - StatusDlg.Picture2.TextWidth(Txt$)) \ 2
    StatusDlg.Picture2.CurrentY = (StatusDlg.Picture2.ScaleHeight - StatusDlg.Picture2.TextHeight(Txt$)) \ 2
    StatusDlg.Picture2.Print Txt$

    r = BitBlt(StatusDlg.Picture1.hDC, 0, 0, StatusDlg.Picture2.ScaleWidth, StatusDlg.Picture2.ScaleHeight, StatusDlg.Picture2.hDC, 0, 0, SRCCOPY)

End Sub
