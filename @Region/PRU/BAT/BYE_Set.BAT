ECHO OFF
TITLE M.U.T.-III Update Type_B1 (GUAM)
CLS
ECHO M.U.T.-III is updated now. Wait for a time.
CD ..\..\..\INSTALL

MUT3INSTALL.exe /F.\UPDATE_RES_B_U.ini
if errorlevel 1 goto LBL_END

START MUT3INSTALL.exe /F.\UPDATE_SE_NEW_U.ini

:LBL_END
EXIT
