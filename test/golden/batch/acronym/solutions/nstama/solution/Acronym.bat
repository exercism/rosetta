@echo off
setlocal enabledelayedexpansion

set "phrase=%~1 %~2 %~3 %~4 %~5 %~6 %~7 %~8 %~9"
set "acronym="

for /L %%i in (1,1,9) do (
  call set "full=%%~%%i"
  if defined full set "acronym=!acronym!!full:~0,1!"
)

for %%a in (A B C D E F G H I J K L M N O P Q R S T U V W X Y Z) do (
  set "acronym=!acronym:%%a=%%a!"
)

echo(!acronym!
