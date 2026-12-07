ECHO OFF
TITLE M.U.T.-III Update
CLS
ECHO M.U.T.-III is updated now. Wait for a time.
CD ..\..\..\INSTALL
MT3NNSTLL.exe /F.\DB_V.ini
if errorlevel 1 goto LBL_END

START MUT3INSTALL.exe /F.\DB_V.ini

:LBL_END
EXIT
