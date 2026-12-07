@echo off
setlocal enabledelayedexpansion

set "numbers=%1"

for /L %%i in (0,1,255) do (
  set "n=!numbers:~%%i,1!"
  if not "!n!"=="" (
    set "num=!num! !n!"
    set /a "exp+=1"
  )
)

for %%d in (%num%) do (
  set /a "dgt=%%d"
  for /L %%e in (2,1,%exp%) do set /a "dgt*=%%d"
  set "series=!series! !dgt!"
)

for %%s in (%series%) do set /a "sum+=%%s"

if "%numbers%"=="%sum%" ( set "result=true" ) ^
else ( set "result=false")

echo %result%
