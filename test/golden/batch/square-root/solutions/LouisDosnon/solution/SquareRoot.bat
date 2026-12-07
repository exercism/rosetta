@echo off
setlocal EnableDelayedExpansion

set "input=%~1"
set "result="

REM Your code goes here

set result=1
:loop
set /a square=result*result
if %input% gtr %square% (
    set /a result+=1
    goto loop
) else (
    goto endLoop
)
:endLoop

echo %result%
