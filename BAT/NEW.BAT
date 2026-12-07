@echo off
CD /D "%~dp0"
CLS
TITLE M.U.T.-III Installer

if not "%~0" == "%~dp0.\%~nx0" (
	start /min cmd /c,"%~dp0.\%~nx0" %*
	exit
)

del %temp%\MUT_*.txt /q
Call opt.hta
@powershell sleep 1

IF EXIST "%temp%\MUT_Cancel.txt" goto LBL_END
IF EXIST "%temp%\MUT_EXP.txt" goto LBL_EXP
IF EXIST "%temp%\MUT_GUAM.txt" goto LBL_GUAM
IF EXIST "%temp%\MUT_MEXICO.txt" goto LBL_MEXICO
del %temp%\MUT_*.txt /q
exit

:LBL_EXP
cd > nul
TITLE M.U.T.-III install (EXP)
del %temp%\MUT_*.txt /q
ECHO M.U.T.-III is installed now (EXP). Wait for a time.
IF EXIST "%ProgramFiles%\MUT3" (RD /S /Q "%ProgramFiles%\MUT3")
IF EXIST "C:\MUTSW\MUT3" (RD /S /Q "C:\MUTSW\MUT3")
CLS
ECHO M.U.T.-III is installed now. Wait for a time.
CD ..\INSTALL
MUT3INSTALL.exe /F.\INSTALL_NEW1.ini
if errorlevel 1 goto LBL_END

IF EXIST "C:\MUTSW\MUT3" (
IF NOT EXIST "C:\MUTSW\MUT3\CanBusDB\MUTMCB_log.ldf" (
MT3NNSTLL.exe /F.\SQL.ini
if errorlevel 1 goto LBL_END
MUT3INSTALL.exe /F.\SQL.ini
if errorlevel 1 goto LBL_END))

MUT3INSTALL.exe /F.\INSTALL_NEW2.ini

START MUT3INSTALL.exe /F.\INSTALL_NEW3.ini
goto LBL_END

:LBL_GUAM
cd > nul
TITLE M.U.T.-III install (GUAM)
del %temp%\MUT_*.txt /q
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

START MUT3INSTALL.exe /F.\INSTALL_NEW3U.ini
goto LBL_END

:LBL_MEXICO
cd > nul
TITLE M.U.T.-III install (MEXICO)
del %temp%\MUT_*.txt /q
ECHO M.U.T.-III is installed now (MEXICO). Wait for a time.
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
del %temp%\MUT_*.txt /q
exit