@echo off
setlocal enabledelayedexpansion

set "hours=%~1"
set "minutes=%~2"

set /a minutesDivisor=60
set /a hoursDivisor=24

REM Your code goes here

REM Calculate total minutes from midnight
set /a total_minutes = %hours% * %minutesDivisor% + %minutes%

REM Handle negative total_minutes for subtraction scenarios
REM Ensure total_minutes is always non-negative before modulo
if %total_minutes% LSS 0 (
    REM Add multiples of 24*60 to make it positive
    set /a total_minutes = %total_minutes% + (!hoursDivisor! * !minutesDivisor! * (abs(%total_minutes%) / (!hoursDivisor! * !minutesDivisor!) + 1))
)

REM Normalize minutes
set /a minutes = %total_minutes% %% %minutesDivisor%

REM Normalize hours
set /a hours = (%total_minutes% / %minutesDivisor%) %% %hoursDivisor%

REM Ensure two-digit formatting for minutes if needed (optional but good for clock display)
if %minutes% LSS 10 (
    set "minutes=0%minutes%"
)

echo %hours%:%minutes%
