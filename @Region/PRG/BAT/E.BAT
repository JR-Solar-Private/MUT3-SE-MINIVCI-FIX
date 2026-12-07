ECHO OFF
TITLE M.U.T.-III Update
CLS
ECHO M.U.T.-III is updated now. Wait for a time.
CD ..\..\..\INSTALL
MT3NNSTLL.exe /F.\UNINSTALL_E.ini
if errorlevel 1 goto LBL_END

MUT3INSTALL.exe /F.\UPDATE_E.ini
if errorlevel 1 goto LBL_END

IF EXIST "C:\MUTSW\MUT3" (
IF NOT EXIST "C:\MUTSW\MUT3\CanBusDB\MUTMCB_log.ldf" (
MT3NNSTLL.exe /F.\SQL.ini
if errorlevel 1 goto LBL_END
MUT3INSTALL.exe /F.\SQL.ini
if errorlevel 1 goto LBL_END))

MUT3INSTALL.exe /F.\UPDATE_E2.ini

START MUT3INSTALL.exe /F.\UPDATE_SE.ini

:LBL_END
EXIT
