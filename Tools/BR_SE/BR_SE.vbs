Option Explicit
Dim Base_Path
Dim Log_Log
Dim KEKKA_FLG
Dim Len_BasePath
Dim Lang_A

Lang_A = GetLocale()
Log_Log="":KEKKA_FLG=0
Base_Path="C:\MUTSW_SE\MUT3_SE"
Len_BasePath = len(Base_Path)


'フォルダ有無確認 FolderUM(フォルダのフルパス) 戻り値：あり="Folder_Ari" なし="Folder_Nashi"
if FolderUM (Base_Path) = "Folder_Nashi" Then
	if Lang_A = 1041 Then
		msgbox "MUT-3 SEがインストールされていません。"
	else
		msgbox "M.U.T.-III is not installed."
	end if
	WScript.Quit
End if

'確認したいファイルをここに追加していく。
ShowVersion(Base_Path+"\System\Common\CreateService.dll")
ShowVersion(Base_Path+"\System\Common\GraphControl.dll")
ShowVersion(Base_Path+"\System\Common\Img.dll")
ShowVersion(Base_Path+"\System\Common\Model.dll")
ShowVersion(Base_Path+"\System\Common\MUT3_SE.exe")
ShowVersion(Base_Path+"\System\Common\MUTBREPRO10.dll")
ShowVersion(Base_Path+"\System\Common\MUTBREPRO20.dll")
ShowVersion(Base_Path+"\System\Common\MUTBREPRO40.dll")
ShowVersion(Base_Path+"\System\Common\MUTBREPRO50.dll")
ShowVersion(Base_Path+"\System\Common\MUTBREPRO60.dll")
ShowVersion(Base_Path+"\System\Common\MUTBREPRO70.dll")
ShowVersion(Base_Path+"\System\Common\MUTBREPROWrapper.dll")
ShowVersion(Base_Path+"\System\Common\MutComm.dll")
ShowVersion(Base_Path+"\System\Common\MutCSpec.dll")
ShowVersion(Base_Path+"\System\Common\MutDiag.dll")
ShowVersion(Base_Path+"\System\Common\MutDLLWrapper.dll")
ShowVersion(Base_Path+"\System\Common\MutEngine.dll")
ShowVersion(Base_Path+"\System\Common\MutPASSTHRUWrapper.dll")
ShowVersion(Base_Path+"\System\Common\MutPrint.dll")
ShowVersion(Base_Path+"\System\Common\MutRpg.dll")
ShowVersion(Base_Path+"\System\Common\MutRpg2.dll")
ShowVersion(Base_Path+"\System\Common\MutRpg3.dll")
ShowVersion(Base_Path+"\System\Common\MutVciControl.dll")
ShowVersion(Base_Path+"\System\Common\MutVciPassThru.dll")
ShowVersion(Base_Path+"\System\Common\MUTVCIPT.dll")
ShowVersion(Base_Path+"\System\Common\MutVciUpdate.dll")
ShowVersion(Base_Path+"\System\Common\VCIREPRO.dll")

if KEKKA_FLG=1 Then
	if Lang_A = 1041 Then
		msgbox "以下のファイルが破損または不足している可能性がありますので、" & vbCrLf & "MUT-3SEを再インストールしてください。" & vbCrLf & vbCrLf & Log_Log , 16,"破損ファイルチェッカー"
	else
		msgbox "The following file may be broken or lacked, so please reinstall M.U.T.-III SE software." & vbCrLf & vbCrLf & Log_Log , 16, "File Checker"
	end if
else
	if Lang_A = 1041 Then
		msgbox "異常はありません", 64 ,"破損ファイルチェッカー"
	else
		msgbox "There is no malfunction.", 64 ,"File Checker"
	end if
	
end if

sub ShowVersion(sPath)
	if GetVersion(spath) = "OK" Then
	
	else
		Log_Log = Log_Log & mid(spath,Len_BasePath+2) +":"+GetVersion(spath)
	end if	
end sub

'バージョン取れるかな？
Function GetVersion(pathspec)
Dim fso, temp

if File_UM(pathspec) = "File_NASHI" Then
	if Lang_A = 1041 Then
		GetVersion = "ファイルがありません。"
	else
		GetVersion = "There is no file."
	end if
	KEKKA_FLG = 1
Else
	Set fso = CreateObject("Scripting.FileSystemObject")
	temp = fso.GetFileVersion(pathspec)
	If Len(temp) Then
		GetVersion = "OK"
	Else
		if Lang_A = 1041 Then
			GetVersion = "破損"
		else
			GetVersion = "It is damaged."
		end if
	  KEKKA_FLG = 1
	End If
end if
End Function

'==============-ファイル有無=========================
Function File_UM(filespec)
   Dim fso
   Set fso = CreateObject("Scripting.FileSystemObject")
   If (fso.FileExists(filespec)) Then
      File_UM = "File_ARI"
   Else
      File_UM = "File_NASHI"
   End If
End Function
'=================フォルダ有無=================
Function FolderUM (strPath)
Dim objFS
Set objFS = CreateObject("Scripting.FileSystemObject")
if objFs.FolderExists(strPath) = False Then
	FolderUM = "Folder_Nashi"
else
	FolderUM = "Folder_Ari"
end if
Set objFS = Nothing
End Function