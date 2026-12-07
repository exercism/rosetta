@echo off
setlocal EnableDelayedExpansion

:: LAMF documentado en español

:: @ Operador de supresión de eco que evita que se imprima la línea actual en la consola.
:: echo off Deshabilita la impresión automática en pantalla de los comandos que se van ejecutando.

:: setlocal Inicia una sesión local para variables de entorno; impide que los cambios afecten la sesión global de cmd.
:: EnableDelayedExpansion Habilita la evaluación tardía de variables mediante la sintaxis !var!, necesaria para evaluar variables cuyo valor cambia dentro de bloques relacionales o bucles en tiempo de ejecución.

set "square=%~1"
set "result=0"

:: set Comando de asignación de variables de entorno.
:: %~1 Captura el número de casilla de entrada eliminando las comillas dobles externas.
:: result Variable receptora donde se acumulará o asignará el valor final de granos.

:: -----------------------------------------------------------------------------
:: SECCIÓN 1: Validación y sanitización del rango permitido (1 a 31)
:: -----------------------------------------------------------------------------
if %square% lss 1 goto :invalid_square
if %square% gtr 31 goto :invalid_square

goto :calculate

:invalid_square
echo square must be between 1 and 31
exit /b 0

:: %square% lss 1 Evalúa si el número de casilla es menor a 1 (incluye números negativos y cero).
:: %square% gtr 31 Evalúa si la casilla supera el límite de 31 bits soportado por cmd.exe.
:: echo square must be between 1 and 31 Imprime el mensaje de error requerido por la suite de pruebas.
:: exit /b 0 Termina el flujo con código de salida exitoso (Zero Exit Code).

:: -----------------------------------------------------------------------------
:: SECCIÓN 2: Cálculo matemático mediante desplazamiento bit a bit (Bitwise Shift)
:: -----------------------------------------------------------------------------
:calculate
set /a "shift=square - 1"
set /a "result=1 << shift"

:: set /a "shift=square - 1" Calcula el exponente desplazado (casilla N equivale a 2^(N-1)).
:: set /a "result=1 << shift" Ejecuta la operación a nivel de bits (left shift) equivalente a elevar 2 a la potencia 'shift'.

:: -----------------------------------------------------------------------------
:: SECCIÓN 3: Salida estándar y código de retorno
:: -----------------------------------------------------------------------------
echo !result!
exit /b 0

:: echo !result! Envía la cantidad total de granos para la casilla evaluada a stdout.
:: exit /b 0 Termina la ejecución con código de salida exitoso.
