@echo off
setlocal enabledelayedexpansion

:: LAMF documentado en español

:: @ Operador de supresión que evita que se imprima la instrucción actual (@echo off).
:: echo off Deshabilita la impresión en pantalla de las líneas siguientes del script.

:: setlocal Limita el alcance de las variables creadas o modificadas a este script.
:: enabledelayedexpansion Evalúa las variables !var! dinámicamente en tiempo de ejecución.

set "strand1=%~1"
set "strand2=%~2"
set "result=0"

:: set Comando asignador de variables de entorno.
:: %~1 y %~2 Capturan los dos primeros argumentos eliminando comillas dobles externas.
:: Inicializamos result en 0 por defecto.

rem 1. Medir la longitud de strand1
set "len1=0"
if not defined strand1 goto :check_len2

:len1_loop
set "char="
set "char=!strand1:~%len1%,1!"
if defined char (
    set /a "len1+=1"
    goto :len1_loop
)

:check_len2
rem 2. Medir la longitud de strand2
set "len2=0"
if not defined strand2 goto :validate_lengths

:len2_loop
set "char="
set "char=!strand2:~%len2%,1!"
if defined char (
    set /a "len2+=1"
    goto :len2_loop
)

rem punto de anclaje validate_lengths
:validate_lengths
rem 3. Validar la regla: ambas cadenas deben tener exactamente la misma longitud
if not !len1! equ !len2! (
    echo left and right strands must be of equal length
    exit /b 1
)

rem 4. Si ambas están vacías (len1 == 0), la distancia es 0
if !len1! equ 0 goto :output

rem 5. Recorrer posición por posición e incrementar result si los caracteres difieren
set /a "maxIdx=len1 - 1"

for /L %%i in (0, 1, %maxIdx%) do (
    REM Extraer el carácter en la posición %%i de cada cadena (índice %%i, longitud 1)
    set "c1=!strand1:~%%i,1!"
    set "c2=!strand2:~%%i,1!"
    
    REM Comparar caracteres posición por posición
    if not "!c1!"=="!c2!" (
        REM Operador de asignación aditiva: incrementa el contador de diferencias
        set /a "result+=1"
    )
)

:: Punto de anclaje output

:output
echo !result!

:: Imprime el valor final almacenado en la variable result.
:: exit /b 0 Código de salida exitoso.

exit /b 0