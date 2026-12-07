ECHO OFF
TITLE Delete of Old Databases
CLS
ECHO Wait for a while!
NET STOP MSSQL$MUT3
CLS
ECHO Wait for a while!
IF NOT EXIST "C:\MUTSW\MUT3\" (GOTO LBL_XP)
IF EXIST "C:\MUTSW\MUT3\DiagDB\*.ldf" (
DEL "C:\MUTSW\MUT3\DiagDB\*.ldf")
CLS
ECHO Wait for a while!
IF EXIST "C:\MUTSW\MUT3\DiagDB\*.mdf" (
DEL "C:\MUTSW\MUT3\DiagDB\*.mdf")
CLS
ECHO Wait for a while!
IF EXIST "C:\MUTSW\MUT3\CanBusDB\" (
RD /S/Q "C:\MUTSW\MUT3\CanBusDB\")
CLS
ECHO Wait for a while!
IF EXIST "C:\MUTSW\MUT3\CanDB\" (
RD /S/Q "C:\MUTSW\MUT3\CanDB\")
GOTO LBL_END
:LBL_XP
IF NOT EXIST "%ProgramFiles%\MUT3\" (GOTO LBL_END)
IF EXIST "%ProgramFiles%\MUT3\DiagDB\*.ldf" (
DEL "%ProgramFiles%\MUT3\DiagDB\*.ldf")
CLS
ECHO Wait for a while!
IF EXIST "%ProgramFiles%\MUT3\DiagDB\*.mdf" (
DEL "%ProgramFiles%\MUT3\DiagDB\*.mdf")
CLS
ECHO Wait for a while!
IF EXIST "%ProgramFiles%\MUT3\CanBusDB\" (
RD /S/Q "%ProgramFiles%\MUT3\CanBusDB\")
CLS
ECHO Wait for a while!
IF EXIST "%ProgramFiles%\MUT3\CanDB\" (
RD /S/Q "%ProgramFiles%\MUT3\CanDB\")
:LBL_END
EXIT