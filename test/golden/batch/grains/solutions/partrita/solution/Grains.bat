@echo off
setlocal EnableDelayedExpansion

REM The first argument is stored in 'input'
set "input=%~1"
set "grains="

REM Your code goes here

REM --- Function to check if a string is numeric ---
REM This is an inline check rather than a separate function call for simplicity in batch.
set "is_numeric=true"
echo %input% | findstr /R /C:"^[0-9][0-9]*$" > nul || set "is_numeric=false"

if "%is_numeric%"=="true" (
    REM --- Calculate Grains on a Specific Square ---
    set /a "square_number=%input%"

    REM Validate square number input
    if %square_number% LSS 1 (
        set "grains=Error: Square number must be 1 or greater."
        goto :end_script
    )
    if %square_number% GTR 64 (
        set "grains=Error: Square number must be 64 or less (chessboard limit)."
        goto :end_script
    )

    REM Handle the first square (base case)
    if %square_number% EQU 1 (
        set "grains=1"
        goto :end_script
    )

    REM Check for overflow for 32-bit integers
    REM Batch's 'set /a' operates on 32-bit signed integers.
    REM The maximum value for a 32-bit signed integer is 2^31 - 1 (2,147,483,647).
    REM Grains on square N is 2^(N-1).
    REM Square 32 would have 2^31 grains, which overflows a signed 32-bit integer.
    if %square_number% GTR 31 (
        set "grains=Value too large: The number of grains on square %square_number% exceeds the capacity of a 32-bit integer (2^31 - 1)."
        goto :end_script
    )

    REM Calculate 2^(square_number - 1) using a loop
    set /a "current_grains=1"
    for /L %%i in (2,1,%square_number%) do (
        set /a "current_grains*=2"
    )
    set "grains=!current_grains!"

) else (
    REM --- Calculate Total Grains (up to Batch's 32-bit limit) ---
    REM The problem states Batch can't represent grains past "day 31".
    REM This refers to the total sum. The sum of grains up to square N is 2^N - 1.
    REM The maximum total sum representable by a 32-bit signed integer is 2^31 - 1.
    REM This sum is achieved when considering all grains up to square 31 (2^31 - 1).
    set "grains=2147483647"
    REM You can add a more descriptive message here if desired, e.g.:
    REM set "grains=Total grains representable in Batch (up to square 31): 2147483647"
)

:end_script
echo %grains%
