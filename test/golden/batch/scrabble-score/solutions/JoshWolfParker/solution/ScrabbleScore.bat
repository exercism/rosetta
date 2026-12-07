@echo off
setlocal enabledelayedexpansion

rem if there is a hash in one of the test case strings
rem then my hash here will break it 😭
set "word=%~1#"

rem start by initializing the score to zero
set "result=0"
rem loop through each char in the word
:loop
    set "char=%word:~0,1%"
    if "%char%" equ "#" goto:endloop
    call :letter_score char _LetterScore
    set /a "result+=!_LetterScore!"
    set "word=%word:~1%"
goto:loop
:endloop

echo %result%

goto:eof

:letter_score LetterVar [RtnVar]
setlocal enabledelayedexpansion
set "c=!%~1!"
set "score=0"
set "tens=qzQZ"
set "eights=jxJX"
set "fives=kK"
set "fours=fhvwyFHVWY"
set "threes=bcmpBCMP"
set "twos=dgDG"
set "ones=aeioulnrstAEIOULNRST"
call :string_includes c tens IsIncludedTen
call :string_includes c eights IsIncludedEight
call :string_includes c fives IsIncludedFive
call :string_includes c fours IsIncludedFour
call :string_includes c threes IsIncludedThree
call :string_includes c twos IsIncludedTwo
call :string_includes c ones IsIncludedOne
if [%IsIncludedTen%]==[1] (set "score=10") else (
if [%IsIncludedEight%]==[1] (set "score=8") else (
if [%IsIncludedFive%]==[1] (set "score=5") else (
if [%IsIncludedFour%]==[1] (set "score=4") else (
if [%IsIncludedThree%]==[1] (set "score=3") else (
if [%IsIncludedTwo%]==[1] (set "score=2") else (
if [%IsIncludedOne%]==[1] (set "score=1")))))))
endlocal & set "%~2=%score%"
exit /b

:string_includes CharVar StrVar [RtnVar]
setlocal enabledelayedexpansion
set "c=!%~1!"
rem the trouble is, this means that we can't use the function
rem for a string that has a hash in it
rem 😭
set "s=!%~2!#"
:string_includes_loop
set "strchar=%s:~0,1%"
if "%strchar%" equ "#" goto:string_includes_endloop_false
if "%strchar%" equ "%c%" goto:string_includes_endloop_true
set "s=%s:~1%"
goto:string_includes_loop
:string_includes_endloop_false
endlocal & set "%~3=0"
exit /b
:string_includes_endloop_true
endlocal & set "%~3=1"
exit /b
