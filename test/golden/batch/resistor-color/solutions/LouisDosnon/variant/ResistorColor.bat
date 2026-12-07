@echo off
setlocal enabledelayedexpansion

set colorCode=%~2
set "result="

REM Your code goes here

set "colors[black]=0"
set "colors[brown]=1"
set "colors[red]=2"
set "colors[orange]=3"
set "colors[yellow]=4"
set "colors[green]=5"
set "colors[blue]=6"
set "colors[violet]=7"
set "colors[grey]=8"
set "colors[white]=9"

if not defined colorCode (
    echo black\nbrown\nred\norange\nyellow\ngreen\nblue\nviolet\ngray\nwhite
    exit /b 1
)

if not defined colors[%colorCode%] (
    echo invalid color
    exit /b 1
)

set "result=!colors[%colorCode%]!"

echo %result%
