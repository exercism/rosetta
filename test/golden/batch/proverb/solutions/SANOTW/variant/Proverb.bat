@echo off
setlocal enabledelayedexpansion

set "inputs=%~1"
set result=

::!!!!!!! THIS HAS TWO VARIENTS ANSWER ONE WHERE INPUT IS A SINGLE STRING AND ANOTHER WHERE THERE ARE NEXT TO INFINITE ARGUMENTS (AS MANY AS 32-BIT BATCH ALLOWS)

REM Your code goes here
:: so the sentences are of such pattern

:: For want of a %~1[0] the %~1[1] was lost.
:: For want of a %~1[2] the %~1[3] was lost.
:: And all for the want of a %~1.

:: so if there is one element then we can print the
:: And all for the...
:: to be printed
:: otherwise we start from
:: For want... and then end with And all...

:: for that we could store the first element into seperate ending.

:: since it is to be dynamically handled i would need to find the number of elements are passed dynamically
:: i could take infinite arguments and echo them all out.

:: the final line will always have the line with the first char

:: ====================================================


:: switch for single or not
set c=0

if "%~1" NEQ "" (
   exit /b 0
)

:: first word
for /f "tokens=1" %%a in ("%inputs%") do set "first=%%a" 

set "finale=And all for the want of a %first%."

:: checking if there is more than one proverb
for %%a in (%inputs%) do (
   set /a c+=1
   if !c! geq 2 goto pass
)

goto :skip

:pass
set "previous="
for %%i in (%inputs%) do (
   if defined previous (
         if not defined result (
            set result=For want of a !previous! the %%i was lost.
         ) else (
            set result=!result!\nFor want of a !previous! the %%i was lost.
         )
   )
   set "previous=%%i"
)

:setter
set "result=%result%\n%finale%"
goto :display
:skip
if %c% geq 1 (
   set "result=%finale%"
)
:display
echo %result%
exit /b 0


:: ====================================================

:: :: OK SO i thought i was having array of arguments... and was wondering WHY it was giving error... apparently THE ASSERTION IS STRING. AND NOT ARGUMENTS....
:: 
:: 
:: :: switch for single or not
:: set c=0
:: 
:: :: I AM LEAVING THE BELOW AS IT IS WORKING INFINITE ARGUMENT Proverb answer
:: if "%~1" equ "" (
::    exit /b 0
:: )
:: set "finale=And all for the want of a %~1."
:: shift
:: 
:: if "%~1" equ "" (
::    set c=1
::    echo "%~1"
::    goto skip
:: )
:: 
:: CALL :LABEL %*
:: 
:: goto :display
:: 
:: :LABEL
:: if "%~1" equ "" (
::    exit /b 0
:: )
:: 
:: if "%~2" equ "" (
::    exit /b 0
:: )
:: :: Instead of setting simply echo and it will look way better.
:: if not defined result (
::    set result=For want of a %~1 the %~2 was lost.
:: ) else (
::    set result=%result%\nFor want of a %~1 the %~2 was lost.
:: )
:: :: Shift arguments and call the label again
:: shift
:: goto :LABEL
:: 
:: :display
:: set "result=%result%\n%finale%"
:: :skip
:: if %c% == 1 (
::    echo %c%
::    set "result=%finale%"
:: )
:: echo %result%
:: exit /b 0