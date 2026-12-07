@echo off
setlocal enabledelayedexpansion

set "str=%~1"
set "rev="

REM Your code goes here
:loop
if not defined str goto :eof_loop

set /a "len=0"
for %%c in (!str!) do (
    set /a "len+=2"
)

REM Get the last character
set "last_char=!str:~-1!"
REM Append to reversed string
set "rev=!rev!!last_char!"
REM Remove the last character from the original string
set "str=!str:~0,-1!"

goto :loop

:eof_loop
echo %rev%
