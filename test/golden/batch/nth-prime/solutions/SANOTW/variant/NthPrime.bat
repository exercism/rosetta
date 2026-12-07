@echo off
setlocal enabledelayedexpansion

set targetNTH=%~1
set result=

REM Your code goes here
:: basically there's a number n.
:: and i have to determin the nth prime number...
:: sooo...
:: there aren't that many ways or formulae for it..
:: hmmm.....
:: imma have a loop which runs until prime count doesn't reach the targetted nth term number
:: with every loop i can check if the num is prime
:: and have another variable which counts the position once the position matches the nth position display

:: checking if zero passed
if %targetNTH% equ 0 (
   set "result=there is no zeroth prime"
   goto display
)

set count=2
set prime_count=0

:loop
if !prime_count! LEQ %targetNTH% (
   set is_prime=1
   set index=2

   :iterate
   if !index! lss !count! (
      set /a div=!count! %% !index!
      if !div! equ 0 (
         set is_prime=0
         goto not_prime
      )
      set /a index+=1
      goto iterate
   )

   :not_prime
   if !is_prime! equ 1 (
      set /a prime_count+=1
   )

   set /a count+=1
   goto loop
)

:setResult
set /a result=!count!-1
:display
echo %result%

:: PS> This is extremely small as the nth term increases... i believe that sieve of eratosthenes is far better because i can get it once and then just get the index which is the nth prime number

:: however. problem is what number should i go for?
:: based on 32 bit batch there is a limit
:: however since the number is quite big...
:: i will end up wasting resource if i count big first.

:: the other i could have max limit and count until i reach the position of which i am able to get the nth term prime

:: but then i won't be able to convert it to another language's function because i would need their max limit which although there's a limit it still becomes quite bothersome with extremely big numbers that can actually be made...

:: so need to find a formula which relatively finds the possible location of where the upper limit is and start counting.

:: printout the moment it reached the term and get it but it is only for another language but essentially the process ends up same as having it in while True statement. so that is kinda useless?? but no it's not cause can test formulae which are meant to find nth term of prime number set.