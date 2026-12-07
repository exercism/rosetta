@echo off
setlocal enabledelayedexpansion

set "numbers=%1"
set "result="

REM Your code goes here

set "index=0"
:count
if "!numbers:~%index%,1!" == "" (
    goto endCount
)
set /a "index+=1"
goto count

:endCount

if %index% equ 1 ( 
    set result=true
    goto :done
)
if %index% equ 2 (
    set result=false
    goto :done
)

set "armstrong=0"

set "i=0"
:loop
set "chiffre=!numbers:~%i%,1!"
if "%chiffre%" == "" goto endLoop
set resultat=%chiffre%
for /l %%i in (2,1,%index%) do (
    set /a "resultat*=%chiffre%"
)
set /a "armstrong+=%resultat%"
set /a i+=1
goto loop

:endLoop

if %armstrong% == %numbers% (
    set result=true
) else (
    set result=false
)

:done
echo %result%
