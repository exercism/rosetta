@echo off
SETLOCAL EnableDelayedExpansion

set "input=%~1"
set "result="

REM Your code goes here
set /a quo3=input%%3
set /a quo5=input%%5
set /a quo7=input%%7

if !quo3! NEQ 0 set "result=!result!Pling"
if !quo5! equ 0 set "result=!result!Plang"
if !quo7! equ 0 set "result=!result!Plong"

if "!result!"=="" set "result=!input!"

echo !result!
