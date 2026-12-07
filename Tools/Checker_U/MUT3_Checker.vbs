Option Explicit
Dim flName		'ファイル名
Dim flSize		'ファイルサイズ(Byte)
Dim flType		'ファイルタイプ
Dim flCreated	'作成日時
Dim flLastAcc	'最終アクセス日時
Dim flLastMid	'最終更新日時
Dim flLastMid_B '最終更新日時-1秒前
Dim flLastMid_A '最終更新日時-1秒後
Dim flLastMid_S '最終更新日時(文字列)
Dim SysLastMid  '最終更新日時(システム時間)
Dim SysLastMid_B  '最終更新日時(システム時間)-1秒前
Dim SysLastMid_A  '最終更新日時(システム時間)-1秒後
Dim SysLastMid_S '最終更新日時(システム時間)-(文字列)
Dim objShell,objFo,strFolder	'ファイル数カウント用
Dim Lang_A 	'OSの言語 1041なら日本語	GetLocale()
Dim FileUM_MSG	'ファイル有無の メッセージ
Dim Date_10, Date_7, Date_Only
Dim Date_64, Date_32

Dim Lang		'言語

Dim arg1	'引数
Dim KYO_GOSA
KYO_GOSA = 3

Dim StrErr		'Errのテキスト
Dim WinVer		'Windowsのバージョン　VISTA:6.0 Win7:6.1 Win10:10.
Dim Bit_SU		'WindowsのBit

Dim oClassSet
Dim oClass
Dim oLocator
Dim oService

'INIファイルのファイル名(相対パス)
Dim INI_Flle

Dim objStream 'TXT書き出し
Dim MESSAGE_IN(500)	'MSGファイル

dim Cu_fso
dim VBS_Fol	'VBSが置いてあるフォルダ
set Cu_fso = createObject("Scripting.FileSystemObject")
VBS_Fol = Cu_fso.getParentFolderName(WScript.ScriptFullName)

Dim Log_File_Mei


'汎用変数-----------------

Dim I, RP_KAISU	'INIを繰り返す回数
Dim Chk_Type	'チェックする内容
'-------------------------
'------------------------------------------------------------------------
'サマータイム判断
Const sComputer = "."
Dim SUM_Flug,cItems,oItem
Dim oWmiService : Set oWmiService = _
 GetObject("winmgmts:{impersonationLevel=impersonate}!\\" & sComputer & "\root\cimv2")
Set cItems = oWmiService.ExecQuery("SELECT * FROM Win32_ComputerSystem")
SUM_Flug = 0

For Each oItem In cItems
' WScript.Echo "Time Zone=" & oItem.CurrentTimeZone & ", " & oItem.CurrentTimeZone / 60
' WScript.Echo "DST=" & oItem.DayLightInEffect
'サマータイム中だったら・・・
 if oItem.DayLightInEffect = True Then
 	SUM_Flug = -1
 end if
 Exit For
Next

'msgbox sum_flug
'------------------------------------------------------------------------

Lang_A = GetLocale()

INI_Flle = ".\ini\MUT3_Checker.ini"	'INIファイル名
if File_UM (INI_Flle) = "File_NASHI" Then
	msgbox "No INI File",16,"Error"
	WScript.Quit
End If

flName	= ""
flSize = 0
flType	= ""
flCreated = ""
flLastAcc = ""
flLastMid = ""
StrErr = ""

'引数取得(BATから？直接実行？)
if WScript.Arguments.Count = 0 Then
	arg1 = ""
else
	arg1 = Wscript.Arguments(0)
End if

'起動引数が設定されていたら、言語X固定。
if arg1 = "inst" Then
	Lang = "X"
	Log_File_Mei = "C:\MUTSW\InstLog.txt"
elseif arg1 = "YAKUMAE" Then
	Lang = "X"
	Log_File_Mei = VBS_Fol & "\YakumaeChk.txt"
else
	Lang = GetProfileString(INI_Flle, "ENV", "LANG")
end if

Read_Message	'MSGファイル読み込み

'dim ii
'for ii = 0 to 33
'	msgbox "ID:" & ii & " " & MESSAGE_IN(ii)
'next
'WScript.Quit

'msgbox MESSAGE_IN(1), 16, MESSAGE_IN(0)

'=========================== 使用例 ==============================
'INI読み込み GetProfileString(INIファイル名,セクション,エントリー名)
'WScript.Echo GetProfileString(".\ini\AAA.ini", "REG", "MUT3VER")

'INI書き込み WriteProfileString(INIファイル名,セクション,エントリー名,値)
'Call WriteProfileString(".\ini\AAA.ini", "REG", "MUT3VER", "PRJ1234")
'Call WriteProfileString(".\ini\AAA.ini", "REG", "MUT3SEVER", "SEJ1234")
'Call WriteProfileString(".\ini\AAA.ini", "DATE", "MUT3VER", "2017/1/1 11:11:11")

'ファイル数カウント FileDisp(パス,拡張子)
'msgbox FileDisp("C:\Users\014773B3\Documents\@kaba\Work\@作業中\MUTインストーラ\@インストーラ簡易チェッカ\作成","vbs")

'ファイルの情報色々　File_Time(ファイルのフルパス)
'File_Time("C:\Users\014773B3\Documents\@kaba\Work\@作業中\MUTインストーラ\@インストーラ簡易チェッカ\作成\個数.vbs")
'msgbox flLastMid

'if flLastMid = "2017/11/23 16:52:29" then
'	msgbox "同じ"
'else
'	msgbox "違う"
'end if
'更新日を時差分引く
'Call JISA_H(flLastMid)
'msgbox SysLastMid			'時差
'msgbox SysLastMid_B		'1秒前
'msgbox SysLastMid_A		'1秒後

'フォルダ有無確認 FolderUM(フォルダのフルパス) 戻り値：あり="Folder_Ari" なし="Folder_Nashi"
'msgbox FolderUM ("C:\Users\014773B3\Documents\@kaba\Work\@作業中\MUTインストーラ\@インストーラ簡易チェッカ\作成")

'ファイル有無 File_UM(フルパス)　戻り値:あり="FILE_ARI" なし="FILE_NASHI"
'msgbox File_UM("C:\MUT3\CAESARCOMPDB\CFFDB")

'レジストリ値読み　RegRead(キーまでのフルパス) なければNullが帰ってくる
'msgbox RegRead("HKEY_LOCAL_MACHINE\SOFTWARE\MMC\MUT3\COMMON\Build\PATH")

'===================================================================

'OS関連情報取得=============================================================================
'Windowsのバージョン
WinVer = GetOSVersion()
'msgbox Winver

'WindowsのBit================================================================================


'Set oLocator = WScript.CreateObject("WbemScripting.SWbemLocator")
'Set oService = oLocator.ConnectServer
'Set oClassSet = oService.ExecQuery("Select * From Win32_OperatingSystem")

'For Each oClass In oClassSet
'	Bit_SU = left(CStr(oClass.OSArchitecture),2) & "Bit"
'Next

'MsgBox Bit_SU

'Set oClassSet = Nothing
'Set oClass = Nothing
'Set oService = Nothing
'Set oLocator = Nothing

If FolderUM("C:\Windows\SysWOW64") = "Folder_Nashi" then
	Bit_SU = "32Bit"
Else
	Bit_SU = "64Bit"
End if
'msgbox Bit_SU

if arg1 <> "YAKUMAE" Then
	'Win10 & 32bitだったら終了====================================================================
	If Winver="10." and Bit_SU = "32Bit" then
		'001
		StrErr =  MESSAGE_IN(1) & vbCrLf
	end if

	'msgbox Winver

	if Winver = "6.0" or Winver = "6.1" or Winver = "10." then

	else
		'002
		StrErr =  MESSAGE_IN(2) & vbCrLf
	End if
	'MUT-3入ってる？=================================================================================
	If FolderUM ("C:\MUTSW\MUT3") = "Folder_Nashi" Then	'003
		StrErr = StrErr & MESSAGE_IN(3) & vbCrLf
	end if	
	
	'MUT-3SE入ってる？=================================================================================
	If FolderUM ("C:\MUTSW_SE\MUT3_SE") = "Folder_Nashi" Then
		'004
		StrErr = StrErr & MESSAGE_IN(4) & vbCrLf
	End if
	
	'ここまででエラーがあったら話にならないので、一旦ここで結果を出す。
	on error resume next
	if arg1 = "inst" then
		Set objStream = CreateObject("ADODB.Stream")
		objStream.Charset = "UTF-8"
		objStream.Open
		if StrErr <> "" then
			objStream.LoadFromFile(Log_File_Mei)	'追記で使用
			objStream.Position = objStream.size		'追記で使用
			objStream.WriteText "--------------",1	'区切り
			objStream.WriteText Now,1				'日付
			objStream.WriteText "Ver:" & MUTVer,1	'MUT-3 Ver
			objStream.WriteText StrErr,0			'エラー内容
			objStream.SaveToFile Log_File_Mei ,2
			objStream.Close
			Set objStream =	 Nothing
			WScript.Quit
		Else
			'objStream.WriteText MESSAGE_IN(35),1
		End If
	else
		if StrErr <> "" then
			msgbox StrErr, 16, MESSAGE_IN(0)
			WScript.Quit
		end if
	end if
	on error goto 0
End if

'ここからループでINIの検査をしていく
DIm MUTVer
MUTVer = GetProfileString(INI_Flle, "REG", "MUT3VER")

RP_KAISU = GetProfileString(INI_Flle, "ENV", "CNT")
'msgbox RP_KAISU
For I = 1 To cint(RP_KAISU)
	'msgbox I & "回目"
	on error resume next
	Chk_Type = ""
	Chk_Type = GetProfileString(INI_Flle, "CHECK_" & I , "TYPE")
	on error goto 0
	Select Case Chk_Type
		Case "Reg_Read"			'レジストリの値で判別・・・OSのBitで値で切り分け
			'msgbox "Verkaku"
			Call SUB_Reg_Read
		Case "Date_Time_Only"		'ファイルの有無とファイルの更新日時で判別・・・切り分けなし
			'msgbox "Time"
			Call SUB_Date_Time_Only
		Case "Date_Time_Bit"	'ファイルの有無とファイルの更新日時で判別・・・OSのBitで値で切り分け
			'msgbox "Time_Bit"
			Call SUB_Date_Time_Bit
		Case "Date_Time_OS"		'ファイルの有無とファイルの更新日時で判別・・・OSの種類(7,10)で切り分け
			'msgbox "Time_OS"
			Call SUB_Date_Time_OS
		Case "Folder_UM"		'フォルダの有無を確認
			Call SUB_Folder_UM
			
		Case "Folder_UM_OEM"		'フォルダの有無を確認 XでJの時だけ動作
			if Lang = "X" Then
				If mid(MUTVer,3,1) = "J" Then
					Call SUB_Folder_UM
				end if
			End If
			
		Case "File_UM"		'フォルダの有無を確認
			Call SUB_File_UM
			
		Case "File_UM2"		'フォルダの有無を確認
			Call SUB_File_UM2

		Case "File_Size_Bit"		'ファイルサイズ確認・・・'OSのBitで値で切り分け
			Call SUB_File_Size_Bit
		
		Case "FILE_OEM_KO"		'OEM用ファイル数 XでJの時だけ有効
			if Lang = "X" Then
				If mid(MUTVer,3,1) = "J" Then
					Call SUB_FILE_KO
				end if
			End If
		Case "FILE_KO"		'ファイル数 いつも有効
			Call SUB_FILE_KO

		Case "INI_YOMI"		'ファイル数 いつも有効
			Call SUB_INI_YOMI

		Case Else	' その他の値の場合。
			'msgbox "その他"
			
		End Select
Next

on error resume next
if arg1 = "inst" then
	'============================結果表示(ログ)=====================================
	Set objStream = CreateObject("ADODB.Stream")
	objStream.Charset = "UTF-8"
	objStream.Open

	objStream.LoadFromFile(Log_File_Mei)	'追記で使用
	objStream.Position = objStream.size		'追記で使用
	objStream.WriteText "--------------",1	'区切り
	objStream.WriteText Now,1				'日付
    objStream.WriteText "OS = Windows " & Winver & " " & Bit_SU,1
	if Bit_SU = "32Bit" Then
	    objStream.WriteText "MUT-3 Ver = " & RegRead("HKEY_LOCAL_MACHINE\SOFTWARE\MMC\Mut3\MUT\APP\00\TYPE"),1
		objStream.WriteText "MUT-3 Start path = " & RegRead("HKEY_LOCAL_MACHINE\SOFTWARE\MMC\MUT3\COMMON\Build\PATH"),1
		objStream.WriteText "MUT-3 Diag SW Ver = " & RegRead("HKEY_LOCAL_MACHINE\SOFTWARE\MMC\MUT3\MUT\APP\01\Type"),1
		objStream.WriteText "MUT-3 Basic SW Ver = " & RegRead("HKEY_LOCAL_MACHINE\SOFTWARE\MMC\MUT3\MUT\APP\02\Version"),1
		objStream.WriteText "MUT-3 Basic SW Type = " & RegRead("HKEY_LOCAL_MACHINE\SOFTWARE\MMC\MUT3\MUT\APP\02\Type"),1
		objStream.WriteText "MUT-3 SMV Ver = " & RegRead("HKEY_LOCAL_MACHINE\SOFTWARE\MMC\MUT3\MUT\APP\03\Version"),1
		objStream.WriteText "MUT-3 SMV Type = " & RegRead("HKEY_LOCAL_MACHINE\SOFTWARE\MMC\MUT3\MUT\APP\03\Type"),1
	else
		objStream.WriteText "MUT-3 Ver = " & RegRead("HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\MMC\Mut3\MUT\APP\00\TYPE"),1
		objStream.WriteText "MUT-3 Start path = " & RegRead("HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\MMC\MUT3\COMMON\Build\PATH"),1
		objStream.WriteText "MUT-3 Diag SW Ver = " & RegRead("HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\MMC\MUT3\MUT\APP\01\Type"),1
		objStream.WriteText "MUT-3 Basic SW Ver = " & RegRead("HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\MMC\MUT3\MUT\APP\02\Version"),1
		objStream.WriteText "MUT-3 Basic SW Type = " & RegRead("HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\MMC\MUT3\MUT\APP\02\Type"),1
		objStream.WriteText "MUT-3 SMV Ver = " & RegRead("HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\MMC\MUT3\MUT\APP\03\Version"),1
		objStream.WriteText "MUT-3 SMV Type = " & RegRead("HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\MMC\MUT3\MUT\APP\03\Type"),1
	End if
	objStream.WriteText "",1
	if StrErr <> "" then
		objStream.WriteText StrErr,0
	Else
		objStream.WriteText MESSAGE_IN(35),1
	End If
	objStream.SaveToFile Log_File_Mei,2
	objStream.Close
	Set objStream =	 Nothing
	
elseif arg1 = "YAKUMAE" Then
	'============================結果表示(ログ)=====================================
	Set objStream = CreateObject("ADODB.Stream")
	objStream.Charset = "UTF-8"
	objStream.Open

	objStream.LoadFromFile(Log_File_Mei)	'追記で使用
	objStream.Position = objStream.size		'追記で使用
	objStream.WriteText "--------------",1	'区切り
	objStream.WriteText "確認日時:" & Now,1				'日付
	objStream.WriteText "MUT-3 Version:" & MUTVer,1			'MUT_Ver
	objStream.WriteText "",1
	if StrErr <> "" then
		objStream.WriteText StrErr,0
	Else
		objStream.WriteText MESSAGE_IN(118),1
	End If
	objStream.SaveToFile Log_File_Mei,2
	objStream.Close
	Set objStream =	 Nothing

else
	'============================結果表示(ダイアログ)=====================================
	if StrErr <> "" then
		msgbox StrErr ,16,MESSAGE_IN(0)
		WScript.Quit
	Else
		'035
		msgbox MESSAGE_IN(35),64,MESSAGE_IN(0)
		WScript.Quit
	end if
end if
on error goto 0


'++++サブルーチン+++++
Function SUB_ERR_STR1
'エラーメッセージ生成
	StrErr = StrErr & MESSAGE_IN(GetProfileString(INI_Flle, "CHECK_" & I, "MESSAGE1")) & vbCrLf
End Function

Function SUB_ERR_STR2
'エラーメッセージ生成
	StrErr = StrErr & MESSAGE_IN(GetProfileString(INI_Flle, "CHECK_" & I, "MESSAGE2")) & vbCrLf
End Function

Function SUB_Reg_Read
'レジストリからVerを読むのだ
	If Bit_SU = "32Bit" Then
		if RegRead(GetProfileString(INI_Flle, "CHECK_" & I, "REG_PATH32")) <> GetProfileString(INI_Flle, "CHECK_" & I, "VER_TI") Then
			Call SUB_ERR_STR1
		End If
	Else
		if RegRead(GetProfileString(INI_Flle, "CHECK_" & I, "REG_PATH64")) <> GetProfileString(INI_Flle, "CHECK_" & I, "VER_TI") Then
			Call SUB_ERR_STR1
		End If
	End if
End Function

Function SUB_Date_Time_Only
'ファイルの更新日をチェックするのだ
'まずファイル有無チェック
	if File_UM (GetProfileString(INI_Flle, "CHECK_" & I, "PATH")) = "File_NASHI" Then
		Call SUB_ERR_STR1
	Else
		Date_Only = GetProfileString(INI_Flle, "CHECK_" & I, "Date_Only")
		Call File_Time(GetProfileString(INI_Flle, "CHECK_" & I, "PATH"))
		'flLastMid	'最終更新日時
		'flLastMid_B '最終更新日時-1秒前
		'flLastMid_A '最終更新日時-1秒後
		Call JISA_H(flLastMid)
		'SysLastMid			'時差
		'SysLastMid_B		'1秒前
		'SysLastMid_A		'1秒後
		'msgbox flLastMid & " " & CFFDB_Date_10
		If (cdate(SysLastMid_B) =< cdate(Date_Only)) and (cdate(SysLastMid_A) => cdate(Date_Only))  _
		   or (cdate(flLastMid_B) =< cdate(Date_Only)) and (cdate(flLastMid_A) => cdate(Date_Only)) Then

		Else
			Call SUB_ERR_STR2
		End if
	End If
End Function

Function SUB_Date_Time_Bit
'ファイルの更新日をOSのBit数で切り分けてチェックするのだ
'まずファイル有無チェック
	if File_UM (GetProfileString(INI_Flle, "CHECK_" & I, "PATH")) = "File_NASHI" Then
		Call SUB_ERR_STR1
	Else
		Date_64 = GetProfileString(INI_Flle, "CHECK_" & I, "Date64")
		Date_32 = GetProfileString(INI_Flle, "CHECK_" & I, "Date32")
		Call File_Time(GetProfileString(INI_Flle, "CHECK_" & I, "PATH"))
		'flLastMid	'最終更新日時
		'flLastMid_B '最終更新日時-1秒前
		'flLastMid_A '最終更新日時-1秒後
		Call JISA_H(flLastMid)
		'SysLastMid			'時差
		'SysLastMid_B		'1秒前
		'SysLastMid_A		'1秒後
		'msgbox flLastMid & " " & CFFDB_Date_10
		if Bit_SU = "64Bit" Then
			If (cdate(SysLastMid_B) =< cdate(Date_64)) and (cdate(SysLastMid_A) => cdate(Date_64))  _
			   or (cdate(flLastMid_B) =< cdate(Date_64)) and (cdate(flLastMid_A) => cdate(Date_64)) Then

			Else
				Call SUB_ERR_STR2
			End if
		Else
			If (cdate(SysLastMid_B) =< cdate(Date_32)) and (cdate(SysLastMid_A) => cdate(Date_32))  _
			   or (cdate(flLastMid_B) =< cdate(Date_32)) and (cdate(flLastMid_A) => cdate(Date_32)) Then
			
			Else
				'013
				Call SUB_ERR_STR2
			End if
		End If
	End If
End Function

Function SUB_Date_Time_OS
'ファイルの更新日をOSの種類で切り分けてチェックするのだ
	if File_UM (GetProfileString(INI_Flle, "CHECK_" & I, "PATH")) = "File_NASHI" Then
		Call SUB_ERR_STR1
	Else
		Date_10 = GetProfileString(INI_Flle, "CHECK_" & I, "Date10")
		Date_7  = GetProfileString(INI_Flle, "CHECK_" & I, "Date7")
		Call File_Time(GetProfileString(INI_Flle, "CHECK_" & I, "PATH"))
		'flLastMid	'最終更新日時
		'flLastMid_B '最終更新日時-1秒前
		'flLastMid_A '最終更新日時-1秒後
		Call JISA_H(flLastMid)
		'SysLastMid			'時差
		'SysLastMid_B		'1秒前
		'SysLastMid_A		'1秒後
		'msgbox flLastMid & " " & Date_10
		if Winver="10." Then
			If (cdate(SysLastMid_B) =< cdate(Date_10)) and (cdate(SysLastMid_A) => cdate(Date_10))  _
			   or (cdate(flLastMid_B) =< cdate(Date_10)) and (cdate(flLastMid_A) => cdate(Date_10)) Then

			Else
				Call SUB_ERR_STR2
			End if
		Else
			If (cdate(SysLastMid_B) =< cdate(Date_7)) and (cdate(SysLastMid_A) => cdate(Date_7))  _
			   or (cdate(flLastMid_B) =< cdate(Date_7)) and (cdate(flLastMid_A) => cdate(Date_7)) Then
			
			Else
				'013
				Call SUB_ERR_STR2
			End if
		End If
	End If
End Function

Function SUB_Folder_UM
'フォルダの有無をチェックするのだ
	if GetProfileString(INI_Flle, "CHECK_" & I, "ARI_NASHI") = "ARI" Then
		If FolderUM (GetProfileString(INI_Flle, "CHECK_" & I, "PATH")) = "Folder_Nashi" Then
			Call SUB_ERR_STR1
		End If
	else
		If FolderUM (GetProfileString(INI_Flle, "CHECK_" & I, "PATH")) <> "Folder_Nashi" Then
			Call SUB_ERR_STR1
		End If
	end if
End Function

Function SUB_File_UM
'ファイル有無をチェックするのだ
	if File_UM (GetProfileString(INI_Flle, "CHECK_" & I, "PATH")) = "File_NASHI" Then
		Call SUB_ERR_STR1
	End If
End Function

Function SUB_File_UM2
'ファイル有無をチェックするのだ
	if File_UM (GetProfileString(INI_Flle, "CHECK_" & I, "PATH")) = "File_ARI" Then
		Call SUB_ERR_STR1
	End If
End Function


Function SUB_File_Size_Bit
'ファイルサイズをOSのBIT数別で判断するのだ
	if File_UM (GetProfileString(INI_Flle, "CHECK_" & I, "PATH")) = "File_NASHI" Then
		Call SUB_ERR_STR1
	else
		Call File_Time(GetProfileString(INI_Flle, "CHECK_" & I, "PATH"))
		'flLastMid	'最終更新日時
		'flLastMid_B '最終更新日時-1秒前
		'flLastMid_A '最終更新日時-1秒後
		Call JISA_H(flLastMid)
		'SysLastMid			'時差
		'SysLastMid_B		'1秒前
		'SysLastMid_A		'1秒後
		
		if Bit_SU = "64Bit" Then
			If cStr(flSize) = GetProfileString(INI_Flle, "CHECK_" & I, "Size64") Then
			
			Else
				Call SUB_ERR_STR2
			End if
		else
			if cStr(flSize) = GetProfileString(INI_Flle, "CHECK_" & I, "Size32") Then
			
			Else
				Call SUB_ERR_STR2
			End if
		end if
	End If
End Function

Function SUB_FILE_KO
'フォルダ内のファイル数を確認するのだ
	If FolderUM (GetProfileString(INI_Flle, "CHECK_" & I, "PATH")) = "Folder_Nashi" Then
		Call SUB_ERR_STR1
	Else
		If cint(GetProfileString(INI_Flle, "CHECK_" & I, "KOSU")) <> FileDisp(GetProfileString(INI_Flle, "CHECK_" & I, "PATH"),GetProfileString(INI_Flle, "CHECK_" & I, "KAKU")) Then
			Call SUB_ERR_STR2
		End If
	End If

End Function

Function SUB_INI_YOMI
'別のINIから値をとって判断するのだ
DIM INI_F, INI_S, INI_K
	if File_UM (GetProfileString(INI_Flle, "CHECK_" & I, "PATH")) = "File_NASHI" Then
		Call SUB_ERR_STR1
	else
		INI_F = GetProfileString(INI_Flle, "CHECK_" & I, "PATH")
		INI_S = GetProfileString(INI_Flle, "CHECK_" & I, "SEC")
		INI_K = GetProfileString(INI_Flle, "CHECK_" & I, "KEY")
		If GetProfileString(INI_Flle, "CHECK_" & I, "ATAI") <> GetProfileString(INI_F, INI_S, INI_K) Then
			Call SUB_ERR_STR2
		End If
	End if
end Function

'-+-+-+-+-+-+-+-+ ここから自作関数 +-+-+-+-+-+-+-+-
'================ INI読み込み 関数 ================
Function GetProfileString(StrPath, strSection, strEntry)
Dim objHandle,aData,bFound,strWork,aWork,I,Fso

Set Fso = WScript.CreateObject( "Scripting.FileSystemObject" )
Set objHandle = Fso.OpenTextFile(strPath, 1)
aData = Split(objHandle.ReadAll,vbCrLf)
objHandle.close

GetProfileString = Empty

bFound = False
For I = 0 to Ubound(aData)-1
	if bFound Then
		If Left(aData(I),1)="[" then
			Exit For
		End if
		
		strWork = LTrim(aData(I))
		If Left(strWork,Len(strEntry)) = strEntry then
			aWork = Split(strWork,"=")
			If Trim(aWork(0)) = strEntry then
				If Ubound(aWork) = 1 then
					GetProfileString = Trim(aWork(1))
					Exit For
				End if
			End if
		End if
	End if
	
	If aData(I) = "[" & strSection & "]" then
		bFound = True
	End if
Next

End Function

'============== INI書き込み ==============
Function WriteProfileString(StrPath, strSection, strEntry, strValue)
Dim objHandle,aData,bFound,strWork,aWork,I,nSection,bReplace,Fso

Set Fso = WScript.CreateObject( "Scripting.FileSystemObject" )
Set objHandle = Fso.OpenTextFile(strPath, 1)
aData = Split(objHandle.ReadAll,vbCrLf)
objHandle.close

bReplace = False
bFound = False
For I = 0 to Ubound(aData)-1
	if bFound Then
		If Left(aData(I),1)="[" then
			Exit For
		end if
		
		strWork = LTrim(aData(I))
		If Left(strWork,Len(strEntry)) = strEntry then
			aWork = Split(strWork,"=")
			If Trim(aWork(0)) = strEntry then
				If Ubound(aWork) = 1 then
					strWork = Trim(aWork(1))
					aData(I) = Replace(aData(I),strWork,strValue)
					
					strWork = Join(aData,vbCrLf)
					Set objHandle = FSO.OpenTextFile(strPath,2,True)
					objHandle.Write strWork
					objHandle.Close
					
					bReplace = True
					Exit For
				End if
			End if
		End if
	End if
	
	If aData(I) = "[" & strSection & "]" then
		nSection = I
		bFound = True
	End if
Next

If Not bReplace then
	'セクションはあるけど、エントリーがない
	If bFound Then 
		aData(nSection) = aData(nSection) & vbCrLf & strEntry & "=" & strValue
		strWork = Join(aData,vbCrLf)
		Set objHandle = FSO.OpenTextFile(strPath,2,True)
		objHandle.Write strWork
		objHandle.Close
	else
	'セクションもエントリーもない
		aData(Ubound(aData)-1) = aData(Ubound(aData)-1) & vbCrLf & "[" & strSection & "]" & vbCrlf & strEntry & "=" & strValue
		strWork = Join(aData,vbCrLf)
		Set objHandle = FSO.OpenTextFile(strPath,2,True)
		objHandle.Write strWork
		objHandle.Close
	end if
end if
End Function

'=======================更新日時==========================
Function File_Time(StrDate)
Dim objFSO
Dim objFile
Dim blnStatus

Set objFSO = Wscript.CreateObject("Scripting.FileSystemObject")
Set ObjFile = objFSO.GetFile(StrDate)
flName = objFile.Name
flSize = ObjFile.Size
flType = ObjFile.Type
flCreated = ObjFile.DateCreated
flLastAcc = ObjFile.DateLastAccessed
flLastMid = ObjFile.DateLastModified

flLastMid_B = DateAdd("s",KYO_GOSA * -1,flLastMid)				'更新時間1秒前
flLastMid_A = DateAdd("s",KYO_GOSA,flLastMid)					'更新時間1秒後
flLastMid_S = cStr(DateAdd("s",-1,flLastMid_A))
'if instr(flLastMid_S,":")=0 then
'   flLastMid_S = flLastMid_S & " 0:00:00"
'end if

flLastMid = nitiji_format(flLastMid, "yyyy/mm/dd h:nn:ss")
flLastMid_B = nitiji_format(flLastMid_B, "yyyy/mm/dd h:nn:ss")
flLastMid_A = nitiji_format(flLastMid_A, "yyyy/mm/dd h:nn:ss")
flLastMid_S = nitiji_format(flLastMid_S, "yyyy/mm/dd h:nn:ss")


Set objFSO = Nothing
Set ObjFile = Nothing

End Function

'=============== ファイル数カウント(サブフォルダは数えないで注意 =========
Function FileDisp(strPath,KAKU)
DIm objFs,objFld,objFl,objSub
Dim CNT
	CNT = 0
    Set objFs = CreateObject("Scripting.FileSystemObject")
    Set objFld = objFs.GetFolder(strPath)
    For Each objFl In objFld.Files
		'msgbox "." & KAKU
		if right(lcase(objFl.Name),len(KAKU)+1) = "." & lcase(KAKU) then
        	CNT = CNT + 1
        end if
    Next
    FileDisp = CNT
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

'============== レジストリ読み =============
Function RegRead(strReg)
Dim objWShell
Set objWShell = CreateObject ("WSCript.shell")
on error resume next
RegRead = objWShell.regread(strReg)
on error goto 0
if Err.Number <> 0 Then
	RegRead = "Nashi"
end if
Set objWShell = Nothing
End Function

'============= 時差(H) ============
Function JISA_H(flLastMid)
On Error Resume Next
dim strComputer,objWMIService,colTimeZone,objTimeZone
DIM JISAJISA
'On Error Resume Next
strComputer = "."
Set objWMIService = GetObject("winmgmts:" _
    & "{impersonationLevel=impersonate}!\\" & strComputer & "\root\cimv2")

Set colTimeZone = objWMIService.ExecQuery("Select * from Win32_TimeZone")

'msgbox flLastMid

For Each objTimeZone in colTimeZone
    'Wscript.Echo "Offset: "& objTimeZone.Bias
	' 現在日時に＋時差した日時を取得する
	JISAJISA = objTimeZone.Bias
	'msgbox JISAJISA mod 60
    'if objTimeZone.Bias mod 60 = 30 Then
	'JISAJISA = JISAJISA - 30
    'End if 
    SysLastMid = DateAdd("n",JISAJISA * -1 + 540 + SUM_Flug * 60,flLastMid)	'システム時間
    'SysLastMid = DateAdd("h",JISAJISA/60 * -1 + 9 + SUM_Flug,flLastMid)	'システム時間
    'if objTimeZone.Bias mod 60 = 30 Then
    '    'msgbox "AA"
	'SysLastMid = DateAdd("n",30 * -1 ,SysLastMid)
    'End if 
    SysLastMid_B = DateAdd("s",KYO_GOSA * -1,SysLastMid)						'システム時間1秒前
    SysLastMid_A = DateAdd("s",KYO_GOSA,SysLastMid)								'システム時間1秒後
    SysLastMid_S = cStr(DateAdd("s",-1,SysLastMid_A))							'システム時間文字列
    'if instr(SysLastMid_S,":")=0 then
	'	SysLastMid_S = SysLastMid_S & " 0:00:00"
    'end if
    
	SysLastMid = nitiji_format(SysLastMid, "yyyy/mm/dd h:nn:ss")
	SysLastMid_B = nitiji_format(SysLastMid_B, "yyyy/mm/dd h:nn:ss")
	SysLastMid_A = nitiji_format(SysLastMid_A, "yyyy/mm/dd h:nn:ss")
	SysLastMid_S = nitiji_format(SysLastMid_S, "yyyy/mm/dd h:nn:ss")

Next

'WScript.Echo SysLastMid
End Function

'==============-ファイル有無=========================
Function File_UM(filespec)
   Dim fso
   Set fso = CreateObject("Scripting.FileSystemObject")
   If (fso.FileExists(filespec)) Then
      FileUM_MSG = "File_ARI"
   Else
      FileUM_MSG = "File_NASHI"
   End If
   File_UM = FileUM_MSG
End Function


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

'===============日時のフォーマット変える===============
function nitiji_format(datetime, style)
	dim y,m,d,h,n,s,w
	y = Year(datetime)
	m = Month(datetime)
	d = Day(datetime)
	h = Hour(datetime)
	n = Minute(datetime)
	s = Second(datetime)
	w = Weekday(datetime)
	
	'h = h + 12
	'if h > 23 or h = 12 then
	'	h = h - 12
	'end if
	'if h = 23 and  n = 59 then
	'	h = h - 12
	'end if

	nitiji_format = style
	nitiji_format = Replace(nitiji_format, "yyyy", y)
	nitiji_format = Replace(nitiji_format, "yy"  , Right(y, 2))
	nitiji_format = Replace(nitiji_format, "mmm" , MonthName(m))
	nitiji_format = Replace(nitiji_format, "mm"  , Right("0" & m, 2))
	nitiji_format = Replace(nitiji_format, "m"   , m)
	nitiji_format = Replace(nitiji_format, "ddd" , WeekdayName(w))
	nitiji_format = Replace(nitiji_format, "dd"  , Right("0" & d, 2))
	nitiji_format = Replace(nitiji_format, "d"   , d)
	nitiji_format = Replace(nitiji_format, "hh"  , Right("0" & h, 2))
	nitiji_format = Replace(nitiji_format, "h"   , h)
	nitiji_format = Replace(nitiji_format, "nn"  , Right("0" & n, 2))
	nitiji_format = Replace(nitiji_format, "n"   , n)
	nitiji_format = Replace(nitiji_format, "ss"  , Right("0" & s, 2))
	nitiji_format = Replace(nitiji_format, "s"   , s)
	nitiji_format = Replace(nitiji_format, "w"   , w)
end function

'=================メッセージ取得==================
function Read_Message
	Dim inputFileName
	Dim inStream
	Dim Messa
	
	if arg1 = "YAKUMAE" Then
		inputFileName = ".\msg\msg_MAE.csv"
	else
		inputFileName = ".\msg\msg_" & Lang & ".csv"
	End if
	'出力ファイル名（書き出し先ファイル）

	'入力ストリームの生成・設定（テキスト、UTF-8）
	Set inStream = CreateObject("ADODB.Stream")
	inStream.type = 2 '1:バイナリデータ 2:テキストデータ
	inStream.charset = "UTF-8"  '入力ファイルの文字コード設定
	inStream.open
	inStream.LoadFromFile inputFileName  '入力ファイルを読み込む

	'入力ファイルから一行ずつ読み出して、出力ストリームへ書き出す
	Do While inStream.EOS = False
		'読み込んだレコードを配列に格納(頭3桁のIDを配列の番号に)
		Messa = inStream.ReadText(-2)
		if left(Messa,1) = "#" Then	'最初が#だったらコメント
		else
			MESSAGE_IN(cint(left(Messa,3))) = mid(Messa,4)
			'msgbox cint(left(Messa,3)) & " " & mid(Messa,4)
		end if
	Loop
	'ストリームを閉じる
	inStream.Close

	'オブジェクトを解放 

	Set inStream = Nothing
end function

