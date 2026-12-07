CD /D "%~dp0"
TITLE Write The Version of M.U.T.-III
ECHO Just a moment, please!
if exist "%systemroot%\SysWOW64" (
regedit /s Version64.reg
) else (
regedit /s Version32.reg
)
exit