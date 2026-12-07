@echo off
setlocal enabledelayedexpansion

set colorCode=%~1
set "result="

REM Define the color array
set colors=black brown red orange yellow green blue violet gray white

if "%colorCode%"=="" (
    REM If no input is provided, list all colors line by line
    for %%c in (%colors%) do (
        echo %%c
    )
) else (
    REM Match the input color with the array and get its index
    set "index=0"
    for %%c in (%colors%) do (
        if /i "%%c"=="%colorCode%" (
            set "result=!index!"
            goto :endloop
        )
        set /a index+=2
    )
:endloop
    REM Output the result or an error message for invalid input
    if defined result (
        echo %result%
    ) else (
        echo Invalid color code
    )
)
