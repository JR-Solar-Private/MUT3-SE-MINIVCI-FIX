echo off
IF NOT EXIST "C:\MUTSW\MUT3\" (GOTO LBL_XP)
CLS

IF NOT EXIST "C:\MUTSW\MUT3\RPGDATA\*.rpg" (GOTO LBL_NORPG)

IF NOT EXIST "C:\MUTSW_SE\MUT3_SE\RpgData\Full\RPG" (
	rem Dir nashi
	md "C:\MUTSW_SE\MUT3_SE\RpgData\Full\RPG"
)
ATTRIB -R -H "C:\MUTSW\MUT3\RPGDATA\*" /D /S
copy /Y /V "C:\MUTSW\MUT3\RPGDATA\*.csv" "C:\MUTSW_SE\MUT3_SE\RpgData\Full\RPG"
if errorlevel 1 goto LBL_ERR
copy /Y /V "C:\MUTSW\MUT3\RPGDATA\*.rpg" "C:\MUTSW_SE\MUT3_SE\RpgData\Full\RPG"
if errorlevel 1 goto LBL_ERR
ATTRIB +H "C:\MUTSW\MUT3\RPGDATA\*.csv"

GOTO LBL_END

:LBL_XP
IF NOT EXIST "%ProgramFiles%\MUT3\" (GOTO LBL_NOMUT3)

IF NOT EXIST "%ProgramFiles%\MUT3\RPGDATA\*.rpg" (GOTO LBL_NORPG)

IF NOT EXIST "C:\MUTSW_SE\MUT3_SE\RpgData\Full\RPG" (
	rem Dir nashi
	md "C:\MUTSW_SE\MUT3_SE\RpgData\Full\RPG"
)
ATTRIB -R -H "%ProgramFiles%\MUT3\RPGDATA\*" /D /S
copy /Y /V "%ProgramFiles%\MUT3\RPGDATA\*.csv" "C:\MUTSW_SE\MUT3_SE\RpgData\Full\RPG"
if errorlevel 1 goto LBL_ERR
copy /Y /V "%ProgramFiles%\MUT3\RPGDATA\*.rpg" "C:\MUTSW_SE\MUT3_SE\RpgData\Full\RPG"
if errorlevel 1 goto LBL_ERR
ATTRIB +H "%ProgramFiles%\MUT3\RPGDATA\*.csv"

:LBL_END
cls
echo ==========================================================
echo                         Complete!
echo ==========================================================
pause
exit

:LBL_ERR
cls
echo ==========================================================
echo                        Copy error!
echo ==========================================================
pause
exit

:LBL_NOMUT3
cls
echo ==========================================================
echo                  M.U.T.-III is not installed!
echo ==========================================================
pause
exit

:LBL_NORPG
cls
echo ==========================================================
echo    The reprogramming data is not found.
echo    Please install reprogramming data for K-Line.
echo    (M.U.T.-III ECU reprogramming CD-ROM Ver.CD3******)
echo ==========================================================
pause
exit
