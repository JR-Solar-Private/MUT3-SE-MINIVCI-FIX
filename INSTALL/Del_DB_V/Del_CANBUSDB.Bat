ECHO OFF
TITLE Delete of Old Databases
CLS
ECHO Wait for a while!
NET STOP MSSQL$MUT3
CLS
ECHO Wait for a while!
IF NOT EXIST "C:\MUTSW\MUT3\" (GOTO LBL_XP)
IF EXIST "C:\MUTSW\MUT3\CanBusDB\MUTMCB_log.ldf" (
DEL "C:\MUTSW\MUT3\CanBusDB\MUTMCB_log.ldf")
CLS
ECHO Wait for a while!
IF EXIST "C:\MUTSW\MUT3\CanBusDB\MUTMCB_data.mdf" (
DEL "C:\MUTSW\MUT3\CanBusDB\MUTMCB_data.mdf")
CLS
ECHO Wait for a while!
IF EXIST "C:\MUTSW\MUT3\CanBusDB\MUTMCB.mdf" (
DEL "C:\MUTSW\MUT3\CanBusDB\MUTMCB.mdf")
GOTO LBL_END
:LBL_XP
IF NOT EXIST "%ProgramFiles%\MUT3\" (GOTO LBL_END)
IF EXIST "%ProgramFiles%\MUT3\CanBusDB\MUTMCB_log.ldf" (
DEL "%ProgramFiles%\MUT3\CanBusDB\MUTMCB_log.ldf")
CLS
ECHO Wait for a while!
IF EXIST "%ProgramFiles%\MUT3\CanBusDB\MUTMCB_data.mdf" (
DEL "%ProgramFiles%\MUT3\CanBusDB\MUTMCB_data.mdf")
CLS
ECHO Wait for a while!
IF EXIST "%ProgramFiles%\MUT3\CanBusDB\MUTMCB.mdf" (
DEL "%ProgramFiles%\MUT3\CanBusDB\MUTMCB.mdf")
:LBL_END
EXIT