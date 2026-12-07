@echo off
setlocal enabledelayedexpansion

set "targetNTH=%~1"
set "result="

REM Your code goes here

REM Initialize the count of primes found and the candidate number to check.
set "prime_count=0"
set "candidate_num=1"

REM Outer loop: Continues until we find the target Nth prime.
:find_nth_prime_loop
    REM Increment the candidate number to check the next integer.
    set /a "candidate_num+=1"
    
    REM Assume the current candidate is prime until proven otherwise.
    set "is_current_num_prime=true"

    REM --- Primality Test for candidate_num ---

    REM Numbers less than or equal to 1 are not prime.
    if %candidate_num% LEQ 1 (
        set "is_current_num_prime=false"
        goto :continue_find_nth_prime_loop
    )
    REM 2 is the first and only even prime number.
    if %candidate_num% EQU 2 (
        REM is_current_num_prime is already true, no action needed.
        goto :continue_find_nth_prime_loop
    )
    REM All other even numbers are not prime.
    if %candidate_num% %% 2 EQU 0 (
        set "is_current_num_prime=false"
        goto :continue_find_nth_prime_loop
    )

    REM Check for odd divisors from 3 up to the square root of candidate_num.
    REM We use 'divisor * divisor' to avoid float arithmetic for square root.
    set /a "divisor=3"
    :check_divisor_loop
        set /a "divisor_squared = divisor * divisor"
        REM If divisor squared exceeds candidate_num, no more divisors need to be checked.
        if !divisor_squared! GTR %candidate_num% goto :end_check_divisor_loop

        REM If candidate_num is divisible by current divisor, it's not prime.
        if %candidate_num% %% !divisor! EQU 0 (
            set "is_current_num_prime=false"
            goto :end_check_divisor_loop
        )
        REM Move to the next odd divisor.
        set /a "divisor+=2"
        goto :check_divisor_loop
    :end_check_divisor_loop

:continue_find_nth_prime_loop
    REM If the current candidate number is prime, increment the count.
    if "%is_current_num_prime%"=="true" (
        set /a "prime_count+=1"
        REM If we've found the Nth prime, set the result and exit the loop.
        if !prime_count! EQU %targetNTH% (
            set "result=!candidate_num!"
            goto :end_find_nth_prime_loop
        )
    )
goto :find_nth_prime_loop

:end_find_nth_prime_loop

echo %result%
