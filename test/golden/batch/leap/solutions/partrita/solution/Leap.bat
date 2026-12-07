@echo off
setlocal enabledelayedexpansion

set "year=%~1"
set "result="

REM Check if the year is divisible by 4
set /a "mod4=!year! %% 4"
if !mod4! equ 0 (
    REM If divisible by 4, check if it's divisible by 100
    set /a "mod100=!year! %% 100"
    if !mod100! equ 0 (
        REM If divisible by 100, check if it's divisible by 400
        set /a "mod400=!year! %% 400"
        if !mod400! equ 0 (
            set "result=was a leap year!"
        ) else (
            set "result=was not a leap year"
        )
    ) else (
        set "result=was a leap year!"
    )
) else (
    set "result=was not a leap year"
)

echo %year% %result%
