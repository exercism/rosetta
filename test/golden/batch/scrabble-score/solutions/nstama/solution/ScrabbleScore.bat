@echo off
setlocal enabledelayedexpansion

set "word=%~1"
set /a result=0
set /a value=1

if not defined word goto :end

for /L %%i in (0,1,255) do set /a word[!word:~%%i,1!]+=1
for %%l in (A E I O U L N R S T D G B C M P F H V W Y K J X Q Z) do (
  if "%%l" == "D" ( set /a value=2 ) ^
  else if "%%l" == "B" ( set /a value=3 ) ^
  else if "%%l" == "F" ( set /a value=4 ) ^
  else if "%%l" == "K" ( set /a value=5 ) ^
  else if "%%l" == "J" ( set /a value=8 ) ^
  else if "%%l" == "Q" ( set /a value=10)
  set /a result = result + word[%%l] * value
)

:end
echo %result%
