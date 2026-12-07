@echo off
CD /D "%~dp0"
cls
echo ==========================================================
echo   Mini VCI fix: VC++ runtime, driver, J2534 shim, shortcut
echo ==========================================================

set COMMON=C:\MUTSW_SE\MUT3_SE\System\Common
if not exist "%COMMON%\MUT3_SE.exe" goto LBL_END

rem 0. .NET Framework 4.8 (MUT3_SE.exe is built for .NET 4.5; stock Win7 has only 3.5)
rem    Fresh Win7 does not trust the 4.8 setup: it lacks two Microsoft root certs.
rem    MSROOT11 = signer root (else 0x800B0109), MSROOT10 = timestamp root (else 0x80096005).
rem    So: add both certs, install 4.8. Last resort 4.0 (Win7 without SP1 blocks 4.8).
rem    Log: C:\MUTSW_SE\fix.log. "Release" value = .NET 4.5 or newer is there.
set LOG=C:\MUTSW_SE\fix.log
echo [%DATE% %TIME%] FIX.BAT start >> "%LOG%"
ver >> "%LOG%"
set NETKEY=HKLM\SOFTWARE\Microsoft\NET Framework Setup\NDP\v4\Full
reg query "%NETKEY%" /v Release >nul 2>&1
if not errorlevel 1 goto NET_OK
certutil -addstore -f Root MSROOT11.CER >> "%LOG%" 2>&1
certutil -addstore -f Root MSROOT10.CER >> "%LOG%" 2>&1
echo Installing .NET Framework 4.8, takes a few minutes...
start /wait "" NDP48.EXE /q /norestart
echo NDP48 exit %ERRORLEVEL% >> "%LOG%"
reg query "%NETKEY%" /v Release >nul 2>&1
if not errorlevel 1 goto NET_OK
reg query "%NETKEY%" /v Install >nul 2>&1
if not errorlevel 1 goto NET_OK
echo Installing .NET Framework 4.0...
start /wait "" NDP40.EXE /q /norestart
echo NDP40 exit %ERRORLEVEL% >> "%LOG%"
:NET_OK
reg query "%NETKEY%" /v Version >> "%LOG%" 2>&1

rem 1. VC++ 2015 x86 runtime (the shim needs it)
start /wait "" VCREDIST.EXE /install /quiet /norestart

rem 2. Mini VCI J2534 driver (XHorse MVCI for Etacs Decoder)
start /wait "" MVCIDRV.EXE /S

rem 3. Keep MUT's own DLL as .orig, add the shim as .j2534
fc /b "%COMMON%\MutVciPassThru.dll" SHIM.DLL >nul 2>&1
if errorlevel 1 copy /Y "%COMMON%\MutVciPassThru.dll" "%COMMON%\MutVciPassThru.dll.orig" >nul
copy /Y "%COMMON%\MutVciPassThru.dll.orig" "%COMMON%\MutVciPassThru.dll" >nul
copy /Y SHIM.DLL "%COMMON%\MutVciPassThru.dll.j2534" >nul
copy /Y ADAPTER.TXT "%COMMON%\adapter.txt" >nul
copy /Y LAUNCH.PS1 "C:\MUTSW_SE\mut_j2534.ps1" >nul

rem Launcher runs as a normal user and swaps the DLL, so Users need write access
icacls "%COMMON%\MutVciPassThru.dll*" /grant *S-1-5-32-545:M /Q >nul
icacls "%COMMON%\adapter.txt" /grant *S-1-5-32-545:M /Q >nul

rem 4. Desktop: red SE icon starts MUT through the launcher, blue non-SE icon removed
cscript //Nologo MKLNK.VBS
if defined PUBLIC del /Q /F "%PUBLIC%\Desktop\M.U.T.-3.lnk" >nul 2>&1
del /Q /F "%ALLUSERSPROFILE%\Desktop\M.U.T.-3.lnk" >nul 2>&1
del /Q /F "%USERPROFILE%\Desktop\M.U.T.-3.lnk" >nul 2>&1

:LBL_END
exit
