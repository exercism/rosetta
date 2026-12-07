@echo off
SETLOCAL EnableDelayedExpansion

set "input=%~1"
set "result="

REM Add raindrop sounds based on the input number
if %input% lss 0 (
    echo Invalid input
    exit /b 1
)

if %input% == 0 (
    echo 0
    exit /b 0
)

set /a "remainder3=%input% %% 3"
if !remainder3! == 0 (
    set "result=!result!Pling"
)

set /a "remainder5=%input% %% 5"
if !remainder5! == 0 (
    set "result=!result!Plang"
)

set /a "remainder7=%input% %% 7"
if !remainder7! == 0 (
    set "result=!result!Plong"
)

if "!result!" == "" (
    set "result=%input%"
)

echo !result!
