ECHO OFF
TITLE M.U.T.-III Update Type_B1 (EXP)
CLS
ECHO M.U.T.-III is updated now. Wait for a time.
CD ..\..\..\INSTALL

MUT3INSTALL.exe /F.\UPDATE_RES_B.ini
if errorlevel 1 goto LBL_END

START MUT3INSTALL.exe /F.\UPDATE_SE_NEW.ini

:LBL_END
EXIT
