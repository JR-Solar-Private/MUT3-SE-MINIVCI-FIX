ECHO OFF
TITLE Delete of Old Databases
cls
ECHO Wait for a while!

IF NOT EXIST "C:\MUTSW\MUT3\" (GOTO LBL_XP)

CLS
ATTRIB -R -H "C:\MUTSW\MUT3\RPGDATA\CFF\*" /D /S
del /F /Q "C:\MUTSW\MUT3\RPGDATA\CFF\*.cff"
del /F /Q "C:\MUTSW\MUT3\RPGDATA\CFF_INFO_TBL.mdb"
rd /S /Q "C:\MUTSW\MUT3\RPGDATA\CFF"

GOTO LBL_END

:LBL_XP
IF NOT EXIST "%ProgramFiles%\MUT3\" (GOTO LBL_END)

CLS
ATTRIB -R -H "%ProgramFiles%\MUT3\RPGDATA\CFF\*" /D /S
del /F /Q "%ProgramFiles%\MUT3\RPGDATA\CFF\*.cff"
del /F /Q "%ProgramFiles%\MUT3\RPGDATA\CFF_INFO_TBL.mdb"
rd /S /Q "%ProgramFiles%\MUT3\RPGDATA\CFF"

:LBL_END
EXIT
