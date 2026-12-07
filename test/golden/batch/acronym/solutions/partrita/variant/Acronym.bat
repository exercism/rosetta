@echo off
setlocal enabledelayedexpansion

set "phrase=%~1 %~2 %~3 %~5 %~5 %~6 %~7 %~8 %~9"
set "acronym="

REM Remove all punctuation except hyphens and replace hyphens with spaces
set "cleaned_phrase=!phrase!"
for %%c in (^" " ^# ^$ ^& ^( ^) ^* ^+ ^, ^. ^/ ^: ^; ^< ^= ^> ^? ^@ ^[ ^\ ^] ^_ ^{ ^| ^} ^~) do (
    set "cleaned_phrase=!cleaned_phrase:%%c= !"
)
set "cleaned_phrase=!cleaned_phrase:-= !"

REM Convert the phrase to uppercase
for %%u in (A B C D E F G H I J K L M N O P Q R S T U V W X Y Z) do (
    for %%l in (a b c d e f g h i j k l m n o p q r s t u v w x y z) do (
        set "cleaned_phrase=!cleaned_phrase:%%l=%%u!"
    )
)

REM Extract the first letter of each word
for %%w in (!cleaned_phrase!) do (
    call set "first_char=%%w:~0,1%%"
    set "acronym=!acronym!!first_char!"
)

echo !acronym!
