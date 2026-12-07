@echo off
setlocal enabledelayedexpansion

set "sentence=%~2"
set "result="

for %%a in (a b c d e f g h i j k l m n o p q r s t u v w x y z) do (
    echo !sentence! | find /i "%%a" >nul
    if errorlevel 1 (
        set "result=0"
    )
)

echo %result%
pasue