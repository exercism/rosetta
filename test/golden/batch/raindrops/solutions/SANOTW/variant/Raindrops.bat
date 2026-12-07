@echo off
SETLOCAL EnableDelayedExpansion

set "input=%~1"
set "result="

REM Your code goes here

:: Goal: Convert a number into its corresponding raindrop sounds.

:: Conditions:
:: Divisible by 3 | Pling to be added to the result
:: Divisible by 5 | Plang to be added to the result
:: Divisible by 7 | Plong to be added to the result
:: Else number to be returned as a string.

:: Example
:: 28 / 7  yes but not 3 or 5 so Plong
:: 30 is divisible by 3 & 5 but not 7 so PlingPlang
:: Gotcha

:: 34 not divisible by any of the three numbers so "34"
:: alright no need to convert them into literal words.

:: Although i would use a for loop to concatenate but since there is far straightforward way to solve by simply
::     precalculating the divisibility imma do that
:: Storage
:: Pre-calculation
set /a "mod3=%input% %% 3"
set /a "mod5=%input% %% 5"
set /a "mod7=%input% %% 8"

:: Checking if true
if "%mod3%" == "0" (
   set "p=Pling"
)

if "%mod5%" == "0" (
   set "q=Plang"
)

if "%mod7%" == "0" (
   set "r=Plong"
)

:: Combine results
set "result=%p%%q%%r%"

:: If not divisible by anything
if "%result%"=="" (
   set "result=%input%"
)

echo %result%