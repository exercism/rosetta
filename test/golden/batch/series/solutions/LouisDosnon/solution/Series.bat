@echo off
setlocal EnableDelayedExpansion

set "series=%~1"
set "sliceLength=%~2"
set "result="

REM Your code goes here


set length=0
:count
if "!series:~%length%,1!" == "" goto endCount
set /a length+=1
goto count
:endCount

if %sliceLength% gtr %length% (
    echo slice length cannot be greater than series length
    exit 1
) else if %sliceLength% equ 0 (
    echo slice length cannot be zero
    exit 2
) else if %sliceLength% lss 0 (
    echo slice length cannot be negative
    exit 3
)

set i=0
:loop
set "slice=!series:~%i%,%sliceLength%!"
if %i% == 0 (
    set "result=%slice%"
) else (
    set "result=%result% %slice%"
)

set /a lastIndex=i+sliceLength+1
if %lastIndex% gtr %length% (
    goto endLoop
) else (
    set /a i+=1
    goto loop
)
:endLoop

echo %result%
