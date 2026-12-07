@echo off
setlocal enabledelayedexpansion

set "year=%~1"
set "result="

REM Your code goes here

set /a "divBy4=%year% %% 4"
set /a "divBy100=%year% %% 100"
set /a "divBy400=%year% %% 400"

if "%divBy4%" neq "0" (
    set "result=0"
) else if "%divBy100%" EQU "0" (
    set "result=1"
) else if "%divBy400%" neq "0" (
    set "result=0"
) else (
    set "result=1"
)

echo %result%
