@echo off
setlocal enabledelayedexpansion

set "N=%~1"
set "difference="

REM Your code goes here

REM --- Calculate the Sum of the First N Natural Numbers (S) ---
REM Formula: S = N * (N + 1) / 2
set /a "sum_of_n_temp1 = %N% + 1"
set /a "sum_of_n_numerator = %N% * !sum_of_n_temp1!"
set /a "sum_of_n = !sum_of_n_numerator! / 2"

REM --- Calculate the Square of the Sum (S^2) ---
set /a "square_of_sum = !sum_of_n! * !sum_of_n!"

REM --- Calculate the Sum of the Squares of the First N Natural Numbers (Q) ---
REM Formula: Q = N * (N + 1) * (2N + 1) / 6
set /a "sum_of_squares_temp1 = %N% + 1"
set /a "sum_of_squares_temp2 = 2 * %N% + 1"
set /a "sum_of_squares_numerator = %N% * !sum_of_squares_temp1! * !sum_of_squares_temp2!"
set /a "sum_of_squares = !sum_of_squares_numerator! / 6"

REM --- Calculate the Difference (S^2 - Q) ---
set /a "difference = !square_of_sum! - !sum_of_squares!"

echo %difference%
