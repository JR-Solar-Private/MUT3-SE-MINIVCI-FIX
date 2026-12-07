' Red M.U.T.-3_SE desktop icon -> Mini VCI launcher (replaces the plain SE shortcut)
Option Explicit
Dim sh, fs, desk, lnk
Set sh = CreateObject("WScript.Shell")
Set fs = CreateObject("Scripting.FileSystemObject")

desk = sh.ExpandEnvironmentStrings("%PUBLIC%") & "\Desktop"
If Not fs.FolderExists(desk) Then desk = sh.SpecialFolders("AllUsersDesktop")

Set lnk = sh.CreateShortcut(desk & "\M.U.T.-3_SE.lnk")
lnk.TargetPath = sh.ExpandEnvironmentStrings("%SystemRoot%") & "\System32\WindowsPowerShell\v1.0\powershell.exe"
lnk.Arguments = "-NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File ""C:\MUTSW_SE\mut_j2534.ps1"""
lnk.WorkingDirectory = "C:\MUTSW_SE\MUT3_SE\System\Common"
lnk.IconLocation = "C:\MUTSW_SE\MUT3_SE\Temp\MUT3_SE.bmp"
lnk.Description = "M.U.T.-III SE (Mini VCI)"
lnk.WindowStyle = 7
lnk.Save
