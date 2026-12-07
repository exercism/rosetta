@echo off
setlocal enabledelayedexpansion

set "row1=%~1"
set "row2=%~2"
set "result="

REM Your code goes here
:: Ummmm.. so hamming distance...
:: Example
:: GAGCCTACTAACGGGAT
:: CATCGTAATGACGGCCT
:: ^ ^ ^  ^ ^    ^^
:: Based on this observation there are 7 diffrences,
:: Therefore the hamming distance is 7.
:: if going with that logic we could use the for loop
:: to count...
:: if different then count else skip

:: basically...
:: if input is empty simply setting 0
if "%row1%" equ "" (
   set "result=0"
   goto :display
)

if "%row2%" equ "" (
   set "result=0"
   goto :display
)
:: length of the first dna

set "len=0"
:dna_length1
if not "!row1:~%len%,1!"=="" (
   set /a len+=1
   goto :dna_length1
)

:: length of the second dna
set "len2=0"
:dna_length2
if not "!row2:~%len2%,1!"=="" (
   set /a len2+=1
   goto :dna_length2
)

:: Checking if the strands are of the same length
if "%len%" neq "%len2%" (
   set "result=left and right strands must be of equal length"
   goto :display
)

:: Checking the differences
set "differences=0"
for /l %%d in (0,1,%len%) do (
   set "char=!row1:~%%d,1!"

   :: If different count up
   if "!char!" neq "!row2:~%%d,1!!" (
      set /a "differences+=1"
   )
)

:: set the difference to result to display... i could literally make result equal to 0 and remove this extra variable(difference) in a way
set "result=%differences%"

:display
echo %result%
