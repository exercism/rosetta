@echo off
setlocal EnableDelayedExpansion

set "N=%~1"
set "result="

REM Taking precautions against empty input
if "%N%"=="" (
    echo Please Enter a valid Number
    exit /b
)

REM Taking precautions against non-positive input
if %N% LEQ 0 (
    echo Error: there is no zeroth prime
    exit /b
)

REM Main block
set /a count=0

for /l %%C in (2,1,9999) do (

    set "prime=1"
    set /a limit=%%C-1

    for /l %%D in (2,1,!limit!) do (

        set /a rem=%%C%%%%D

        if !rem! EQU 0 (
            set "prime=0"
        )
    )

    if !prime! EQU 1 (

        set /a count+=1

        if !count! EQU %N% (
            echo %%C
            exit /b
        )
    )
)