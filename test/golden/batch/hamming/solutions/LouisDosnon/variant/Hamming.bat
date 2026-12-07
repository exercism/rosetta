@echo off
setlocal enabledelayedexpansion

set "row1=%~1"
set "row2=%~2"
set "result=0"

REM Your code goes here
if "%row1%" == "" (
    goto endLoop
)

if "%row2%" == "" (
    goto endLoop
)

set index=0
:loop
set lettre1=!row1:~%index%,1!
set lettre2=!row2:~%index%,1!
if "%lettre1%" == "" (
    if "%lettre2%" == "" (
        goto endLoop
    ) else (
        echo left and right strands must be of equal length
        exit 1
    )
)
if "%lettre2%" == "" (
    echo left and right strands must be of equal length
    exit 1
)

if "%lettre1%" EQU "%lettre2%" (
    set /a result+=1
)
set /a index+=1
goto loop
:endLoop

echo %result%
