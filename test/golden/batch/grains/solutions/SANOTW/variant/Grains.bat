@echo off
setlocal EnableDelayedExpansion

set "input=%~1"
set "grains="

REM Your code goes here
:: there's a simple pattern
:: the pattern is we have double the score of the previous squared number which squeared of it's previous and so and forth until 1 or 2.
:: so we can simply use a for loop.
:: the false positions can be are 0, -1, and above 31

:: FALSE CONDITIONS
if %input% leq 0 (
   set "grains=square must be between 1 and 31"
   goto :display
)

if %input% GEQ 31 (
   set "grains=square must be between 1 and 31"
   goto :display
)

:: Counting
set /a grains=1
for /l %%a in (2,1,%input%) do (
   set /a "grains*=2"
)

:display
echo %grains%
