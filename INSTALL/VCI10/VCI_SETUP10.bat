ECHO OFF
TITLE V.C.I. SETUP
CLS
ECHO Wait for a while!

VER | FIND "Version 6.1"
if errorlevel 1 goto LBL_TEN
..\VCI7\setup.exe
goto LBL_END

:LBL_TEN
setup.exe

:LBL_END
EXIT