CD /D "%~dp0"
@echo off

IF NOT EXIST "C:\MUTSW_SE\MUT3_SE\RpgData\Full\RPG" (
	rem Dir nashi
	md "C:\MUTSW_SE\MUT3_SE\RpgData\Full\RPG"
)
copy /Y /V ".\Data_GUAM\*.csv" "C:\MUTSW_SE\MUT3_SE\RpgData\Full\RPG"
copy /Y /V ".\Data_GUAM\*.rpg" "C:\MUTSW_SE\MUT3_SE\RpgData\Full\RPG"
