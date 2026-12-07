@echo off
setlocal EnableDelayedExpansion

set "input=%~1"
set "result=1"

REM Your code goes here
:: For square root imma use a simple iterative loop where
:: i am simply going to square the number from singular digit
:: if the value is not greater than the given number then imma store it
:: otherwise imma display

:loop
set /a squared=result*result
if %squared% lss %input% (
   set /a result+=1
   goto loop
) else (
   goto display
)

:display
echo %result%