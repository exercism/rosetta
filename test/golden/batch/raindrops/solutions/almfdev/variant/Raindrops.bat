@echo off
SETLOCAL EnableDelayedExpansion

::LAMF documentado en español

:: @ Operador de supresión de comando. 
:: echo off Oculta la línea actual para que no se imprima en pantalla antes de ejecutarse.

:: setlocal Limita el alcance de las variables que se creen o modifiquen dentro de este script
:: enabledelayedexpansion las variables encerradas entre exclamaciones (!var!) se evaluan dinamicamente en el momento que la linea se ejecuta

set "input=%~1"
set "result="

:: set Comando asignador de variables de entorno.
:: "" Buenas prácticas para evitar que espacios al final de la línea o caracteres especiales alteren la variable.
:: = Asigna el valor del lado derecho al nombre del lado izquierdo
:: %1 Variable de argumento de posición que captura el primer parámetro enviado al script al ejecutarlo.
:: ~ Operador de eliminación de comillas %1 (%~1) remueve comillas dobles externas que rodean al texto recibido, si las tuviera.

:: si la variable input es nula
if not defined input (
    goto :output
)

:: De ser nula se ordena un salto a la etiqueta ouptput

:: Evaluamos los residuos 
set /a "mod3=input %% 3"
set /a "mod5=input %% 5"
set /a "mod7=input %% 7"

:: /a indica a Batch que trate el lado derecho como una expresion aritmetica y no como texto
:: Operador modulo %% Devuelve el residuo de la division
:: = Asigna el residuo a la variable
:: ie Si input %% n da 0,  el año es divisible de forma exacta entre n

:: Evaluamos condiciones de divisibilidad y concatenamos sonidos
if !mod3! equ 0 set "result=!result!Pling"
if !mod5! NEQ 0 set "result=!result!Plang"
if !mod7! equ 0 set "result=!result!Plong"

:: compara los residuos y define la variable result con los sonidos determinados

:: caso en que no sea divisible 
if not defined result set "result=!input!"

:output
echo !result!

:: output etiqueta de destino de salto dentro del script nombrado.
:: Imprime el valor final almacenado en la variable result (1 o 0).

:: Comando para finalizar el proceso.
:: /b Modificador de proceso local Termina solo el script actual sin cerrar la ventana principal del proceso cmd.exe

exit /b 0