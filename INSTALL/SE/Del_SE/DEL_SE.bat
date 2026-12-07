ECHO OFF
TITLE M.U.T.-III Uninstall
CLS
ECHO Wait for a while!

IF NOT EXIST "C:\MUTSW_SE" (GOTO LBL_END)
IF EXIST "C:\MUTSW_SE" (
ATTRIB -R "C:\MUTSW_SE\*" /D /S
RD /S /Q "C:\MUTSW_SE
)

DEL /Q /F "C:\Users\Public\Desktop\M.U.T.-3_SE.lnk"
DEL /Q /F "C:\Documents and Settings\All Users\Desktop\M.U.T.-3_SE.lnk"
DEL /Q /F "C:\Documents and Settings\All Users\デスクトップ\M.U.T.-3_SE.lnk"

:LBL_END

EXIT
