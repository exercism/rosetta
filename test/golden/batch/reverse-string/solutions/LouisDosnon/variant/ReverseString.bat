@echo off
setlocal enabledelayedexpansion

set "str=%~1"
set "rev="

REM Your code goes here
set index=0

if "%str%" == "" (
    echo.
    goto end
)
:count
if "!str:~%index%,1!" == "" (
    goto loop
) else (
    set /a index+=1
    goto count
)

:loop
if %index% GTR 0 (
    set "rev=!rev!!str:~%index%,1!"
    set /a index-=1
    goto loop
) else (
    goto endLoop
)
:endLoop

echo %rev%
:end
