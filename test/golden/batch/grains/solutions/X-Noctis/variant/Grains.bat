@echo off
setlocal EnableDelayedExpansion

set "input=%~1"
set /a grains=0

REM Your code goes here
set /a result=1
set /a n=input-1
set /a b=2

:: Batch overflows after square 31
if %input% GEQ 31 (
    echo Error: Batch limit reached, negative result expected
    exit /b 1
)

if %input% LSS 1 (
    echo Error: square must be between 1 and 31
    exit /b 1
)

for /l %%i in (1,1,%n%) do (
    set /a grains+=result
    set /a result*=b
)

REM Add the grains from the last square
set /a grains+=result

echo %grains%