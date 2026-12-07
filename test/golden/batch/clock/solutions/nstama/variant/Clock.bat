@echo off
setlocal enabledelayedexpansion

set "hours=%~1"
set "minutes=%~2"

set /a minutes = hours / 60 + minutes %% 1440
if %minutes% LSS 0 set /a minutes = (minutes %% 1440 + 1440) %% 1440

set /a hours = minutes / 60 %% 24
set /a minutes = minutes %% 60

set "hours=0%hours%"
set "minutes=0%minutes%"
echo %hours:~-2%:%minutes:~-2%
