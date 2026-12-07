@echo off
SETLOCAL EnableDelayedExpansion

set "nucleotide=%~1"
set "nucleotide[A]=0"
set "nucleotide[C]=0"
set "nucleotide[G]=0"
set "nucleotide[T]=0"

REM Your code goes here
:: So based on question i have only this condition/example
:: "GATTACA" -> 'A': 3, 'C': 1, 'G': 1, 'T': 2
:: "INVALID" -> error

:: basically i have to count how many nucleotide's are present within the input.
:: or in other words count each character
:: although based on example i have to return 
:: 'A': 3, 'C': 1, 'G': 1, 'T': 2
:: and upin invalid error. or i could say [ Error ]: Invalid nucleotide in strand.
:: whichever is fancied but am going for the example version.

:: so using for loop to go through input and add them to the variables

:: In case the input is empty
if "%nucleotide%"=="" (
   goto :display
)

:: Getting the length of the string
set "len=0"
:length_loop
if not "!nucleotide:~%len%,1!"=="" (
   set /a len+=1
   goto :length_loop
)

:: Removing the new line or endpoint empty char
set /a len-=1
:: Now looping through char and counting each nucleotide
for /l %%D in (0,1,%len%) do (
   set "char=!nucleotide:~%%D,1!"

   :: Check if the char is one of the valid nucleotides (A, C, G, T)
   if "!char!"=="A" (
      set /a nucleotide[!char!]+=1
   ) else if "!char!"=="C" (
      set /a nucleotide[!char!]+=1
   ) else if "!char!"=="G" (
      set /a nucleotide[!char!]+=1
   ) else if "!char!"=="T" (
      set /a nucleotide[!char!]+=1
   ) else (
      :: In case it is not deoxyribose
      echo error
      exit /b 2
   )
)
:: echo Invalid nucleotide in strand
:: echo [ error ]
:: echo [ Error ]: Invalid nucleotide "!char!" in strand

:display
:: To get 
:: 'A': 3, 'C': 1, 'G': 1, 'T': 2

echo 'A': !nucleotide[A]!, 'C': !nucleotide[C]!, 'G': !nucleotide[G]!, 'T': !nucleotide[T]!
:: echo !nucleotide[A]!,!nucleotide[C]!,!nucleotide[G]!,!nucleotide[T]!
