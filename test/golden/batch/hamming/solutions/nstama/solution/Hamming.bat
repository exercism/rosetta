@echo off
setlocal enabledelayedexpansion

set "row1=%~1"
set "row2=%~2"
set "result=0"

for /L %%i in (0,1,255) do (
  set "a=!row1:~%%i,1!"
  set "b=!row2:~%%i,1!"
  if not "!a!" == "!b!" ( 
    set /a result+=1
    if "!a!" == "" goto :error
    if "!b!" == "" goto :error
  )
) 
goto :end

:error
echo left and right strands must be of equal length
exit /b 1

:end
echo %result%
