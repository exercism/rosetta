@echo off
setlocal EnableDelayedExpansion

set "series=%~1"
set "sliceLength=%~2"
set "result="

REM Your code goes here

REM Get the length of the string
set "str=%series%"
set /a len=0

:str_loop
if defined str (
    set "str=!str:~1!"
    set /a len+=1
    goto str_loop
)

REM Validate slice length
if %sliceLength% LEQ 0 (
    echo Error: number must be positive
    exit /b 1
)

if %sliceLength% GTR %len% (
    echo Error: slice length is greater than the input string length
    exit /b 1
)

REM Determine the last valid starting index
set /a last=len-sliceLength

REM Generate all contiguous slices
for /l %%I in (0,1,%last%) do (
    set "chunk=!series:~%%I,%sliceLength%!"
    echo !chunk!
)

pause
