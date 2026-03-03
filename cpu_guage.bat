@echo off
setlocal enabledelayedexpansion
title Live System Table
mode con: cols=40 lines=8
color 0A

:loop
:: Get both CPU and RAM in one shot (Fastest method)
for /f "tokens=2,3 delims=," %%a in ('typeperf "\Processor(_Total)\%% Processor Time" "\Memory\%% Committed Bytes In Use" -sc 1 ^| findstr /c:"."') do (
    set "cpu_raw=%%~a"
    set "mem_raw=%%~b"
    
    :: Round to 2 decimal places
    for /f "tokens=1,2 delims=." %%c in ("!cpu_raw!") do set "cpu_int=%%c" & set "cpu_dec=%%d"
    for /f "tokens=1,2 delims=." %%e in ("!mem_raw!") do set "mem_int=%%e" & set "mem_dec=%%f"
    
    set "cpu=!cpu_int!.!cpu_dec:~0,2!"
    set "mem=!mem_int!.!mem_dec:~0,2!"
)

cls
echo  ______________________________________
echo ^|  COMPONENT  ^|  CURRENT USAGE (%%)  ^|
echo ^|-------------^|----------------------^|
echo ^|  CPU        ^|  !cpu! %%             ^|
echo ^|  MEMORY     ^|  !mem! %%             ^|
echo ^|_____________^|______________________^|
echo.
echo    [ Press Ctrl+C to Terminate ]

timeout /t 1 > nul
goto loop