@echo off
setlocal enabledelayedexpansion

::LAMF documentado en español

:: @ Operador de supresión de comando. 
:: echo off Oculta la línea actual para que no se imprima en pantalla antes de ejecutarse.
:: echo Comando de visualización de texto en la consola.

:: setlocal Limita el alcance de las variables que se creen o modifiquen dentro de este script, evitando que contaminen el entorno global del sistema tras finalizar la ejecucion.
:: enabledelayedexpansion las variables encerradas entre exclamaciones (!var!) se evaluan dinamicamente en el momento que la linea se ejecuta, necesario para modificar y leer variables en bucles.

set "year=%~1"
set "result=0"

:: Asumimos que result es 0 ie no es bisiesto
:: set asigna de variables de entorno.
:: "" Buenas practicas para evitar que espacios al final de la linea o caracteres especiales alteren la variable.
:: = Asigna el valor del lado derecho al nombre del lado izquierdo
:: %1 Variable de argumento de posicion, captura el primer parametro enviado al script al ejecutarlo.
:: ~ Operador de eliminacion de comillas %1 (%~1) remueve comillas dobles externas que rodean al texto recibido, si las tuviera.

:: Caso cuando es nulo
if not defined year (
    goto :output
)

:: Determinamos los valores de las divisiones que estableceran las condiciones
set /a "mod4=year %% 4"
set /a "mod100=year %% 100"
set /a "mod400=year %% 400"

:: /a indica a Batch que trate el lado derecho como una expresion aritmetica y no como texto
:: Operador modulo %% Devuelve el residuo de la division
:: = Asigna el residuo a la variable
:: ie Si year %% 4 da 0,  el año es divisible de forma exacta entre 4

:: Bloque if Evaluamos las condiciones de los bisiestos 
if !mod4! equ 0 (
    if !mod100! neq 0 (
        set "result=1"
    ) else if !mod400! equ 0 (
        set "result=1"
    )
)
:: Batch utiliza palabras clave de 3 letras para comparar numeros dentro de evaluaciones
:: equ igual a 
:: neq deferente de 
:: Si no es divisible entre 4, se salta el bloque completo y permanece en 0.
:: Si es divisible por 4 y NO es un año centenario, entra al bloque if y asigna result=1.
:: Si es divisible por 100, evalua si es divisible por 400 Si es entra al else if y asigna 1. Si no queda en 0.

:output
echo !result!

:: output etiqueta de destino de salto dentro del script nombrado.
:: Imprime el valor final almacenado en la variable result (1 o 0).

:: Comando para finalizar el proceso.
:: /b Modificador de proceso local Termina solo el script actual sin cerrar la ventana principal del proceso cmd.exe

exit /b