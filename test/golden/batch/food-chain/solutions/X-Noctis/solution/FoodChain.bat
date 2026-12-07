@echo off
setlocal enabledelayedexpansion

::first off, there are about 8 animals in this song
::I'll set the animals as a1-a8 as the case maybe

set "a[1]=fly"
set "a[2]=spider"
set "a[3]=bird"
set "a[4]=cat"
set "a[5]=dog"
set "a[6]=goat"
set "a[7]=cow"
set "a[8]=horse"


::I want to set up the remarks
::let the remarks be r0-r9

set "r[1]="
set "r[2]=It wriggled and jiggled and tickled inside her "
set "r[3]=How absurd to swallow a bird!"
set "r[4]=Imagine that, to swallow a cat!"
set "r[5]=What a hog, to swallow a dog!"
set "r[6]=Just opened her throat and swallowed a goat!"
set "r[7]=I don't know how she swallowed a cow!"


for /l %%N in (1,1,8) do (
echo I know an old lady who swallowed a !a[%%N]! 


if %%N EQU 8 (
echo She's dead, of course!
echo.

) else (
if defined r[%%N] echo !r[%%N]!

for /l %%J in (%%N,-1,2) do (
            set /a "P=%%J-1"
            if %%J EQU 2 (
                echo She swallowed the spider to catch the fly.
            ) else (
                if !P! EQU 2 (
                    echo She swallowed the !a[%%J]! to catch the spider that wriggled and jiggled and tickled inside her.
                ) else (
                    call set "prev_animal=%%a[!P!]%%"
                    echo She swallowed the !a[%%J]! to catch the !prev_animal!.
                )
            )
        )

        echo I don't know why she swallowed the fly. Perhaps she'll die.
    )

    echo.
)












