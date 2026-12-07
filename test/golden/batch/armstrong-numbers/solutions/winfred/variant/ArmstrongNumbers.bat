@echo off
setlocal enabledelayedexpansion

set "number=%1"
set "length=0"
set "sum=0"
set "temp=%number%"

REM Determine the number of digits
:CountDigits
if not "!temp!" == "" (
    set /a length+=1
    set "temp=!temp:~1!"
    goto CountDigits
)

REM Reset temp variable for summing
set "temp=%number%"

REM Calculate the Armstrong sum
:CalculateArmstrong
if not "!temp!" == "" (
    set "digit=!temp:~1,1!"
    set /a power=1
    for /L %%i in (1,1,%length%) do (
        set /a power*=digit
    )
    set /a sum+=power
    set "temp=!temp:~1!"
    goto CalculateArmstrong
)

REM Check if the number is an Armstrong number
if "%sum%" == "%number%" (
    set "result=true"
) else (
    set "result=false"
)

echo %result%
