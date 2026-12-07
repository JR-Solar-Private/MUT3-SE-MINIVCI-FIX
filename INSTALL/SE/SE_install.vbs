Option Explicit
Dim YOURYOU
Dim objFileSys
Dim objDrive
Dim objFS, objSA, objBefore, objAfter, strScriptPath
Const OS_VERSION_VISTA = "6.0"
Dim osVersion1
Dim NETIN
Dim DoNetFN
Dim objShell
Dim objShortCut
Dim MUTSHO
Const FOF_NOCONFIRMATION    = &H10
Dim objWShell
Dim sCmd, wExec, WSH
Dim fsRename
Dim fnRename
Dim MOTO_PATH

Dim WSHa, wExeca, Resulta, Result2a
Dim sCmda, tmpa, ia, CNTa
Dim REG_Patha, KESUREGa, KESUKEYa
Dim OBJa
Dim fsoz, zipFile, saveFolder, objzShell, FilesInZip, so, objFolder, Err_H

On Error Resume Next
strScriptPath = Replace(WScript.ScriptFullName,WScript.ScriptName,"") 
NETIN = 0

If GetLocale = 1041 Then
	YOURYOU = "Cドライブの容量が足りません。" & chr(10) & chr(13) & "MUT-Ⅲ SEのインストールには、2GB以上の空き容量が必要です。"
	MUTSHO = "MUT-Ⅲ SEを起動します。"
Else
	YOURYOU = "The capacity of the C drive is short." & chr(10) & chr(13) & "M.U.T.-III SE software needs more than 2 GB available."
	MUTSHO = "M.U.T.-III SE is started."
End If

'WScript.echo "利用可能　：　" & FormatNumber(objDrive.AvailableSpace, 0)
Set objFileSys = CreateObject("Scripting.FileSystemObject")
Set objDrive = objFileSys.GetDrive("C")
'If FormatNumber(objDrive.AvailableSpace, 0) < 2147483648 Then	'2GB
'	'msgbox FormatNumber(objDrive.AvailableSpace, 0)
'	MsgBox YOURYOU ,16
'	Wscript.Quit
'End If


Set objFS = CreateObject("Scripting.FileSystemObject")
if objFs.FolderExists("C:\MUTSW_SE\MUT3_SE") = False Then
	objFs.CreateFolder("C:\MUTSW_SE")
	objFs.CreateFolder("C:\MUTSW_SE\MUT3_SE")
end if
Set objFS = Nothing

Set objWShell = CreateObject ("WSCript.shell")

'コピーやめ 1703～----------------------------------
'Set objSA     = WScript.CreateObject("Shell.Application")
'Set objBefore = objSA.Namespace(strScriptPath & "MUT3_SE\")
'Set objAfter  = objSA.Namespace("C:\MUTSW_SE\MUT3_SE")
'objAfter.CopyHere objBefore.Items, FOF_NOCONFIRMATION
'---------------------------------------------------

'------------------KOKO------------------------------------------------------------------Rev 2205_ST
'SEのCABを一旦コピー
Dim objShellA
Set objShellA = CreateObject("WScript.Shell")
objShellA.Run "cmd /c copy .\SRC\MUT3_SE.zip C:\MUTSW_SE\MUT3_SE.zip",0,True
WScript.Sleep(1000)
'SEリソース ZIP化2206～----------------------------
set fsoz = createObject("Scripting.FileSystemObject")

zipFile = "C:\MUTSW_SE\MUT3_SE.zip"
saveFolder = "C:\MUTSW_SE"

Set objzShell = CreateObject("Shell.Application")
Set FilesInZip = objzShell.NameSpace(zipFile).items
Set so = CreateObject("Scripting.FileSystemObject")
on error resume next
'----------------------------------------------------------------------------------------Rev 2205_ED

so.CreateFolder(saveFolder)
WScript.Sleep(1000)

Set objFolder = objzShell.NameSpace(saveFolder)

call objFolder.CopyHere(FilesInZip, 1040)
Err_H = Err.Number 
If Err_H = 58 Then
	Err_H = 0
end if

WScript.Sleep(1000)
'------------------KOKO------------------------------------------------------------------Rev 2205_ST
objShellA.Run "cmd /c del C:\MUTSW_SE\MUT3_SE.zip",0,True
'------------------KOKO------------------------------------------------------------------Rev 2205_ED
on error goto 0

Set objzShell = Nothing
Set fsoz= Nothing
Set so= Nothing
Set FilesInZip= Nothing
Set objFolder= Nothing


'エラーが出てたらの判定（どこか良きところに置く）
If Err_H <> 0 Then
	If OS_GENGO = "J" then
		RET = Msgbox("MUT-ⅢSEのインストールに失敗しました。" & vbCrLf & "インストール終了後にパソコンを再起動し、MUT-ⅢSEを再インストールしてください。",16,"MUT-Ⅲ Update")
	Else
		RET = Msgbox("M.U.T.-III SE update has failed." & vbCrLf & "Reboot the PC and then try again.",16,"M.U.T.-III Update")
	End if
	WScript.Quit
End if

'--------------------------------------------------
osVersion1 = GetOSVersion()
Set objFS = CreateObject("Scripting.FileSystemObject")
If objFS.FolderExists("C:\MUTSW_SE\MUT3_SE\WN") = True Then
	Set objShell = Wscript.CreateObject("Wscript.Shell")

	If OS_VERSION_VISTA <= osVersion1 or osVersion1 = "10." Then
		Set objShortCut = objShell.CreateShortcut("C:\Users\Public\Desktop\M.U.T.-3_SE.lnk")
	ElseIf GetLocale = 1041 Then
		Set objShortCut = objShell.CreateShortcut("C:\Documents and Settings\All Users\デスクトップ\M.U.T.-3_SE.lnk")
	Else
		Set objShortCut = objShell.CreateShortcut("C:\Documents and Settings\All Users\Desktop\M.U.T.-3_SE.lnk")
	End If
	objShortCut.TargetPath = "C:\MUTSW_SE\MUT3_SE\System\Common\MUT3_SE.exe"
	'objShortCut.Arguments = "MUT3_SE.exe"
	objShortCut.WorkingDirectory = "C:\MUTSW_SE\MUT3_SE\System\Common"
	objShortCut.Description = MUTSHO
	objShortCut.IconLocation = "C:\MUTSW_SE\MUT3_SE\Temp\MUT3_SE.bmp"
	objShortCut.Save
	
	'CODINGファイル置き場
	if objFs.FolderExists("C:\MUTSW_SE\MUT3_SE\CdgData") = False Then
		objFs.CreateFolder("C:\MUTSW_SE\MUT3_SE\CdgData")
	else
		'1703で追加
		Set fsRename = WScript.CreateObject("Scripting.FileSystemObject")
		Set fnRename = fsRename.GetFolder("C:\MUTSW_SE\MUT3_SE\CDGDATA")
		fnRename.Name = "CdgData12"
		fnRename.Name = "CdgData"
	end if

	'CVT8キャリブレーションファイル置き場
	if objFs.FolderExists("C:\MUTSW_SE\MUT3_SE\FKK_DATA") = False Then
		objFs.CreateFolder("C:\MUTSW_SE\MUT3_SE\FKK_DATA")
	end if

'	'CVT8キャリブレーションDUMMYファイル作成
'	If objFS.FileExists("C:\MUTSW_SE\MUT3_SE\FKK_DATA\Dummy_FKK2_IP_INF_00000_0000000_000000.csv")  = False Then
'		Set WSH = WScript.CreateObject("WScript.Shell")
'		sCmd="CLS > C:\MUTSW_SE\MUT3_SE\FKK_DATA\Dummy_FKK2_IP_INF_00000_0000000_000000.csv"
'		Set wExec = WSH.Exec("%ComSpec% /c " & sCmd)
'	end if
End If

''====================== レジストリ内のVirtualStoreキー内にあるMUTを削除する。 一旦無効化 (1709) ======================
'Set WSHa = WScript.CreateObject("WScript.Shell")
'Set OBJa = WScript.CreateObject("WScript.Shell")

''----------レジストリ内で条件にヒットするキー一覧を取得-------------
'KESUKEYa = "MUT3"	'VirtualStore内にある、このキーの一つ上から削除する
'sCmda="reg query HKU  /f " & KESUKEYa & " /k /s"


'Set wExeca = WSHa.Exec("%ComSpec% /c" & sCmda)

'Do While wExeca.Status = 0
'	'DoEvents
'Loop

'Resulta = wExeca.StdOut.ReadAll
'tmpa = Split(Resulta,vbCrLf)
''----------------------------------------------
''++++++++++++++ループ 繰り返し++++++++++
'For ia=1 To UBound(tmpa) -2
'	REG_Patha = tmpa(ia)
'	'msgbox REG_Patha
'	if inStr(tmpa(ia),"VirtualStore")<>0 then
'		'msgbox "含んでる!"
'		KESUREGa = left(REG_Patha,len(REG_Patha)-len(KESUKEYa)-1)
'		'msgbox KESUREGa
'		Result2a = OBJa.Run("REG DELETE " & KESUREGa & " /F",0,True)
'		if Result2a = 0 then
'			'MsgBox "成功"
'			'Wscript.Quit
'			Exit For
'		Else
'			'MsgBox "失敗"
'			'Wscript.Quit
'			Exit For
'		End if	
'	else
'		'msgbox "含んでない"
'	end if
'Next

''==========================================================================================================

Set objDrive = Nothing
Set objFileSys = Nothing
Set objFS = Nothing
Set objSA = Nothing
Set objBefore = Nothing
Set objAfter = Nothing
Set objShell = Nothing
Set objShortCut = Nothing
Set WSH = Nothing
Set fsRename = Nothing
Set fnRename = Nothing

private Function GetOSVersion()

dim wmiService, collection, osVersion, os


osVersion = ""

Set wmiService = GetObject("winmgmts:{impersonationLevel=impersonate}!\\.\root\cimv2")
if wmiService is Nothing then Exit Function
Set collection = wmiService.ExecQuery("Select * from Win32_OperatingSystem")
if collection is Nothing then Exit Function


For Each os In collection
	osVersion = Left(os.Version, 3)
Next
GetOSVersion = osVersion

rem msgbox GetOSVersion 
End Function