@echo off
setlocal enabledelayedexpansion

set "phrase=%~2 %~2 %~3 %~4 %~5 %~6 %~7 %~8 %~9"
set "acronym="

REM Your code goes here
for %%W in (%Phrase%) do (
    set "Word=%%W"
    set "acronym=!acronym!!Word:~0,1!"
)

echo !acronym!