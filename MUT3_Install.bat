@echo off
rem Split copy: big files are in parts (name.001, name.002 ...). See SPLIT_README.TXT.
rem If the parts are here, build a full copy first, then run setup from it.
if exist "%~dp0INSTALL\SE\SRC\MUT3_SE.zip.001" goto LBL_STAGE
CD /D "%~dp0"

reg query HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\MMC\Mut3\MUT\APP\00 >NUL 2>&1
rem echo %errorlevel%
if %errorlevel% == 1 goto LBL_SHINKI
cd > nul

for /f "TOKENS=1,2,*" %%I IN ('reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\MMC\Mut3\MUT\APP\00" /v "type"') do if "%%I"=="type" set VAL1=%%K
echo %VAL1:~0,3%
if %VAL1:~0,3% == PRU (
echo GUAM
cd @Region\PRU
start Mut3Check.exe
) else if %VAL1:~0,3% == PRG (
echo EXP
cd @Region\PRG
start Mut3Check.exe
) else (
%TEMP%\go_msgbox.vbs
echo msgbox "This installer can not update.",vbCritical,"M.U.T.-III update" > %TEMP%\go_msgbox.vbs & %TEMP%\go_msgbox.vbs
del %TEMP%\go_msgbox.vbs 
)

exit
:LBL_SHINKI
cd > nul
Mut3Check.exe
exit


rem ======================================================================
rem  Split copy support (not on the stock disc)
rem  MUT3_STAGE_DIR  = other folder for the full copy
rem  MUT3_STAGE_ONLY = 1: build the full copy, do not start setup
rem ======================================================================
:LBL_STAGE
setlocal
title M.U.T.-III setup - getting files ready
pushd "%~dp0"
if errorlevel 1 goto LBL_SFAIL
set "TAG=SEW23061-FIX-20261207"
set "BAD="
set JN=0
set JT=13
set "DST=%MUT3_STAGE_DIR%"
if not defined DST set "DST=%SystemDrive%\MUT3_SETUP"
call :TRYDST
if exist "%DST%\~w.tmp" goto LBL_DSTOK
if defined MUT3_STAGE_DIR goto LBL_SFAIL
set "DST=%TEMP%\MUT3_SETUP"
call :TRYDST
if not exist "%DST%\~w.tmp" goto LBL_SFAIL
:LBL_DSTOK
del /q "%DST%\~w.tmp" >nul 2>&1
if not exist "%DST%\STAGE_OK.TXT" goto LBL_BUILD
findstr /x /c:"%TAG%" "%DST%\STAGE_OK.TXT" >nul 2>&1
if not errorlevel 1 goto LBL_RUN
:LBL_BUILD
del /q "%DST%\STAGE_OK.TXT" >nul 2>&1
cls
echo ==========================================================
echo   M.U.T.-III setup: this copy has its big files in parts.
echo   A full copy is built first (about 2.9 GB) in:
echo     "%DST%"
echo   This takes a few minutes. Please wait.
echo ==========================================================
powershell -NoProfile -Command "if((New-Object IO.DriveInfo('%DST:~0,3%')).AvailableFreeSpace -lt 6GB){exit 3}" >nul 2>&1
if not errorlevel 3 goto LBL_SPACEOK
if errorlevel 4 goto LBL_SPACEOK
echo.
echo   WARNING: less than 6 GB free on %DST:~0,2%  The copy needs about 3 GB,
echo   and M.U.T.-III itself needs more. Close this window to stop.
pause
:LBL_SPACEOK
echo.
echo Copying small files...
robocopy . "%DST%" /E /XF *.0?? SPLIT_README.TXT SPLIT_FILES.TXT MUT3_Join_Only.bat /XD "%DST%" /A-:R /R:2 /W:2 /NFL /NDL /NJH /NJS /NP >nul
if errorlevel 8 goto LBL_SFAIL
echo Joining big files...
call :JOIN 50449456 251743dfd3fda414570524bac9e55381 "INSTALL\MINIVCI" "NDP40.EXE" 3
if defined BAD goto LBL_SFAIL
call :JOIN 121307088 7d2b599470e34481138444866b7e4ea6 "INSTALL\MINIVCI" "NDP48.EXE" 6
if defined BAD goto LBL_SFAIL
call :JOIN 58872081 bcfa6b3c977b28be046fbb2c3efaf5f3 "INSTALL\MUT3DIAG_V" "data2.cab" 3
if defined BAD goto LBL_SFAIL
call :JOIN 278008584 3cef695244ad16e241debf7bdfa5eda7 "INSTALL\MUT3DIAG_V" "en_sql_server_2014_express_with_service_pack_1_x86_x64_6673935.exe" 12 "INSTALL\NEWDBIN0_V" "INSTALL\NEWDBIN_V"
if defined BAD goto LBL_SFAIL
call :JOIN 38220656 cc50972311e47c2166b3feec0675211f "INSTALL\MUT3DIAG_V" "SQLEXPR32.EXE" 2 "INSTALL\NEWDBIN0_V" "INSTALL\NEWDBIN_V"
if defined BAD goto LBL_SFAIL
call :JOIN 74524000 2019a6394520a2bd3510d90ce69e05a0 "INSTALL\MUT3DIAG_V" "SQLEXPR32_x86_ENU.exe" 4 "INSTALL\NEWDBIN0_V" "INSTALL\NEWDBIN_V"
if defined BAD goto LBL_SFAIL
call :JOIN 115763632 01d53a5e1971d25eca27a72fececbee4 "INSTALL\MUT3DIAG_V" "SQLEXPR32SP2_x86_ENU.exe" 5 "INSTALL\NEWDBIN0_V" "INSTALL\NEWDBIN_V"
if defined BAD goto LBL_SFAIL
call :JOIN 27395428 cc13229ffd2d3d03606e5a2d085cc254 "INSTALL\MUT3DIAG_V\MSDE\Setup" "SqlRun.cab" 2 "INSTALL\NEWDBIN0_V\MSDE\Setup" "INSTALL\NEWDBIN_V\MSDE\Setup"
if defined BAD goto LBL_SFAIL
call :JOIN 128520961 bc72a9cf4517259b460eda365839f9fc "INSTALL\RESOURCES\SRC" "MUT3.cab" 6
if defined BAD goto LBL_SFAIL
call :JOIN 156914086 fbc35b45a8a10ffe241990fe3cf0cd73 "INSTALL\RESOURCES_U\SRC" "MUT3.cab" 7
if defined BAD goto LBL_SFAIL
call :JOIN 181429827 1ea4d0da7e2bee52b9f7cb5abeee60dc "INSTALL\SE\SRC" "MUT3_SE.zip" 8
if defined BAD goto LBL_SFAIL
call :JOIN 26979840 8dc35e4e76ef0c6f75682110ba095f49 "Tools\All_DTC_PRINT" "All_DTC_PRINT.exe" 2
if defined BAD goto LBL_SFAIL
call :JOIN 281570398 1158f4df1124127be4b1d74e954b8990 "Tools\VCI-3" "setup.exe" 12
if defined BAD goto LBL_SFAIL
if not exist "%DST%\INSTALL\SE\Saishin\Data_MEXICO\" md "%DST%\INSTALL\SE\Saishin\Data_MEXICO"
if not exist "%DST%\INSTALL\UPDATE_MUT3\SERVICE\" md "%DST%\INSTALL\UPDATE_MUT3\SERVICE"
if not exist "%DST%\INSTALL\UPDATE_MUT3_U\SERVICE\" md "%DST%\INSTALL\UPDATE_MUT3_U\SERVICE"
echo Checking all files...
set "MISS="
for /f "usebackq tokens=1* delims=|" %%a in ("SPLIT_FILES.TXT") do call :HAVE %%a "%%b"
if not defined MISS goto LBL_ALLOK
echo.
echo   WARNING: the files listed above are missing or have the wrong size.
echo   Antivirus may have removed them (some dislike the Mini VCI driver
echo   setup, INSTALL\MINIVCI\MVCIDRV.EXE). Setup may not work right.
echo   Close this window to stop. To go on anyway:
pause
goto LBL_RUN
:LBL_ALLOK
>"%DST%\STAGE_OK.TXT" echo %TAG%
if not exist "%DST%\STAGE_OK.TXT" goto LBL_SFAIL
echo Full copy is ready.
:LBL_RUN
popd
if defined MUT3_STAGE_ONLY goto LBL_ONLY
endlocal & cd /d "%DST%" & "%DST%\MUT3_Install.bat"
exit
:LBL_ONLY
echo.
echo Full copy is in "%DST%". Setup was not started.
endlocal
exit /b 0

:LBL_SFAIL
echo.
echo ERROR: could not build the full copy in "%DST%".
echo Check free disk space and that all part files (name.001 ...) are here.
popd
pause
endlocal
exit /b 1

rem make the folder, test that it can be written
:TRYDST
if not exist "%DST%\" md "%DST%" 2>nul
copy /y nul "%DST%\~w.tmp" >nul 2>&1
goto :eof

rem :JOIN size md5 "folder" "name" parts ["also folder" "also folder"]
:JOIN
set /a JN+=1
echo   [%JN%/%JT%] %~4
set "LIST="
if not exist "%DST%\%~3\" md "%DST%\%~3"
pushd "%~3"
for /L %%i in (1,1,%5) do call :ADDPART "%~4" %%i
if not defined BAD copy /b /y %LIST% "%DST%\%~3\%~4" >nul
popd
if defined BAD goto :eof
call :CHECK "%DST%\%~3\%~4" %1 %2
if defined BAD goto :eof
if "%~6"=="" goto :eof
if not exist "%DST%\%~6\" md "%DST%\%~6"
copy /b /y "%DST%\%~3\%~4" "%DST%\%~6\%~4" >nul
call :CHECK "%DST%\%~6\%~4" %1 -
if defined BAD goto :eof
if "%~7"=="" goto :eof
if not exist "%DST%\%~7\" md "%DST%\%~7"
copy /b /y "%DST%\%~3\%~4" "%DST%\%~7\%~4" >nul
call :CHECK "%DST%\%~7\%~4" %1 -
goto :eof

:ADDPART
set "PN=00%2"
set "PN=%PN:~-3%"
if not exist "%~1.%PN%" set "BAD=1"
if not exist "%~1.%PN%" echo   ERROR: part is missing: %~1.%PN%
if defined LIST set LIST=%LIST%+"%~1.%PN%"
if not defined LIST set LIST="%~1.%PN%"
goto :eof

rem :HAVE size "file"   (file from SPLIT_FILES.TXT must be in the full copy)
:HAVE
set "SZ="
for %%f in ("%DST%\%~2") do set "SZ=%%~zf"
if "%SZ%"=="%1" goto :eof
set "MISS=1"
if defined SZ echo   wrong size: %~2
if not defined SZ echo   missing: %~2
goto :eof

rem :CHECK "file" size md5   (md5 "-" = size only)
:CHECK
set "SZ="
for %%f in ("%~1") do set "SZ=%%~zf"
if "%SZ%"=="%~2" goto LBL_CHKMD5
set "BAD=1"
echo   ERROR: wrong size: %~1
goto :eof
:LBL_CHKMD5
if "%~3"=="-" goto :eof
set "H="
for /f "skip=1 delims=" %%h in ('certutil -hashfile "%~1" MD5 2^>nul') do if not defined H set "H=%%h"
if not defined H goto :eof
set "H=%H: =%"
if "%H:~31,1%"=="" goto :eof
if not "%H:~32,1%"=="" goto :eof
if /i "%H%"=="%~3" goto :eof
set "BAD=1"
echo   ERROR: file is damaged (MD5 does not match): %~1
goto :eof
