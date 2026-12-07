CD /D "%~dp0"
ECHO OFF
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
CD ..\..\..\INSTALL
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

:LBL_END
EXIT
