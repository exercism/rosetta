@echo off
setlocal enabledelayedexpansion

set "x=%~1"
set "y=%~2"
set "result="

REM Usage:  set /a "value=!sqrt(n):n=100!"
REM         echo %value%
REM '100' is the number to find the square root of '10'
set "Sqrt(N)=( x=(N)/(11*1024)+40, x=((N)/x+x)/2, x=((N)/x+x)/2, x=((N)/x+x)/2, x=((N)/x+x)/2, x=((N)/x+x)/2 )"

REM Your code goes here
:: ----------
:: Conditions
:: ----------
:: I dart lands:-
:: outside target then 0 points
:: in the outer circle of the target then 1 point
:: in the middle circle of the target then 5 points
:: in the inner circle of the target then 10 points
:: ----------
:: radius
:: ----------
:: outer circle | 10 units
:: middle circle | 5 units
:: inner circle | 1 radius

:: Note: Centered at 0,0

:: My thoughts...
:: well we have a circle and it's algebric equation is x^2 + y^2 = r^2
:: basically this allow's us to assign points

:: and the distance from centre can be found out using this formula => d=squareRoot(x^2 + y^2)

:: since x^2 + y^2 = r^2 and the distance is squareRoot(x^2 + y^2) = d.
:: we come to conclusion that whatever the distance we get we can assign the points accordingly.


:: HOW TO KNOW WHICH POINTS TO ASSIGN WHERE?

:: well for that we can simply use the distance formula  d=squareRoot(x^2 + y^2)

:: the x and y are inputs so we simply have to simply substitute.

:: and for squareRoot we are given Sqrt(n) so we can use it for simplicity.

:: the only work we left with other than substitution is assigning the values based on where the dart lands.

:: sooo. knowing that the distance from the centre is basically same as r^2 and we can directly assign the values.

:: this should be the conditions.
:: inner circle | d <= 1       :    10
:: mid circle   | 1 < d <= 5   :    5 
:: out circle   | 5 < d <= 10  :    1
:: outside(miss)| d > 10       :    0

:: Calculations / MAIN
:main
:: Square of values
set /a x*=x
set /a y*=y

:: Sum of squares
set /a sum=x+y

:: Distance
set /a "d=!Sqrt(n):n=%sum%!"

:: Debugging: Check variables
:: echo x squared: %x%, y squared: %y%, sum: %sum%, d: %d%

:: Assigning Scores
if %d% leq 1 (
   set "result=10"
) else if %d% LSS 5 (
   set "result=5"
) else if %d% lss 10 (
   set "result=1"
) else (
   set "result=0"
)

:display
echo %result%
