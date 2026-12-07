ECHO OFF
TITLE V.C.I. SETUP
CLS
ECHO Wait for a while!

VER | FIND "Version 6.1"
if not errorlevel 1 goto LBL_END
VER | FIND "Version 10.0"
if not errorlevel 1 goto LBL_END

CLS
ECHO Wait for a while!

VCI2000SYS_SET.bat
CLS
ECHO Wait for a while!

:LBL_END
EXIT