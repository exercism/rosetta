@echo off
setlocal EnableDelayedExpansion

:: LAMF documentado en español

:: @ Operador de supresión de eco que evita que se imprima la línea actual en la consola.
:: echo off Deshabilita la impresión automática en pantalla de los comandos que se van ejecutando.

:: setlocal Inicia una sesión local para variables de entorno; impide que los cambios afecten la sesión global de cmd.
:: EnableDelayedExpansion Habilita la evaluación tardía de variables mediante la sintaxis !var!, necesaria para evaluar variables cuyo valor cambia dentro de bloques relacionales o bucles en tiempo de ejecución.

set "limit=%~1"
set "result="

:: set Comando de asignación de variables de entorno.
:: %~1 Captura el número límite entero de entrada eliminando las comillas dobles externas.
:: result Variable receptora donde se acumularán los números primos separados por espacio.

:: -----------------------------------------------------------------------------
:: SECCIÓN 1: Manejo de caso borde (Límite menor a 2)
:: -----------------------------------------------------------------------------
if "%limit%"=="" goto :output
if %limit% LEQ 2 goto :output

:: if "%limit%"=="" Evalúa si no se suministró el argumento de entrada.
:: if %limit% lss 2 Si el límite es estrictamente menor a 2 (ej. 1), salta directo a la salida vacía.

:: -----------------------------------------------------------------------------
:: SECCIÓN 2: Algoritmo de Criba de Eratóstenes (Sieve of Eratosthenes)
:: -----------------------------------------------------------------------------
for /L %%i in (2, 1, %limit%) do (
    if not defined composite_%%i (
        if defined result (
            set "result=!result! %%i"
        ) else (
            set "result=%%i"
        )

        set /a "step=%%i"
        set /a "start=%%i * 2"
        for /L %%m in (!start!, !step!, %limit%) do (
            set "composite_%%m=1"
        )
    )
)

:: for /L %%i in (2, 1, %limit%) Recorre linealmente todos los enteros desde 2 hasta el límite especificado.
:: if not defined composite_%%i Comprueba si el entero actual no ha sido marcado como compuesto.
:: set "result=!result! %%i" Concatena el número primo encontrado separándolo por un espacio en blanco.

:: -----------------------------------------------------------------------------
:: SECCIÓN 3: Salida estándar y código de retorno
:: -----------------------------------------------------------------------------
:output
<nul set /p "=!result!"
echo.
exit /b 0

:: <nul set /p "=!result!" Imprime exactamente el contenido de result a STDOUT sin agregar sufijos ni errores de "ECHO está desactivado" cuando la cadena es vacía.
:: echo. Imprime el salto de línea final esperado por la captura de stdout.bin del runner.
:: exit /b 0 Termina la ejecución con código de salida exitoso.
