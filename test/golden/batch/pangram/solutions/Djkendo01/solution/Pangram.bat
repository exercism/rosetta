@echo off
setlocal enabledelayedexpansion

set "sentence=%~1"
set "letter="
set "result="
set "comparacion="

IF "!sentence!"=="" (
    goto Negativo
)

FOR %%A IN ( a b c d e f g h i j k l m n o p q r s t u v w x y z ) DO (
    
    IF /I NOT "!sentence:%%A=!" NEQ "!sentence!" (
        set "comparacion=!comparacion!%%A"
    )
    
)

if "!comparacion!"=="" (
    goto Positivo
) else (
    goto Negativo
)

:Positivo
set result=true
goto Finalizar

:Negativo
set result=false
goto Finalizar


:Finalizar
echo !result!



