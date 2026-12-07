@echo off
setlocal enabledelayedexpansion

set "numbers=%1"
set "result="

REM Your code goes here
:: An Armstrong number is a number that is the sum of its own digits each raised to the power of the number of digits.
:: 
:: For example:
:: 
:: 9 is an Armstrong number, because 9 = 9^1 = 9
:: 10 is not an Armstrong number, because 10 != 1^2 + 0^2 = 1
:: 153 is an Armstrong number, because: 153 = 1^3 + 5^3 + 3^3 = 1 + 125 + 27 = 153
:: 154 is not an Armstrong number, because: 154 != 1^3 + 5^3 + 4^3 = 1 + 125 + 64 = 190

:: Storage
set "count=0"
set "sum=0"
set "temporary=%numbers%"

:: Getting number of digits in the number
:order
IF "%temporary%" NEQ "0" (
   set /a "count+=1"
   set /a "temporary/=10"
   goto :order
)

set "temporary=%numbers%"

:: The beginning of the operation
:isArmstrong
:: Checking Armstrong
set "sum=0"

set /a "range=%count%-1"
for /l %%a in (0,1, %range%) do (
   set "power=1"
   set "currentNum=!numbers:~%%a,1!"
   for /l %%i in (1, 1, %count%) do (
      set /a "power=!power!*!currentNum!"
   )
   set /a "sum=!sum!+!power!"
)
   :: echo [ sum ]: %sum%

if "%sum%" == "%numbers%" (
   set "result=true"
) else (
   set "result=false"
)

:display
echo %result%