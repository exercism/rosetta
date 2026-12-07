@echo off
setlocal enabledelayedexpansion

REM Input parameters
set startVerse=%~1
set endVerse=%~2
set "result="

REM Define the verses
set "verses[1]=I know an old lady who swallowed a fly.I don't know why she swallowed the fly. Perhaps she'll die."
set "verses[2]=I know an old lady who swallowed a spider.It wriggled and jiggled and tickled inside her.She swallowed the spider to catch the fly.I don't know why she swallowed the fly. Perhaps she'll die."
set "verses[3]=I know an old lady who swallowed a bird.^nHow absurd to swallow a bird!^nShe swallowed the bird to catch the spider that wriggled and jiggled and tickled inside her.^nShe swallowed the spider to catch the fly.I don't know why she swallowed the fly. Perhaps she'll die."
set "verses[4]=I know an old lady who swallowed a cat.^nImagine that, to swallow a cat!^nShe swallowed the cat to catch the bird.^nShe swallowed the bird to catch the spider that wriggled and jiggled and tickled inside her.^nShe swallowed the spider to catch the fly.^nI don't know why she swallowed the fly. Perhaps she'll die."
set "verses[5]=I know an old lady who swallowed a dog.^nWhat a hog, to swallow a dog!^nShe swallowed the dog to catch the cat.^nShe swallowed the cat to catch the bird.^nShe swallowed the bird to catch the spider that wriggled and jiggled and tickled inside her.^nShe swallowed the spider to catch the fly.^nI don't know why she swallowed the fly. Perhaps she'll die."
set "verses[6]=I know an old lady who swallowed a goat.^nJust opened her throat and swallowed a goat!^nShe swallowed the goat to catch the dog.^nShe swallowed the dog to catch the cat.^nShe swallowed the cat to catch the bird.^nShe swallowed the bird to catch the spider that wriggled and jiggled and tickled inside her.^nShe swallowed the spider to catch the fly.^nI don't know why she swallowed the fly. Perhaps she'll die."
set "verses[7]=I know an old lady who swallowed a cow.^nI don't know how she swallowed a cow!^nShe swallowed the cow to catch the goat.^nShe swallowed the goat to catch the dog.^nShe swallowed the dog to catch the cat.^nShe swallowed the cat to catch the bird.^nShe swallowed the bird to catch the spider that wriggled and jiggled and tickled inside her.^nShe swallowed the spider to catch the fly.^nI don't know why she swallowed the fly. Perhaps she'll die."
set "verses[8]=I know an old lady who swallowed a horse.^nShe's dead, of course!"

REM Validate input parameters
if "%startVerse%"=="" (
    echo Error: Please specify the start verse.
    exit /b 1
)
if "%endVerse%"=="" (
    echo Error: Please specify the end verse.
    exit /b 1
)

if %startVerse% GEQ %endVerse% (
    echo Error: The start verse must be less than or equal to the end verse.
    exit /b 1
)

REM Generate the verses
for /l %%i in (%startVerse%,1,%endVerse%) do (
    set "result=!result!!verses[%%i]!!echo.!n"
)

REM Display the result
echo %result%
