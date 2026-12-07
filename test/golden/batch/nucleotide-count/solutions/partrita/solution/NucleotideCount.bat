@echo off
SETLOCAL EnableDelayedExpansion

set "nucleotide_sequence=%~1"
set "nucleotide[A]=0"
set "nucleotide[C]=0"
set "nucleotide[G]=0"
set "nucleotide[T]=0"

set "error_flag=0"

for /L %%i in (0,1,%strlen%) do (
    set "char=!nucleotide_sequence:~%%i,1!"
    if "!!char!!" equ "" goto :end_loop
    if "!char!" equ "A" (
        set /A "nucleotide[A]+=1"
    ) else if "!char!" equ "C" (
        set /A "nucleotide[C]+=1"
    ) else if "!char!" equ "G" (
        set /A "nucleotide[G]+=1"
    ) else if "!char!" equ "T" (
        set /A "nucleotide[T]+=1"
    ) else (
        set "error_flag=1"
        goto :end_loop
    )
)
:end_loop

if "%error_flag%" equ "1" (
    echo Error: Invalid character in DNA sequence.
) else (
    echo 'A': !nucleotide[A]!, 'C': !nucleotide[C]!, 'G': !nucleotide[G]!, 'T': !nucleotide[T]!
)

ENDLOCAL