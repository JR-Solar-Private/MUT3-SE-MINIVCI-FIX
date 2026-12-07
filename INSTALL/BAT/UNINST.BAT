ECHO OFF
TITLE M.U.T.-III Uninstaller
CLS
ECHO M.U.T.-III is uninstalled now. Wait for a time.
CD ..\
MT3NNSTLL.exe /F.\UNINSTALL1.ini
if errorlevel 1 goto LBL_END

MT3NNSTLL.exe /F.\UNINSTALL2.ini
if errorlevel 1 goto LBL_END

START MT3NNSTLL.exe /F.\UNINSTALL_SE.ini

:LBL_END
EXIT
