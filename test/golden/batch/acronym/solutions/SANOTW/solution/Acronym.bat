@echo off
setlocal enabledelayedexpansion

set "phrase=%~1 %~2 %~3 %~4 %~5 %~6 %~7 %~8 %~9"
set "acronym="

REM Your code goes here
:: Things to note
:: hyphens and white spaces are to be taken as the same as in seperators,
:: Rest of the punctuation to be ignored,

:: Example
:: Portable Network Graphics to be turned into | PNG
:: Liquid-crystal display to be turned into | LCD

:: so i have to match if the cursor is at hypeh or blank space the next char to be selected for acronym or appended.

:: Replacing _ and - with empty space due to creating errors
set "phrase=%phrase:-= %"
set "phrase=%phrase:_= %"

:: looping through phrase
for %%a in (%phrase%) do (
   :: getting the word
   set "word=%%a"
   :: storing the first character within the acronym it is small letters
   set "acronym=!acronym!!word:~0,1!"
)

:: Changing letters from lower to upper case
for %%A in (A B C D E F G H I J K L M N O P Q R S T U V W X Y Z) do set "acronym=!acronym:%%A=%%A!"

:display
echo !acronym!
