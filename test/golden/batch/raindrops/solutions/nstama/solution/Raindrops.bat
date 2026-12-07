@echo off
SETLOCAL EnableDelayedExpansion

set "input=%~1"
set "plng=3"

for %%p in (Pling Plang Plong) do (
  set /a mod="!input! %% !plng!"
  if !mod! == 0 set "result=!result!%%p"
  set /a plng+=2
)

if not defined result set "result=%input%"

echo !result!
