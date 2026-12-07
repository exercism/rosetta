@echo off
setlocal enabledelayedexpansion


::The exercise demands you to perform three unique computations
::One. Sum of squares
::Two. Square of sum
::Three. Difference of squares

::Example if the input string is 5
::it lists the numbers and sum them 
::%%i   %%i*%%i    sum squares
::1     1                1
::2     4                5
::3     9                14
::4     16               30
::5     25               55


set "N=%~1"
set "difference="

REM Your code goes here

::what if the user enters nothing?

if "%N%"=="" (
echo Please Enter a valid number
exit /b
)


::Setting the initial countsum of numbers to zero
set /a sum=0
set /a sum_of_squares=0

::As we progress we list out the numbers and sum 'em
for /l %%i in (1,1,%N%) do (
set /a sum+=%%i
set /a sum_of_squares+=%%i*%%i
)

::Then we define the square of the countsum, then get the difference
::of square
set /a square_sum=sum*sum
set /a difference=square_sum-sum_of_squares

echo !difference!
