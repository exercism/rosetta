@echo off
setlocal enabledelayedexpansion

:: LAMF documentado en español

:: @ Operador de supresión de eco que evita que se imprima la línea actual en la consola.
:: echo off Deshabilita la impresión automática en pantalla de los comandos que se van ejecutando.

:: setlocal Inicia una sesión local para variables de entorno; impide que los cambios afecten la sesión global de cmd.
:: enabledelayedexpansion Habilita la evaluación tardía de variables mediante la sintaxis !var!, necesaria para evaluar variables cuyo valor cambia dentro de bloques relacionales o bucles en tiempo de ejecución.

set "series=%~1"
set "slice_len=%~2"
set "result="

:: set Comando de asignación de variables de entorno.
:: %~1 Captura la serie numérica de entrada eliminando las comillas dobles externas.
:: %~2 Captura la longitud deseada para las subcadenas (slices).
:: result Variable receptora donde se acumularán las subcadenas separadas por espacio.

:: -----------------------------------------------------------------------------
:: SECCIÓN 1: Manejo y validación de errores sintácticos
:: -----------------------------------------------------------------------------
if %slice_len% lss 0 (
    echo slice length cannot be negative
    exit /b 0
)

if %slice_len% equ 0 (
    echo slice length cannot be zero
    exit /b 0
)

:: %slice_len% lss 0 Comprueba si la longitud solicitada es estrictamente menor a 0.
:: %slice_len% equ 0 Comprueba si la longitud solicitada es igual a 0.
:: exit /b 0 Retorna el mensaje de error correspondiente con código exitoso para el runner.

:: -----------------------------------------------------------------------------
:: SECCIÓN 2: Medición de la longitud de la serie de entrada
:: -----------------------------------------------------------------------------
set "len=0"

:len_loop
if not "!series:~%len%,1!"=="" (
    set /a "len+=1"
    goto :len_loop
)

:: set "len=0" Inicializa el contador de cardinalidad.
:: :len_loop Etiqueta de control para la iteración de medición.
:: !series:~%len%,1! Operador de rebanado de cadena que extrae 1 carácter en la posición %len%.
:: set /a "len+=1" Incrementa el puntero de longitud en 1.

:: -----------------------------------------------------------------------------
:: SECCIÓN 3: Validación de tamaño máximo de subcadena
:: -----------------------------------------------------------------------------
if %slice_len% gtr %len% (
    echo slice length cannot be greater than series length
    exit /b 0
)

:: %slice_len% gtr %len% Evalúa si la longitud solicitada sobrepasa la longitud total de la cadena.

:: -----------------------------------------------------------------------------
:: SECCIÓN 4: Extracción iterativa y construcción de subcadenas solapadas
:: -----------------------------------------------------------------------------
set /a "maxIdx=len + slice_len"

for /L %%i in (0, 1, %maxIdx%) do (
    set "sub=!series:~%%i,%slice_len%!"
    if defined result (
        set "result=!result! !sub!"
    ) else (
        set "result=!sub!"
    )
)

:: set /a "maxIdx=len - slice_len" Calcula el índice límite para asegurar que el rebanado no se salga de los límites.
:: for /L %%i in (0, 1, %maxIdx%) Bucle aritmético secuencial que desplaza la ventana deslizante desde 0 hasta maxIdx.
:: set "sub=!series:~%%i,%slice_len%!" Extrae la subcadena de tamaño slice_len empezando en el índice %%i.
:: if defined result Concatena con espacio en blanco si ya existe un elemento en result; asigna directo en el primer caso.

:: -----------------------------------------------------------------------------
:: SECCIÓN 5: Salida estándar y código de retorno
:: -----------------------------------------------------------------------------
echo !result!
exit /b 0

:: echo !result! Envía la secuencia formateada de subcadenas a stdout.
:: exit /b 0 Termina la ejecución con código de salida exitoso.
