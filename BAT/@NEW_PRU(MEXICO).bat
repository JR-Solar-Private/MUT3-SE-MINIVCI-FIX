@echo off
CD /D "%~dp0"
CLS
if not "%~0" == "%~dp0.\%~nx0" (
	start /min cmd /c,"%~dp0.\%~nx0" %*
	exit
)

cd > nul
TITLE M.U.T.-III install (MEXICO)
ECHO M.U.T.-III is installed now (GUAM). Wait for a time.
IF EXIST "%ProgramFiles%\MUT3" (RD /S /Q "%ProgramFiles%\MUT3")
IF EXIST "C:\MUTSW\MUT3" (RD /S /Q "C:\MUTSW\MUT3")
CLS
ECHO M.U.T.-III is installed now. Wait for a time.
CD ..\INSTALL
MUT3INSTALL.exe /F.\INSTALL_NEW1U.ini
if errorlevel 1 goto LBL_END

IF EXIST "C:\MUTSW\MUT3" (
IF NOT EXIST "C:\MUTSW\MUT3\CanBusDB\MUTMCB_log.ldf" (
MT3NNSTLL.exe /F.\SQL.ini
if errorlevel 1 goto LBL_END
MUT3INSTALL.exe /F.\SQL.ini
if errorlevel 1 goto LBL_END))

MUT3INSTALL.exe /F.\INSTALL_NEW2U.ini

START MUT3INSTALL.exe /F.\INSTALL_NEW3M.ini
goto LBL_END

:LBL_END

exit