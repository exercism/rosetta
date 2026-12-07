@echo off 
setlocal enabledelayedexpansion

set "limit=%~1"
set "result="

REM Your code goes here
:: Sieve of Eratosthenes is quite simple

:: basically first we leave everything unmarked
:: then we take the first unmarked which is 2 (1 is dividing all) and remove all the numbers divisible by 2 or mark them not prime and put 2 as prime.

:: then we take another number which ain't marked and mark that as prime and rest as not prime.

:: checking if it is below 2
if %limit% lss 2 goto end

:: first we take arrays or build an array which stores all the unmakred numbers from 2 till n (inputted limit)

for /l %%n in (2,1,%limit%) do (
   set list=!list! %%n
)

:: DEBUG
:: echo %list%

:: now we simply take the first number and multiply it starting with 2 and increment it one by one. if the product equates to the number which is in the unmarked list we remove it in batch i simply replaced the number with either 0 or 1. 0 means unmarked

:: if the product is greater than the limit(n) than we stop

:: Sieve algorithm
for /l %%i in (2,1,%limit%) do (
   if !list[%%i]! NEQ 0 (
      if defined prime (
         set "prime=!prime! %%i"
      ) else (
         set "prime=%%i"
      )

      for /l %%j in (%%i,%%i,%limit%) do (
            set "list[%%j]=1"
      )
   )
)

set result=%prime%
echo %result%
:end
