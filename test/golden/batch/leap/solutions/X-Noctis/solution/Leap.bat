@echo off
setlocal enabledelayedexpansion

set count=0
set "result=Leap Year"

:Main
set /a count+=1
REM Your code goes here
set /p Year=Enter a Year:

set /a quo4=Year%%4
set /a quo100=Year%%100
set /a quo400=Year%%400

 if %quo400%==0 (
   echo %Year% is a %result%
  ) else (
    if %quo100%==0 (
       echo %Year% is not a %result%
     ) else (
        if %quo4%==0 (
          echo %Year% is a %result%
       ) else (
           echo %Year% is not a %result%
   ) 
  )
 )
 
if %count% GEQ 5 (
echo You have reached 5 entries
echo Please wait 15 seconds...
timeout /t 15 /nobreak 
set count=0
)


GOTO :Main

