@echo off
setlocal enabledelayedexpansion

set "year=%~1"
set "result="

REM Your code goes here

:: Conditions for a leap year (in the Gregorian calendar)
::  1. Every year that is evenly divisible by 4
::  2. Unless the year is evemly divisible by 100,
::  in which case it's only a leap year if the year is also evenly divisible by 400

:: Goal to determin if the given year is a leap year.

:: Return examples:
::
:: - 1997 was not a leap year as it's not divisible by 4.
:: - 1900 was not a leap year as it's not divisible by 400.
:: - 2000 was a leap year!

:: ===================

:: ===========================================
::                 Storage
:: ===========================================

:: Taking current year
set "date=%DATE:~6,10%"

:: ===========================================
::            Pre-Calculating
:: ===========================================

:: Storing divisible output
set /a "mod4=%year% %% 4"
set /a "mod100=%year% %% 100"
set /a "mod400=%year% %% 400"

:: ===========================================
::                Checking
:: ===========================================

if "%mod4%" equ "0" (
  if "%mod100%" equ "0" (
    if "%mod400%" equ "0" (
      goto leap-year
    )
    goto not-divisible-by-400
  )
  :: Changed from `not-divisible-by-4` to leap-year
  goto leap-year
)

:: ===========================================
::        Output variable's setter
:: ===========================================

:not-divisible-by-4
::set "clause=a leap year as it's not divisible by 4."
goto past

:: ===========================================

:not-divisible-by-400
set "clause=a leap year as it's not divisible by 400."

:past
if %year% equ %date% (
  set "verb=is not"
)

if %year% gtr %date% (
  set "verb=will not be"
)

if %year% lss %date% (
  set "verb=was not"
)

goto display

:: ===========================================

:leap-year
set "clause=a leap year^!"

if %year% equ %date% (
  set "verb=is"
)

if %year% gtr %date% (
  set "verb=will be"
)


if %year% lss %date% (
  set "verb=was"
)

goto display

:: ===========================================
::                 Display
:: ===========================================

:: IF NEED BE
:: and you want the result to hold all the values and return simply result then you can set all the variables to it.
:: set "result=!year! !verb! !clause!"
:: then simply
:: echo !result!

:display
echo !year! !verb! !clause!
