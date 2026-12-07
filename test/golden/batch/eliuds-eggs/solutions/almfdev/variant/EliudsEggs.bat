@echo off
setlocal enabledelayedexpansion

:: LAMF documentado en español

:: @ Operador de supresión que evita que se imprima la instrucción actual (@echo off).
:: echo off Deshabilita la impresión en pantalla de las líneas siguientes del script.

:: setlocal Limita el alcance de las variables creadas o modificadas a este script.
:: enabledelayedexpansion Evalúa las variables !var! dinámicamente en tiempo de ejecución.

set /a "n=%~1"
set /a "count=0"

:: set /a Asigna y fuerza la evaluación matemática de los argumentos.
:: %~1 Captura el primer argumento numérico ingresado al script.
:: Inicializamos count en 0 (contador de bits en 1).

if !n! LSS 0 goto :output
:: Guarda: Si el número es 0 o negativo, salta directamente al punto de salida.

rem 1. Algoritmo de Brian Kernighan para conteo de bits (n = n & (n - 1))
:count_loop
REM Operadores bit a bit: (n - 1) y el operador AND numérico (&)
set /a "n&=n-1"

REM Incrementar el contador por cada bit '1' eliminado
set /a "count+=1"

REM Continuar el bucle mientras n sea mayor que 0
if !n! gtr 0 goto :count_loop

:output
set "result=!count!"
echo !result!

:: Imprime el valor final almacenado en la variable result.

:: exit Comando para finalizar el proceso.
:: /b Modificador de proceso local: termina solo el script actual sin cerrar la ventana principal del proceso cmd.exe.
:: 0 Código de salida exitoso devuelto al sistema.

exit /b 0