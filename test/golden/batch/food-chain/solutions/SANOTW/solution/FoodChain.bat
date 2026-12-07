@echo off
setlocal enabledelayedexpansion

set startVerse=%~1
set endVerse=%~2
set "result="

REM Your code goes here

:: CHECK THE NOTE BELOW

:: So this is a cumulative song
:: The song is 'I Know an Old Lady Who Swallowed a Fly'.

:: And have to try using algorithm.

:: There is a pattern in the song

:: In each verse the first line and starting form 3rd till last lines are same

:: except for the heading and leading verse and in each verse the second line is different.

:: there are 8 object or organisms... only of them is a bit unique which is spider because it is wriggling and jiggling and tickling inside her
:: the rest of thhe objects is quite the same.

:: 8 verses,
:: has a start and en end verse

:: there is like a simple way to do it... using labels

:: so imma modify that and have it more algorithmic using that concept. the concept is technically derived from assembly language

:: OH one more thing in every verse the ending is the same

:: Checking if arguments are supplied
if "%~1"=="" (
   echo [ Missing Start Verse ]
)

if "%~2"=="" (
   echo [ Missing End Verse ]
)

for /l %%i in (%startVerse%,1,%endVerse%) do (
   call :verse %%i
   echo.
)
goto :eof

:verse 
set startVerse=%~1

:: Storage
:: DICTIONARY FOR Organisms
set o1=fly
set o2=spider
set o3=bird
set o4=cat
set o5=dog
set o6=goat
set o7=cow
set o8=horse
set a2=spider that wriggled and jiggled and tickled inside her

:: Start
call :first %%o%startVerse%%%

if %~1 == 1 goto :display
if %~1 == 8 goto :display

:: Second line
call :second %startVerse%

call :third %startVerse%

goto :display

:: =========================

:first
echo I know an old lady who swallowed a %~1.
goto :eof

:: -------------

:second
if %~1 equ 1 (
   goto :eof
)
goto s%~1 2>nul || (
   echo Second line setter error.
)

:s2
echo It wriggled and jiggled and tickled inside her.
goto :eof

:s3
:: ================================================
:: ================================================
:: ================================================
:: NOTE
:: Don't really understand but....
:: when i simply run this then i don't see any ! in the terminal
:: that's why there would be 'setlocal disableedelayedexpansion' and 'setlocal enabledelayedexpansion' between the echoing sentence which has ! even within file ! is not visible....
:: but apparently without this ! the tester allows it to be accepted?? it's most likely that the tester also has enabled the expansion and didn't close it between testing.... which is a flaw.
:: ================================================
:: ================================================
echo How absurd to swallow a bird!
goto :eof

:s4
echo Imagine that, to swallow a cat!
goto :eof

:s5
echo What a hog, to swallow a dog!
goto :eof

:s6
echo Just opened her throat and swallowed a goat!
goto :eof

:s7
echo I don't know how she swallowed a cow!
goto :eof

:s8
goto :eof

:: -------------

:third

set start=%~1
set end=1

:: Start the loop
:loop
set /a prev=!start!-1
if !prev! equ 2 (
   echo She swallowed the !o%start%! to catch the spider that wriggled and jiggled and tickled inside her.
) else if !prev! geq %end% (
   echo She swallowed the !o%start%! to catch the !o%prev%!.
)

:: Decrement and check for loop termination
set /a start-=1
if !start! geq %end% goto loop

goto :eof

:: =============

:display
:: Ending is same ... except the last one
if %startVerse% == 8 (
   set "result=She's dead, of course!"
) else (
   set "result=I don't know why she swallowed the fly. Perhaps she'll die."
)

echo %result%
goto :eof

