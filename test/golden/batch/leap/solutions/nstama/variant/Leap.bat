@echo off
setlocal enabledelayedexpansion

set "year=%~2"
set "result=0"
set "r=1"

for %%l in (4 100 400) do (
  set /a mod="!year! %% %%l"
  if !mod! == 0 set "result=!r!"
  set /a "r^=1"
)

echo %result%
