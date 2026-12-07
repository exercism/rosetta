@echo off
setlocal enabledelayedexpansion

set "x=%~1"
set "y=%~2"
set "result="

REM Usage:  set /a "value=sqrt(n):n=100"
REM         echo %value%
REM '100' is the number to find the square root of '10'
set "Sqrt(N)=( x=(N)/(11*1024)+40, x=((N)/x+x)/2, x=((N)/x+x)/2, x=((N)/x+x)/2, x=((N)/x+x)/2, x=((N)/x+x)/2 )"

REM Calculate x^2
set /a "x_squared=%x% * %x%"
REM Calculate y^2
set /a "y_squared=%y% * %y%"

REM Calculate x^2 + y^2
set /a "sum_squares=%x_squared% + %y_squared%"

REM Calculate the distance squared for comparison without floating point sqrt
REM Note: The provided Sqrt function seems to be for integer square roots.
REM For real numbers, we'll compare the square of the distance to the square of the radii to avoid floating point math issues in batch.
set /a "distance_squared=%sum_squares%"

REM Define squared radii for easier comparison
set /a "inner_radius_squared=1*1"
set /a "middle_radius_squared=5*5"
set /a "outer_radius_squared=10*10"

REM Your code goes here
if %distance_squared% GTR %outer_radius_squared% (
    set "result=0"
) else if %distance_squared% GTR %middle_radius_squared% (
    set "result=1"
) else if %distance_squared% GTR %inner_radius_squared% (
    set "result=5"
) else (
    set "result=10"
)

echo %result%
