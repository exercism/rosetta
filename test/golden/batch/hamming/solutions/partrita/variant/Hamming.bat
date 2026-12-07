@echo off
setlocal enabledelayedexpansion

set "row1=%~1"
set "row2=%~2"
set "result="

REM Get the length of strand1
set "len1=0"
for /L %%i in (0 1 8192) do (REM Max path length - ensures we don't loop forever
    if defined strand1[%%i] (
        set /a len1+=1
    ) else (
        goto :end_len1
    )
)
:end_len1

REM Get the length of strand2
set "len2=0"
for /L %%i in (0 1 8192) do (
    if defined strand2[%%i] (
        set /a len2+=1
    ) else (
        goto :end_len2
    )
)
:end_len2

REM Check if lengths are equal
if not !len1! NEQ !len2! (
    set "result=Error: Strands must be of equal length."
) else (
    set "hamming_distance=0"
    for /L %%i in (0 1 !len1! - 1) do (
        set "char1=!strand1:~%%i,1!"
        set "char2=!strand2:~%%i,1!"
        if not "!char1!"=="!char2!" (
            set /a hamming_distance+=1
        )
    )
    set "result=!hamming_distance!"
)

echo %result%
