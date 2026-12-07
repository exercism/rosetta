@echo off
setlocal EnableDelayedExpansion

:: LAMF documentado en español

:: @ Operador de supresión de eco que evita que se imprima la línea actual en la consola.
:: echo off Deshabilita la impresión automática en pantalla de los comandos que se van ejecutando.

:: setlocal Inicia una sesión local para variables de entorno; impide que los cambios afecten la sesión global de cmd.
:: EnableDelayedExpansion Habilita la evaluación tardía de variables mediante la sintaxis !var!, necesaria para evaluar variables cuyo valor cambia dentro de bloques relacionales o bucles en tiempo de ejecución.

set "color=%~1"

:: set Comando de asignación de variables de entorno.
:: %~1 Captura el nombre del color enviado en el primer parámetro posicional eliminando comillas externas.

:: -----------------------------------------------------------------------------
:: SECCIÓN 1: Definición de la tabla hash de colores y sus valores
:: -----------------------------------------------------------------------------
set "color_black=0"
set "color_brown=1"
set "color_red=2"
set "color_orange=3"
set "color_yellow=4"
set "color_green=5"
set "color_blue=6"
set "color_violet=7"
set "color_gray=8"
set "color_white=9"

:: set "color_..." Registra la correspondencia numérica de cada color dentro de la banda de resistencias.

:: -----------------------------------------------------------------------------
:: SECCIÓN 2: Discriminación de caso de uso (Búsqueda por color vs. Lista completa).
:: -----------------------------------------------------------------------------
if "%color%"=="" goto :list_colors

echo !color_%color%!
exit /b 0

:: if "%color%"=="" Salta a la sección de impresión masiva si no se proporcionó ningún parámetro de color.
:: echo !color_%color%! Realiza una indirección en O(1) para imprimir el valor numérico correspondiente al color ingresado.
:: exit /b 0 Termina la ejecución con código de salida exitoso.

:: -----------------------------------------------------------------------------
:: SECCIÓN 3: Generación del listado completo de colores
:: -----------------------------------------------------------------------------
:list_colors
set "colors=black brown red orange yellow green blue violet gray white"
for %%C in (%colors%) do (
    echo %%C
)
exit /b 0

:: set "colors=..." Define la secuencia ordenada canonical de los 10 colores.
:: for %%C in (%colors%) do ( echo %%C ) Iteración secuencial para emitir cada color en una nueva línea hacia stdout.
:: exit /b 0 Termina el flujo de control de forma exitosa.
