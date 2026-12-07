@echo off
setlocal enabledelayedexpansion

set "inputs=%~2"

REM Your code goes here

if "%~1"=="" exit /b

set /a count=0

for %%A in (%*) do (
    set /a count+=1
    set "W[!count!]=%%A"
)

for /l %%I in (1,1,%count%-1) do (
    set /a next=%%I+1

    call set "current=%%W[%%I]%%"
    call set "following=%%W[!next!]%%"

    echo For want of a !current! the !following! was lost.
)

echo And all for the want of a !W[1]!.

exit /b
