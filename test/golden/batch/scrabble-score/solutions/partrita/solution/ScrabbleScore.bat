@echo off
setlocal enabledelayedexpansion

set "word=%~1"
set "result=0"

REM Convert word to uppercase for case-insensitive matching
for /f "tokens=*" %%A in ("%word%") do (
    set "upper_word=%%A"
)
set "upper_word=!upper_word:a=A!"
set "upper_word=!upper_word:b=B!"
set "upper_word=!upper_word:c=C!"
set "upper_word=!upper_word:d=D!"
set "upper_word=!upper_word:e=E!"
set "upper_word=!upper_word:f=F!"
set "upper_word=!upper_word:g=G!"
set "upper_word=!upper_word:h=H!"
set "upper_word=!upper_word:i=I!"
set "upper_word=!upper_word:j=J!"
set "upper_word=!upper_word:k=K!"
set "upper_word=!upper_word:l=L!"
set "upper_word=!upper_word:m=M!"
set "upper_word=!upper_word:n=N!"
set "upper_word=!upper_word:o=O!"
set "upper_word=!upper_word:p=P!"
set "upper_word=!upper_word:q=Q!"
set "upper_word=!upper_word:r=R!"
set "upper_word=!upper_word:s=S!"
set "upper_word=!upper_word:t=T!"
set "upper_word=!upper_word:u=U!"
set "upper_word=!upper_word:v=V!"
set "upper_word=!upper_word:w=W!"
set "upper_word=!upper_word:x=X!"
set "upper_word=!upper_word:y=Y!"
set "upper_word=!upper_word:z=Z!"


for /L %%i in (0,1,999) do (
    if "!upper_word:~%%i,1!"=="" goto :end_loop
    set "char=!upper_word:~%%i,1!"

    set "char_score=0"
    if "!char!"=="A" set "char_score=1"
    if "!char!"=="E" set "char_score=1"
    if "!char!"=="I" set "char_score=1"
    if "!char!"=="O" set "char_score=1"
    if "!char!"=="U" set "char_score=1"
    if "!char!"=="L" set "char_score=1"
    if "!char!"=="N" set "char_score=1"
    if "!char!"=="R" set "char_score=1"
    if "!char!"=="S" set "char_score=1"
    if "!char!"=="T" set "char_score=1"

    if "!char!"=="D" set "char_score=2"
    if "!char!"=="G" set "char_score=2"

    if "!char!"=="B" set "char_score=3"
    if "!char!"=="C" set "char_score=3"
    if "!char!"=="M" set "char_score=3"
    if "!char!"=="P" set "char_score=3"

    if "!char!"=="F" set "char_score=4"
    if "!char!"=="H" set "char_score=4"
    if "!char!"=="V" set "char_score=4"
    if "!char!"=="W" set "char_score=4"
    if "!char!"=="Y" set "char_score=4"

    if "!char!"=="K" set "char_score=5"

    if "!char!"=="J" set "char_score=8"
    if "!char!"=="X" set "char_score=8"

    if "!char!"=="Q" set "char_score=10"
    if "!char!"=="Z" set "char_score=10"
    
    set /a "result=!result! + !char_score!"
)
:end_loop

echo %result%
