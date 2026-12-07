@echo off
setlocal enabledelayedexpansion

set "str=%~1"
set "rev="

REM Your code goes here
:: a simple code which reverses the string.
:: there are several ways to do it. one of the methods that i most commonly used is taking string length then reverse using for loop or create a file and then reverse that using rev however i recently found a loop
:: the loop basically selects the end char and then stores it and then deletes the last char or replaces it and then moves forward.
:: which i found pretty cool tho if need to re-use the same value then most likely would want to store that value into another variable
:: otherwise it seems to be linear.

if "%str%"=="" (
   exit /b
)

:loop
if not "%str%"=="" (
   set "latChar=!str:~-1!"
   set "rev=!rev!!latChar!"
   set "str=!str:~0,-1!"
   goto :loop
)

:display
:: if anyone is reading this line.
:: in batch MAKE SURE TO ENSURE THAT AFTER %rev% THERE IS NO SPACE
:: OTHERWISE YOU WOULD BE ASKING WHY IS IT FAILING  xD
echo %rev%

:: Below is using the file method version
:: 
:: echo %str% > temp.txt
:: for /f "delims=" %%i in ('type temp.txt ^| rev') do set "rev=%%i"
:: del temp.txt
