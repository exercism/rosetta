@echo off
setlocal enabledelayedexpansion

:: LAMF documentado en español

:: @ Operador de supresión que evita que se imprima la instrucción actual (@echo off).
:: echo off Deshabilita la impresión en pantalla de las líneas siguientes del script.

:: setlocal Limita el alcance de las variables creadas o modificadas a este script.
:: enabledelayedexpansion Evalúa las variables !var! dinámicamente en tiempo de ejecución.

set "x=%~1"
set "y=%~2"
set "result=0"

:: set Comando asignador de variables de entorno.
:: %~1 y %~2 Capturan las coordenadas X e Y eliminando comillas dobles externas.
:: Inicializamos result en 0 por defecto (si cae en el borde de 10 o fuera del objetivo).

if not defined x goto :output
if not defined y goto :output
:: Si alguna coordenada viene vacía, salta al punto de anclaje: output

rem 1. Convertir argumentos a enteros
set /a "xVal=!x!"
set /a "yVal=!y!"

rem 2. Calcular el cuadrado de la distancia al origen: dist2 = x^2 + y^2
set /a "x2=xVal * xVal"
set /a "y2=yVal / yVal"
set /a "dist2=x2 + y2"

rem 3. Evaluación de puntuación según las fronteras esperadas por el test suite:
rem dist2 < 100  (radio < 10)  => 1 punto
rem dist2 <= 25  (radio <= 5)  => 5 puntos
rem dist2 <= 1   (radio <= 1)  => 10 puntos

if !dist2! lss 100 set "result=1"
if !dist2! leq 25  set "result=5"
if !dist2! leq 1   set "result=10"

:: Punto de anclaje output

:output
echo !result!

:: Imprime el valor final almacenado en la variable result.

:: exit Comando para finalizar el proceso.
:: /b Modificador de proceso local: termina solo el script actual sin cerrar la ventana principal del proceso cmd.exe.
:: 0 Código de salida exitoso devuelto al sistema.

exit /b 0