ECHO OFF
TITLE M.U.T.-III Update Type_B
CLS
ECHO M.U.T.-III is updated now. Wait for a time.
CD ..\..\..\INSTALL
MT3NNSTLL.exe /F.\UNINSTALL_RES.ini
if errorlevel 1 goto LBL_END

MUT3INSTALL.exe /F.\UPDATE_RES.ini
if errorlevel 1 goto LBL_END

MUT3INSTALL.exe /F.\UPDATE_RES2.ini

START MUT3INSTALL.exe /F.\UPDATE_SE_NEW.ini

:LBL_END
EXIT
