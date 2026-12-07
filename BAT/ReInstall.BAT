@echo off
CD /D "%~dp0"
CLS
TITLE M.U.T.-III Installer

rem if not "%~0" == "%~dp0.\%~nx0" (
rem 	start /min cmd /c,"%~dp0.\%~nx0" %*
rem 	exit
rem )

del %temp%\MUT_*.txt /q
Call opt_Re.hta
@powershell sleep 1

IF EXIST "%temp%\MUT_Cancel.txt" goto LBL_END
IF EXIST "%temp%\MUT_EXP.txt" goto LBL_EXP
IF EXIST "%temp%\MUT_GUAM.txt" goto LBL_GUAM
IF EXIST "%temp%\MUT_MEXICO.txt" goto LBL_MEXICO
del %temp%\MUT_*.txt /q
exit

:LBL_EXP
cd > nul
ECHO OFF
TITLE M.U.T.-III Update (EXP)
CLS
ECHO ******************************************************* 
ECHO *  Caution:                                           *
ECHO *   The data for "ECU Reprogramming" will be deleted  *
ECHO *   by this operation.                                *
ECHO *   Re-install the data after this operation          *
ECHO *   by using "ECU Reprogramming CD-ROM".              *
ECHO *                                                     *
ECHO ******************************************************* 
PAUSE
CLS
ECHO M.U.T.-III is updated now. Wait for a time.
CD ..\INSTALL
MT3NNSTLL.exe /F.\UNINSTALL_D.ini
if errorlevel 1 goto LBL_END

MUT3INSTALL.exe /F.\UPDATE_D.ini
if errorlevel 1 goto LBL_END

IF EXIST "C:\MUTSW\MUT3" (
IF NOT EXIST "C:\MUTSW\MUT3\CanBusDB\MUTMCB_log.ldf" (
MT3NNSTLL.exe /F.\SQL.ini
if errorlevel 1 goto LBL_END
MUT3INSTALL.exe /F.\SQL.ini
if errorlevel 1 goto LBL_END))

MUT3INSTALL.exe /F.\UPDATE_D2.ini

START MUT3INSTALL.exe /F.\UPDATE_SE_NEW.INI
goto LBL_END

:LBL_GUAM
cd > nul
TITLE M.U.T.-III Update (GUAM)
CLS
ECHO ******************************************************* 
ECHO *  Caution:                                           *
ECHO *   The data for "ECU Reprogramming" will be deleted  *
ECHO *   by this operation.                                *
ECHO *   Re-install the data after this operation          *
ECHO *   by using "ECU Reprogramming CD-ROM".              *
ECHO *                                                     *
ECHO ******************************************************* 
PAUSE
CLS
ECHO M.U.T.-III is updated now. Wait for a time.
CD ..\INSTALL
MT3NNSTLL.exe /F.\UNINSTALL_D.ini
if errorlevel 1 goto LBL_END

MUT3INSTALL.exe /F.\UPDATE_DU.ini
if errorlevel 1 goto LBL_END

IF EXIST "C:\MUTSW\MUT3" (
IF NOT EXIST "C:\MUTSW\MUT3\CanBusDB\MUTMCB_log.ldf" (
MT3NNSTLL.exe /F.\SQL.ini
if errorlevel 1 goto LBL_END
MUT3INSTALL.exe /F.\SQL.ini
if errorlevel 1 goto LBL_END))

MUT3INSTALL.exe /F.\UPDATE_D2U.ini

START MUT3INSTALL.exe /F.\UPDATE_SE_NEW_U.INI
goto LBL_END

:LBL_MEXICO
cd > nul
TITLE M.U.T.-III Update (MEXICO)
CLS
ECHO ******************************************************* 
ECHO *  Caution:                                           *
ECHO *   The data for "ECU Reprogramming" will be deleted  *
ECHO *   by this operation.                                *
ECHO *   Re-install the data after this operation          *
ECHO *   by using "ECU Reprogramming CD-ROM".              *
ECHO *                                                     *
ECHO ******************************************************* 
PAUSE
CLS
ECHO M.U.T.-III is updated now. Wait for a time.
CD ..\INSTALL
MT3NNSTLL.exe /F.\UNINSTALL_D.ini
if errorlevel 1 goto LBL_END

MUT3INSTALL.exe /F.\UPDATE_DU.ini
if errorlevel 1 goto LBL_END

IF EXIST "C:\MUTSW\MUT3" (
IF NOT EXIST "C:\MUTSW\MUT3\CanBusDB\MUTMCB_log.ldf" (
MT3NNSTLL.exe /F.\SQL.ini
if errorlevel 1 goto LBL_END
MUT3INSTALL.exe /F.\SQL.ini
if errorlevel 1 goto LBL_END))

MUT3INSTALL.exe /F.\UPDATE_D2U.ini

START MUT3INSTALL.exe /F.\UPDATE_SE_NEW_U.INI
goto LBL_END

:LBL_END
del %temp%\MUT_*.txt /q
exit