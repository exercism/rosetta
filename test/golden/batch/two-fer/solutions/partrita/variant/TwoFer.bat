@echo off

set "name=%~2"

REM Your code goes here
if defined name (
    echo One for %name%, one for me.
) else (
    echo One for you, one for me.
)
