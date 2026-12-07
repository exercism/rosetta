@echo off
setlocal EnableDelayedExpansion

set "series=%~1"
set "sliceLength=%~2"
set "result="

REM Your code goes here
:: essentially this code is a slicer
:: where the first input is some numbers or characters
:: and the second input is the length of the slice.

:: suppose input first parameter is like 56789
:: and then the second input to be 2
:: then the output will be like [56, 67, 78, 89]

:: that is good but what if the slicing is 0 and negative? 
:: simply chcecking if the slice length is below zero then return the error type which would be slice length cannot be negative
:: and if zero then cannot be zero.

:: another condition is that the slice cannot be greater than the length of the first parameter input.

:: so imma first return false on negative and 0 slice length

if %sliceLength% lss 0 (
   set "result=slice length cannot be negative"
   goto :display
)

if %sliceLength% equ 0 (
   set "result=slice length cannot be zero"
   goto :display
)

:: taking the length of the first parameter
set len=0
call :length_loop %series%

:: Checking if slice is greater than first parameter's length.
if %sliceLength% GEQ %len% (
   set "result=slice length cannot be greater than series length"
   goto :display
)

for /l %%l in (0,1,%len%) do (
   set "sete=!series:~%%l,%sliceLength%!"

   if not "!sete!"=="" (
      call :length_loop !sete!
      if !len!==%sliceLength% (
         if defined result (
            set result=!result! !sete!!
         ) else (
            set result=!sete!
         )
      )
   )
)

:display
echo %result%
goto:eof

:: length calculator
:length_loop
set len=0
set "element=%~1"

:loop
if not "!element:~%len%,1!"=="" (
   set /a len+=1
   goto :loop
)
:stop
exit /b
