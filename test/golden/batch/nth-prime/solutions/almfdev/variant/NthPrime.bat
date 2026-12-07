@echo off
setlocal EnableDelayedExpansion

:: LAMF documentado en español

:: @ Operador de supresión de eco que evita que se imprima la línea actual en la consola.
:: echo off Deshabilita la impresión automática en pantalla de los comandos que se van ejecutando.

:: setlocal Inicia una sesión local para variables de entorno; impide que los cambios afecten la sesión global de cmd.
:: EnableDelayedExpansion Habilita la evaluación tardía de variables mediante la sintaxis !var!, necesaria para evaluar variables cuyo valor cambia dentro de bloques relacionales o bucles en tiempo de ejecución.

set "target=%~1"
set "prime=0"

:: set Comando de asignación de variables de entorno.
:: %~1 Captura la posición N del número primo deseado eliminando comillas dobles externas.
:: prime es la Variable receptora que almacenará el valor del n-ésimo primo encontrado.

:: -----------------------------------------------------------------------------
:: SECCIÓN 1: Manejo y validación de errores sintácticos (Caso N <= 0)
:: -----------------------------------------------------------------------------
if "%target%"=="" goto :invalid_n
if %target% LEQ 1 goto :invalid_n

goto :search_prime

:invalid_n
echo there is no zeroth prime
exit /b 0

:: if "%target%"=="" Evalúa si el parámetro de entrada está vacío o fue omitido.
:: if %target% lss 1 Evalúa si el índice N solicitado es menor o igual a cero.
:: echo there is no zeroth prime Imprime el mensaje de error exacto esperado por el runner de pruebas.
:: exit /b 0 Finaliza el script con código de salida exitoso.

:: -----------------------------------------------------------------------------
:: SECCIÓN 2: Algoritmo de búsqueda incremental del n-ésimo primo
:: -----------------------------------------------------------------------------
:search_prime
set "count=0"
set "candidate=1"

:next_candidate
set /a "candidate+=1"
call :is_prime %candidate% is_p

if "%is_p%"=="1" (
    set /a "count+=1"
    if !count! equ %target% (
        set "prime=%candidate%"
        goto :output
    )
)

goto :next_candidate

:: set "count=0" Inicializa el contador de números primos encontrados.
:: set "candidate=1" Inicializa el entero a evaluar comenzando la prueba en candidate + 1 = 2.
:: call :is_prime Invoca la subrutina de primalidad pasando el candidato y la variable receptora.
:: set /a "count+=1" Incrementa el conteo cuando el candidato pasa la prueba de primalidad.
:: if !count! equ %target% Salta a la salida una vez alcanzada la ordinalidad requerida.

:: -----------------------------------------------------------------------------
:: SECCIÓN 3: Salida estándar y código de retorno
:: -----------------------------------------------------------------------------
:output
echo !prime!
exit /b 0

:: echo !prime! Envía el n-ésimo número primo a stdout.
:: exit /b 0 Termina la ejecución con código de salida exitoso (Zero Exit Code).

:: -----------------------------------------------------------------------------
:: SUBRUTINA: Evaluación de Primalidad por División de Prueba
:: Parámetro %1: Número entero candidato a evaluar.
:: Parámetro %2: Nombre de la variable de retorno por referencia (1 = Primo, 0 = Compuesto).
:: -----------------------------------------------------------------------------
:is_prime
set "num=%~1"
set "%~2=1"

if %num% lss 2 (
    set "%~2=0"
    exit /b 0
)
if %num% equ 2 exit /b 0

set /a "rem=num %% 2"
if %rem% equ 0 (
    set "%~2=0"
    exit /b 0
)

set "d=3"
:prime_loop
set /a "sq=d * d"
if %sq% gtr %num% exit /b 0

set /a "rem=num %% d"
if %rem% equ 0 (
    set "%~2=0"
    exit /b 0
)

set /a "d+=2"
goto :prime_loop

:: :is_prime Etiqueta de la subrutina de validación matemática.
:: set "%~2=1" Asigna 1 por defecto asumiendo primalidad.
:: set /a "rem=num %% 2" Filtra inmediatamente todos los números pares mayores a 2
:: set /a "sq=d * d" Optimiza el límite del bucle deteniendo la prueba cuando el divisor d supera la raíz cuadrada del candidato.
:: set /a "d+=2" Incrementa únicamente por números impares para reducir iteraciones.
