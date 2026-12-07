ECHO OFF
TITLE Tool Uninstall
CLS
ECHO Wait for a while!
IF NOT EXIST "C:\MUTSW_SE\MUT3_SE\DXA\unins000.exe" (GOTO LBL_END)
C:\MUTSW_SE\MUT3_SE\DXA\unins000.exe /silent

:LBL_END
EXIT

