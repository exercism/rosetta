@echo off
setlocal enabledelayedexpansion

set "N=%~1"

REM Your code goes here

set /a sumOfSquare=0
set /a squareOfSum=0
for /l %%i in (1,1,%N%) do (
    set /a sumOfSquare+=%%i*%%i
    set /a squareOfSum+=%%i
)
set /a squareOfSum*=squareOfSum
set /a difference=squareOfSum-sumOfSquare

echo %difference%
