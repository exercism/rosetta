@echo off
setlocal EnableDelayedExpansion

:: LAMF documentado en español

:: @ Operador de supresión de eco que evita que se imprima la línea actual en la consola.
:: echo off Deshabilita la impresión automática en pantalla de los comandos que se van ejecutando.

:: setlocal Inicia una sesión local para variables de entorno; impide que los cambios afecten la sesión global de cmd.
:: EnableDelayedExpansion Habilita la evaluación tardía de variables mediante la sintaxis !var!, necesaria para evaluar variables cuyo valor cambia dentro de bloques relacionales o bucles en tiempo de ejecución.

set "N=%~1"
set "diff=0"

:: set Comando de asignación de variables de entorno.
:: %~1 Captura el número límite N de entrada eliminando las comillas dobles externas.
:: diff Variable receptora para la diferencia de cuadrados calculada.

:: -----------------------------------------------------------------------------
:: SECCIÓN 1: Manejo y sanitización de entrada vacía u omitida
:: -----------------------------------------------------------------------------
if "%N%"=="" goto :output
if %N% equ 0 goto :output

:: if "%N%"=="" Evalúa si no se suministró el argumento de entrada.
:: if %N% equ 0 Retorna 0 inmediatamente si el argumento suministrado es 0.

:: -----------------------------------------------------------------------------
:: SECCIÓN 2: Cálculo directo mediante fórmulas algebraicas cerradas
:: -----------------------------------------------------------------------------
:: 1. Cuadrado de la suma: [N * (N + 1) / 2]^2
set /a "sum=N * (N + 1) / 2"
set /a "squareOfSum=sum * sum"

:: 2. Suma de los cuadrados: N * (N + 1) * (2N + 1) / 6
set /a "sumOfSquares=N * (N + 1) * (2 * N + 1) / 6"

:: 3. Cálculo de la diferencia
set /a "diff=squareOfSum - sumOfSquares"

:: set /a "sum=N * (N + 1) / 2" Calcula la suma de los primeros N números usando la fórmula de Gauss.
:: set /a "squareOfSum=sum * sum" Eleva al cuadrado el resultado acumulado de la suma.
:: set /a "sumOfSquares=N * (N + 1) * (2 * N + 1) / 6" Aplica la fórmula cerrada para la suma de cuadrados consecutivos.
:: set /a "diff=squareOfSum - sumOfSquares" Realiza la resta aritmética de ambas componentes.

:: -----------------------------------------------------------------------------
:: SECCIÓN 3: Salida estándar y código de retorno
:: -----------------------------------------------------------------------------
:output
echo !diff!
exit /b 0

:: echo !diff! Envía la diferencia de cuadrados final a stdout.
:: exit /b 0 Termina la ejecución con código de salida exitoso (Zero Exit Code).
