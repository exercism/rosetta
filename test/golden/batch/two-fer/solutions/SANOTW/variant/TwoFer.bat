@echo off

set "name=%~2"

REM Your code goes here

:: Instruction or Conditions
:: if input is Alice or any name || Output: One for ${name}, one for me
:: if input is blank like unkown person then || Output: One for you, one for me....

:: umm... simply checking if name is given and based on whether it is given or not we are sending result....

:: if input empty
if "%name%" == "" (
   echo One for you, one for me.
   goto :eof
)
echo One for %name%, one for me.