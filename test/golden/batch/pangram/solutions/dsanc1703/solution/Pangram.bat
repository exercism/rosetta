@echo off
setlocal enabledelayedexpansion

set "sentence=%~1"
set "result="

REM Initialize our alphabet string, which we will use to check if the sentence contains all letters of the alphabet
set "alphabet=a b c d e f g h i j k l m n o p q r s t u v w x y z"

if "!sentence!" == "" (
    goto :resultCheck
)

REM This loop calculates the length of the sentence and stores it in variable len
set /A len=0
:strLen_Loop
if "!sentence:~%len%!" NEQ "" (
    set /A len+=1
    goto :strLen_Loop
)


REM Using the length of the sentence, we can loop through each character and check if it is an alphabet character. If so, we null that character from the alphabet array


for /L %%i in (0,1,!len!) do (
    set "char=!sentence:~%%i,1!"
        for %%a in (!alphabet!) do (
        if /I "!char!"=="%%a" (
            set "alphabet=!alphabet:%%a=!"
        )
    ) 
)

REM If the alphabet list is 'empty', then we have a pangram, otherwise it's not :(
REM The alphabet list is considered empty if it contains only spaces, so we check for that. This is because there is no list type in batch, so we have to use a string to represent the list of characters
REM echo The remaining alphabet list is: !alphabet!

:resultCheck

if "!alphabet!" == "                         " (
    set "result=true"
) else (
    set "result=false"
)

echo !result!