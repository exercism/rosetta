@echo off 
setlocal enabledelayedexpansion

set "limit=%~1"
set "result="

REM Your code goes here
if %limit% lss 2 (
    echo.
    goto end
)

for /l %%i in (2,1,%limit%) do (
    set isPrime=1
    for /l %%j in (2,1,%%i) do (
        if %%j lss %%i (
            set /a "remainder=%%i %% %%j"
            if !remainder! equ 0 (
                set isPrime=0
            )
        )
    )

    if !isPrime! equ 1 (
        if defined result (
            set "result=!result! %%i"
        ) else (
            set "result=%%i"
        )
    )
)
:end
echo %result%
