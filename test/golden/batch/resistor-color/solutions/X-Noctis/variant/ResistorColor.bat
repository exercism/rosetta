@echo off
setlocal enabledelayedexpansion

set "code1=%~1"
set "code2=%~2"
set "code3=%~3"

:continue
REM Your code goes here
set /a black=0
set /a brown=1
set /a red=2
set /a orange=3
set /a yellow=4
set /a green=5
set /a blue=6
set /a violet=7
set /a grey=8
set /a white=9


if "%code3%"=="" (
call set "result0=%%%code1%%%"
call set "result1=%%%code2%%%"

set "result=!result0!!result1!"

echo !result!

) else (
call set "result0=%%%code1%%%"
call set "result1=%%%code2%%%"
call set "result2=%%%code3%%%"

set "result3=!result0!!result1!"

set /a factor=1

for /l %%N in (1,1,!result2!) do (
set /a factor*=10
)
set /a result4=!result3!*!factor!
)

if !result4! GTR 1000000000 (
    set /a value=result4/1000000000
    echo !value! gigaohms
) else if !result4! GEQ 1000000 (
    set /a value=result4/1000000
    echo !value! megaohms
) else if !result4! GEQ 1000 (
    set /a value=result4/1000
    echo !value! kiloohms
) else (
    echo !result4! ohms
)

