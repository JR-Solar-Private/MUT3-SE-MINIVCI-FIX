CD /D "%~dp0"
@echo off

cls
echo ==========================================================
Echo      M.U.T.-III SE is installed now. Wait for a time.
echo ==========================================================

CSCRIPT //Nologo SE_install.vbs
cacls C:\MUTSW_SE\MUT3_SE /E /T /G MUTUSERS:F | Echo off
ATTRIB -R "C:\MUTSW_SE\MUT3_SE\*" /D /S

if exist "%systemroot%\SysWOW64" (
rem copy .\x64\*.* C:\MUTSW_SE\MUT3_SE\System\Common\*.*
rem cacls C:\MUTSW_SE\MUT3_SE /E /T /G MUTUSERS:F | Echo off
rem ATTRIB -R -H "C:\MUTSW_SE\MUT3_SE\*" /D /S
)

rem ========================================================

rem DXA Apli
if not exist "C:\MUTSW_SE\MUT3_SE\DXA\DXA.exe" (
	rem File nashi
	if not exist "C:\MUTSW_SE\MUT3_SE\DXA" (
		rem Dir nashi
		md "C:\MUTSW_SE\MUT3_SE\DXA"
	)
	copy ".\Tool\DXA.exe" "C:\MUTSW_SE\MUT3_SE\DXA"
)

CLS
ATTRIB -R -H "C:\MUTSW\MUT3\RPGDATA\CFF\*" /D /S
del /F /Q "C:\MUTSW\MUT3\RPGDATA\CFF\*.cff"
rd /S /Q "C:\MUTSW\MUT3\RPGDATA\CFF"

ATTRIB -R -H "C:\MUTSW\MUT3\DiagDB\CBF\*" /D /S
del "C:\MUTSW\MUT3\DiagDB\CBF\*.cbf"
rd /S /Q "C:\MUTSW\MUT3\DiagDB\CBF"

IF NOT EXIST "C:\MUTSW_SE\MUT3_SE\RpgData\Full\RPG" (
	rem Dir nashi
	md "C:\MUTSW_SE\MUT3_SE\RpgData\Full\RPG"
)
ATTRIB -R -H "C:\MUTSW\MUT3\RPGDATA\*" /D /S
copy /Y /V "C:\MUTSW\MUT3\RPGDATA\*.csv" "C:\MUTSW_SE\MUT3_SE\RpgData\Full\RPG"
copy /Y /V "C:\MUTSW\MUT3\RPGDATA\*.rpg" "C:\MUTSW_SE\MUT3_SE\RpgData\Full\RPG"
ATTRIB +H "C:\MUTSW\MUT3\RPGDATA\*.csv"
GOTO LBL_END

:LBL_END
exit
