@echo off
setlocal enabledelayedexpansion
set startVerse=%~2
set endVerse=%~2

REM Default values if no parameters provided
if "%startVerse%"=="" set startVerse=1
if "%endVerse%"=="" set endVerse=8

REM Define animals and their comments
set "animal[1]=fly"
set "comment[1]="
set "animal[2]=spider"
set "comment[2]=It wriggled and jiggled and tickled inside her."
set "animal[3]=bird"
set "comment[3]=How absurd to swallow a bird!"
set "animal[4]=cat"
set "comment[4]=Imagine that, to swallow a cat!"
set "animal[5]=dog"
set "comment[5]=What a hog, to swallow a dog!"
set "animal[6]=goat"
set "comment[6]=Just opened her throat and swallowed a goat!"
set "animal[7]=cow"
set "comment[7]=I don't know how she swallowed a cow!"
set "animal[8]=horse"
set "comment[8]=She's dead, of course!"

set "result="

REM Generate verses from startVerse to endVerse
for /L %%v in (%startVerse%,1,%endVerse%) do (
    call :generateVerse %%v
)

echo !result!
goto :eof

:generateVerse
set verseNum=%1
set currentAnimal=!animal[%verseNum%]!
set currentComment=!comment[%verseNum%]!

REM Special case for horse (final verse)
if "!currentAnimal!"=="horse" (
    set "result=!result!I know an old lady who swallowed a !currentAnimal!.^

!currentComment!^

^

"
    goto :eof
)

REM Start building the verse
set "verse=I know an old lady who swallowed a !currentAnimal!.^

"

REM Add animal-specific comment if it exists
if not "!currentComment!"=="" (
    set "verse=!verse!!currentComment!^

"
)

REM Build the cumulative chain
for /L %%i in (%verseNum%,-1,2) do (
    set /a prevIndex=%%i-1
    set chainAnimal=!animal[%%i]!
    set chainTarget=!animal[!prevIndex!]!
    
    if "!chainAnimal!"=="spider" (
        set "verse=!verse!She swallowed the !chainAnimal! to catch the !chainTarget!.^

"
    ) else if "!chainTarget!"=="spider" (
        set "verse=!verse!She swallowed the !chainAnimal! to catch the !chainTarget! that wriggled and jiggled and tickled inside her.^

"
    ) else (
        set "verse=!verse!She swallowed the !chainAnimal! to catch the !chainTarget!.^

"
    )
)

REM Add final refrain
set "verse=!verse!I don't know why she swallowed the fly. Perhaps she'll die.^

^

"

REM Add this verse to result
set "result=!result!!verse!"

goto :eof
