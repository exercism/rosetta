@echo off
setlocal EnableDelayedExpansion

:: LAMF documentado en español

:: @ Operador de supresión de eco que evita que se imprima la línea actual en la consola.
:: echo off Deshabilita la impresión automática en pantalla de los comandos que se van ejecutando.

:: setlocal Inicia una sesión local para variables de entorno; impide que los cambios afecten la sesión global de cmd.
:: EnableDelayedExpansion Habilita la evaluación tardía de variables mediante la sintaxis !var!, necesaria para evaluar variables cuyo valor cambia dentro de bloques relacionales o bucles en tiempo de ejecución.

set "number=%~1"
set "root=0"

:: set Comando de asignación de variables de entorno.
:: %~1 Captura el número entero de entrada (radicando) eliminando comillas dobles externas.
:: root Variable receptora para la raíz cuadrada calculada.

:: -----------------------------------------------------------------------------
:: SECCIÓN 1: Manejo de entrada vacía o caso cero
:: -----------------------------------------------------------------------------
if "%number%"=="" goto :output
if %number% equ 0 goto :output

:: if "%number%"=="" Evalúa si no se proporcionó ningún parámetro.
:: if %number% equ 0 Retorna 0 inmediatamente si el radicando es cero.

:: -----------------------------------------------------------------------------
:: SECCIÓN 2: Algoritmo Numérico de Newton-Raphson para Raíz Cuadrada
:: -----------------------------------------------------------------------------
:: Inicialización de la estimación inicial (x_0 = number)
set "x=%number%"

:sqrt_loop
set /a "next_x=(x + number / x) / 2"

:: Comparar la nueva aproximación con la anterior para determinar convergencia
if %next_x% lss %x% (
    set "x=%next_x%"
    goto :sqrt_loop
)

set "root=%x%"

:: set "x=%number%" Asigna el radicando como valor inicial de aproximación.
:: :sqrt_loop Etiqueta de iteración de la secuencia de convergencia.
:: set /a "next_x=(x + number / x) / 2" Aplica la fórmula iterativa de Newton-Raphson dividida en enteros.
:: if %next_x% lss %x% Continúa la iteración mientras la aproximación siga decreciendo de manera monótona.
:: set "root=%x%" Asigna el punto de convergencia final a la variable de salida root.

:: -----------------------------------------------------------------------------
:: SECCIÓN 3: Salida estándar y código de retorno
:: -----------------------------------------------------------------------------
:output
echo !root!
exit /b 0

:: echo !root! Envía el valor calculado de la raíz cuadrada a stdout.
:: exit /b 0 Termina la ejecución con código de salida exitoso.
