@echo off
setlocal enabledelayedexpansion

set "x=%~1"
set "y=%~2"
set "result="

set /a "target=x*x+y*y"

set distance=1
set /a "squared=distance*distance"

:Loop
if %squared% LEQ %target% (
    set /a "distance+=1"
    set /a "squared=distance*distance"
    goto Loop
)

set result=0
if %distance% LEQ 1 (
    set result=10
) else if %distance% LEQ 5 (
    set result=5
) else if %distance% LSS 10 (
    set result=1
)

echo %result%
