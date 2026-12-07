@echo off
setlocal enabledelayedexpansion

set "N=%~1"
set "difference="

REM Your code goes here
:: So what we need to do is
:: sum the numbers from 1 - N and square them
:: then square the numbers from 1 - N and add them
:: then find the difference between the two

:: when going to the biggest squaring the numbers first and then adding them will usually end up smaller compared to when adding everything and then squaring

:: basically two simple loops with two variables and then computing differnce and displaying it...

:sum
for /l %%i in (1,1,%N%) do (
   set /a sum+=%%i
)

set /a sum_squared=%sum%*%sum%

:square
for /l %%i in (1,1,%N%) do (
   set /a square=%%i*%%i
   set /a square_summed+=square
)

:display
set /a difference=%sum_squared%-%square_summed%
echo %difference%
