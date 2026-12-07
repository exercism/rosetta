@echo off

call :Hello__World! echo
exit /b

:Hello__World!
set "label=%0"
set "label=%label:~2%"
set "label=%label:__=, %"
%1 %label%
