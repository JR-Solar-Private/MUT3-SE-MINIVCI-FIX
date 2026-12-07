ECHO OFF
TITLE Delete of Old Databases
CLS
ECHO Wait for a while!
NET STOP MSSQL$MUT3
CLS
ECHO Wait for a while!
IF NOT EXIST "C:\MUTSW\MUT3" (GOTO LBL_END)
ECHO Wait for a while!
IF NOT EXIST "C:\MUTSW\MUT3\CanBusDB\MUTMCB_data.mdf" (
COPY "MUTMCB_data.mdf" "C:\MUTSW\MUT3\CanBusDB\MUTMCB_data.mdf")
CLS
ECHO Wait for a while!
IF NOT EXIST "C:\MUTSW\MUT3\CanBusDB\MUTMCB_log.ldf" (
COPY "MUTMCB_log.ldf" "C:\MUTSW\MUT3\CanBusDB\MUTMCB_log.ldf")
:LBL_END
EXIT