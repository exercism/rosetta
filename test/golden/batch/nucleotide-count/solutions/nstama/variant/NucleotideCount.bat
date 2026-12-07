@echo off
setlocal enabledelayedexpansion

set "nucleotide=%~2"
set "nucleotide[A]=0"
set "nucleotide[C]=0"
set "nucleotide[G]=0"
set "nucleotide[T]=0"

if not defined nucleotide goto :end

for /f "delims=ACGT" %%x in ("%nucleotide%") do (
  echo Invalid nucleotide in strand
  exit /b 1
)

for /L %%i in (0,1,255) do (
  set "nt=!nucleotide:~%%i,1!"
  set /a nucleotide[!nt!]+=1
  if not defined nt goto :end
)

:end
echo !nucleotide[A]!,!nucleotide[C]!,!nucleotide[G]!,!nucleotide[T]!
