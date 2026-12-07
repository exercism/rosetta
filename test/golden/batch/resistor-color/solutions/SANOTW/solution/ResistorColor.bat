@echo off
setlocal enabledelayedexpansion

set colorCode=%~1
set "result="

REM Your code goes here
:: So this exercise doesn't really have anything in particular which tells on how the values are to be used or what would the input values...
:: Essentially at beginning i thought the values would be like either binary of the digits or digits...
:: but upon checking the tester it actually gives word coolors...
:: And when nothing is given then i have to print all in order.... but in words

:: So imma use semi-array with loop... it feels awfully similar to previous question solution but imma see if it ends up looking like that or different

:: Storage
set black=0
set brown=1
set red=2
set orange=3
set yellow=4
set green=5
set blue=6
set violet=7
set grey=8
set white=9

if "%*"=="" (
   echo black
   echo brown
   echo red
   echo orange
   echo yellow
   echo green
   echo blue
   echo violet
   :: OK SO THIS IS ANNOYING.... The README Stats 'GREY' while TESTER IS CHECKING FOR "GRAY"....
   echo gray
   echo white
) else (
   for %%i in (%*) do (
      echo !%%i!
   )
)

:: echo %result%
