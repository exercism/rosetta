@echo off
setlocal EnableDelayedExpansion

set "input=%~1"
set "result="

REM Your code goes here
set /a n=%input%
for /l %%N in (1,1,%n%) do (
set /a squ=%%N*%%N

if "!squ!"=="%n%" (
set result=%%N

echo %%N
exit /b
)
)
