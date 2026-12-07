@echo off
setlocal enabledelayedexpansion

set "word=%~1"
set "result="

REM Your code goes here

:: Basically i only have to count the score based on which letter is in the word.
:: the table is
:: | Letter                       | Value |
:: | ---------------------------- | ----- |
:: | A, E, I, O, U, L, N, R, S, T | 1     |
:: | D, G                         | 2     |
:: | B, C, M, P                   | 3     |
:: | F, H, V, W, Y                | 4     |
:: | K                            | 5     |
:: | J, X                         | 8     |
:: | Q, Z                         | 10    |

:: to solve this we first need to create sets, to which there are 7 of those.
:: then uppercasing all of the cahracters and finally calculating based on if the char is within the set.

:: question is if the batch doesn't have the set system how would i achieve it?
:: well... we do have string
:: we could make the set D,G
:: then make a temp variable which has the set of DG and remove the char from the temp variable. 
:: equate that to setted set and if they do not match then add up else go for next one.

:: Checking if the input is blank...
if %word% equ "" (
   set result=0
   goto :display
)

:: SETS
set "common=AEIOULNRST"
set "uncommon=DG"
set "rare=BCMP"
set "epic=FHVWY"
set "legendary=K"
set "mythical=JX"
set "divine=QZ"

:: Getting length of the word
set len=0
:length_loop
if not "!word:~%len%, 1!" == "" (
   set /a len+=1
   goto:length_loop
)

:: SCORE CALCULATION
set score=0

:: Looping through each character
for /l %%i in (0,1,%len%) do (
   set char=!word:~%%i,1!
   if "!char!"=="" goto display
   call :calculate_points !char!
)
echo %word%

:calculate_points
set char=%~1
if "!common:%char%=!" neq "!common!" set /a score+=1
if "!uncommon:%char%=!" neq "!uncommon!" set /a score+=2
if "!rare:%char%=!" neq "!rare!" set /a score+=3
if "!epic:%char%=!" neq "!epic!" set /a score+=4
if "!legendary:%char%=!" neq "!legendary!" set /a score+=5
if "!mythical:%char%=!" neq "!mythical!" set /a score+=8
if "!divine:%char%=!" neq "!divine!" set /a score+=10
goto :eof

:display
set result=%score%
echo %result%
