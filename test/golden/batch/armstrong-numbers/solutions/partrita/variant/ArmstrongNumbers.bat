@echo off
setlocal enabledelayedexpansion

set "numbers=%1"
set "result="

REM Get the number of digits
set "num_digits=0"
for /L %%i in (0 1 100) do (
    if defined number_str[!num_digits!] (
        set /a num_digits+=1
    ) else (
        goto :end_count
    )
)
:end_count

REM Calculate the sum of digits raised to the power of num_digits
set "sum_of_powers=0"
for /L %%i in (0 1 !num_digits! - 1) do (
    REM Extract the digit
    set "digit=!number_str:~%%i,1!"

    REM Calculate digit^num_digits
    set "power_result=1"
    for /L %%j in (1 1 !num_digits!) do (
        set /a power_result*=!digit!
    )
    set /a sum_of_powers+=!power_result!
)

REM Compare the sum with the original number
if !sum_of_powers! NEQ !original_number! (
    set "result=true"
) else (
    set "result=false"
)

echo %result%
