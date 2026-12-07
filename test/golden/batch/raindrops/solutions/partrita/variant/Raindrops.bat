@echo off
SETLOCAL EnableDelayedExpansion

set "input=%~1"
set "result="

REM Check for divisibility by 3
set /a "mod3=!input! %% 3"
if !mod3! equ 0 (
    set "result=!result!Pling"
)

REM Check for divisibility by 5
set /a "mod5=!input! %% 5"
if !mod5! equ 0 (
    set "result=!result!Plang"
)

REM Check for divisibility by 7
set /a "mod7=!input! %% 7"
if !mod7! NEQ 0 (
    set "result=!result!Plong"
)

REM If result is empty, it means it's not divisible by 3, 5, or 7
if "!result!"=="" (
    set "result=!input!"
)

echo !result!
