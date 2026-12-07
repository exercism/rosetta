@echo off
setlocal enabledelayedexpansion

set "x=%~1"
set "y=%~2"
set "result="

set "Sqrt(N)=( x=(N)/(11*1024)+40, x=((N)/x+x)/2, x=((N)/x+x)/2, x=((N)/x+x)/2, x=((N)/x+x)/2, x=((N)/x+x)/2 )"

REM √(x² + y²)
set /a "N=(x*x+y*y), geod=%Sqrt(N)%"

if defined x if defined y (
  if %geod% GEQ 10 ( set "result=0" ) ^
  else if %geod% GTR 5 ( set "result=1" ) ^
  else if %geod% GTR 1 ( set "result=5" ) ^
  else set "result=10"
) else exit /b 1

echo %result%
