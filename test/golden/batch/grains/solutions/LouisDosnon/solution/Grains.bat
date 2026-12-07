@echo off
setlocal EnableDelayedExpansion

set "input=%~1"
set "grains="

REM Your code goes here
if %input% lss 1 (
    echo square must be between 1 and 31
    exit 1
) else if %input% gtr 31 (
    echo square must be between 1 and 31
    exit 1
) else if %input% equ 31 (
    set grains=1073741824
) else (
    set grains=1
    for /l %%i in (2,1,%input%) do (
        set /a grains+=grains
    )
)

echo %grains%
