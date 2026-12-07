@echo off
setlocal enabledelayedexpansion

set "str=%~1"

if defined str (
  for /L %%i in (0,1,50) do set "rev=!str:~%%i,1!!rev!"
)

echo(%rev%
