@echo off
setlocal enabledelayedexpansion

:: LAMF documentado en español

:: @ Operador de supresión que evita que se imprima la instrucción actual (@echo off).
:: echo off Deshabilita la impresión en pantalla de las líneas siguientes del script.

:: setlocal Limita el alcance de las variables creadas o modificadas a este script.
:: enabledelayedexpansion Evalúa las variables !var! dinámicamente en tiempo de ejecución.

set "name=%~2"
set "result="

:: set Comando asignador de variables de entorno.
:: %~1 Captura el primer argumento eliminando comillas dobles externas.

rem 1. Determinar el valor del nombre por defecto si no fue proporcionado o viene vacío
if not defined name set "name=you"
if "!name!"=="" set "name=you"

rem 2. Construir la cadena de respuesta formateada exactamente según la especificación
set "result=One for !name!, one for me."

:: Punto de anclaje output

:output
echo !result!

:: Imprime el valor final almacenado en la variable result.

:: exit Comando para finalizar el proceso.
:: /b Modificador de proceso local: termina solo el script actual sin cerrar la ventana principal del proceso cmd.exe.
:: 0 Código de salida exitoso devuelto al sistema.

exit /b 0