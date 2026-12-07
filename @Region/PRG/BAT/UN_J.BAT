ECHO OFF
CLS
TITLE M.U.T.-Ⅲアンインストーラ
ECHO MUT-Ⅲをインストールしています。しばらくお待ちください。
CD ..\..\..\INSTALL
MT3NNSTLL.exe /F.\UNINSTALL_J1.ini
if errorlevel 1 goto LBL_END

START MT3NNSTLL.exe /F.\UNINSTALL_J2.ini

LBL_END:
EXIT
