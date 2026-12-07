@echo off
SETLOCAL EnableDelayedExpansion

set "nucleotide=%~1"
set "nucleotide[A]=0"
set "nucleotide[C]=0"
set "nucleotide[G]=0"
set "nucleotide[T]=0"

REM Your code goes here
if "!nucleotide!" == "" goto endLoop
set "i=0"
:search
set "char=!nucleotide:~%i%,1!"
if "!char!" == "" (
    goto endLoop
)

if "!char!" == "A" (
    set /a "nucleotide[A]+=1"
) else if "!char!" == "C" (
    set /a "nucleotide[C]+=1"
) else if "!char!" == "G" (
    set /a "nucleotide[G]+=1"
) else if "!char!" == "T" (
    set /a "nucleotide[T]+=1"
) else (
    echo "Invalid nucleotide in strand"
    exit 1
)
set /a "i+=1"
goto search

:endLoop

echo !nucleotide[A]!,!nucleotide[C]!,!nucleotide[G]!,!nucleotide[T]!
