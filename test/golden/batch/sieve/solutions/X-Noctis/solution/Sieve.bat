@echo off 
setlocal enabledelayedexpansion

set "limit=%~1"
set "result="

REM Your code goes here
for /l %%i in (2,1,%limit%) do (
set prime[%%i]=1
)
for /l %%i in (2,1,%limit%) do (
if !prime[%%i]! EQU 1 (

set /a start=%%i*2

for /l %%j in  (!start!,%%i,%limit%) do (
set prime[%%j]=0
)
)
)
for /l %%i in (2,1,%limit%) do (
if !prime[%%i]! EQU 1 (
set "result=!result! %%i"
echo !result!
)
)
