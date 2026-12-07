@echo off
setlocal enabledelayedexpansion

set "hours=%~1"
set "minutes=%~2"

set /a minutesDivisor=60
set /a HoursDivisor=24

REM Your code goes here
:: umm... it simply states to implement clock which handles times without dates and can add and subtract minutes in it...
:: another thing is that two clocks represent the same time should be equal to each other....

:: that's all....

:: sooooo.... parameter %~1 is hours and %~2 is minutes
:: since HoursDiivisor is 24 meaning we are dealing with military time
:: however input expected is most likely to be civillian time
:: assuming input is 5 at hours and -180 in minutes
:: adding both would turn out to be 2
:: i could simply turn hours into minutes and then subtract the time and display the clock time.
:: however an issue will arrive is that it would get stuck within 12hr clock
:: let's say we got -21 in hours and -230 in minutes
:: then we would want to have the output in 24 hr format.
:: and that too within the 24 hr zone.

:: soo.
:: we would convert the -230 minutes into hrs by dividing it by 60 which we get 3,
:: then we calculate remainder (minutes) -230 - (-3*60) which we get as -50
:: so -1 hrs and -50 minutes

:: then we normalise it
:: we are adding 60 to minutes getting 10 minutes
:: and we add -1 (or subtract 1 since, that's where we gaining 60 minutes from) to -3
:: which comes to be -4
:: -4 and 10 minutes 
:: then adding this -4 to inputted -21 resulting into -25hrs

:: then we take the remainder of hrs/25 or
:: we doing -25 mod 24 which comes to be -1
:: we add 24 to -1
:: getting 23

:: resulting into 23 hrs and 10 minutes

:: alright... now that base is relatively clear... let's try applying it

:: Debug
:: set "hours=-21"
:: set "minutes=-230"
set "hrsNormalisation=0"

:: Processing minutes
set /a "processedHours=%minutes%/minutesDivisor"
set /a "minRemainder=%minutes% - (%processedHours%*60)"
:: minRemainder is the desired minutes raw calculation

:: NORMALISING MINUTES
:: Adding 60 minutes to it IF AND ONLY IF IT'S NEGATIVE
if %minRemainder% lss 0 (
   set /a "minRemainder+=60"
   set /a "hrsNormalisation-=1"
)

:: Second factor normalisation
:: If the minutes are 60 minutes we carry 1 over to hr hand
if "%minRemainder%" geq "60" (
   set /a "minRemainder-=60"
   set /a "hrsNormalisation+=1"   
)

if "%hrsNormalisation%" lss 0 (
   set /a "processedHours+=%hrsNormalisation%"
)

:: Debug
:: echo %minutes%
:: echo %processedHours%
:: HRS
:: adding the processed hours into the inputted hours
set /a "hrsRemainder=%hours%+%processedHours%"

:: getting hours
set /a "hrsRemainder%%=24"

:: HOURS NORMALISATION
:: ONLY IF THE HOURS ARE NEGATIVE
if %hrsRemainder% lss 0 (
   set /a "hrsRemainder+=24"
)
:: Debug
:: echo g %hrsRemainder%
:: echo %hours%

:display
if %hrsRemainder% lss 10 (
   set "hours=0%hrsRemainder%"
) else (
   set "hours=%hrsRemainder%"
)

if %minRemainder% lss 10 (
   set "minutes=0%minRemainder%"
) else (
   set "minutes=%minRemainder%"
)

echo %hours%:%minutes%
