@echo off
setlocal EnableDelayedExpansion

:: LAMF documentado en español

:: @ Operador de supresión de eco que evita que se imprima la línea actual en la consola.
:: echo off Deshabilita la impresión automática en pantalla de los comandos que se van ejecutando.

:: setlocal Inicia una sesión local para variables de entorno; impide que los cambios afecten la sesión global de cmd.
:: EnableDelayedExpansion Habilita la evaluación tardía de variables mediante la sintaxis !var!, necesaria para evaluar variables cuyo valor cambia dentro de bloques relacionales o bucles en tiempo de ejecución.

set "input=%~1"
set "count=0"

:: set Comando de asignación de variables de entorno.
:: %~1 Captura la cadena completa de palabras pasada en el primer argumento posicional.
:: count Contador de cardinalidad para registrar la cantidad total de palabras procesadas.

:: -----------------------------------------------------------------------------
:: SECCIÓN 1: Sanitización y validación de entrada vacía
:: -----------------------------------------------------------------------------
if "%input%"=="" exit /b 0

:: if "%input%"=="" Evalúa si la cadena de entrada está vacía; si es así, finaliza sin imprimir nada en stdout.

:: -----------------------------------------------------------------------------
:: SECCIÓN 2: Descomposición de la cadena e indexación de palabras
:: -----------------------------------------------------------------------------
for %%A in (%input%) do (
    set /a "count+=1"
    set "word_!count!=%%A"
)

:: for %%A in (%input%) Tokeniza la cadena separada por espacios e itera sobre cada palabra individual.
:: set /a "count+=1" Incrementa el índice posicional de palabras.
:: set "word_!count!=%%A" Almacena cada palabra de forma indexada en variables dinámicas word_1, word_2, etc.

:: -----------------------------------------------------------------------------
:: SECCIÓN 3: Re-verificación de conteo de palabras
:: -----------------------------------------------------------------------------
if %count% equ 0 exit /b 0

:: if %count% equ 0 Salida de seguridad en caso de que no se haya indexado ninguna palabra.

:: -----------------------------------------------------------------------------
:: SECCIÓN 4: Generación de los versos de encadenamiento (W_i -> W_i+1)
:: -----------------------------------------------------------------------------
set /a "limit=count - 1"

if %limit% gtr 0 (
    for /L %%i in (1, 1, %limit%) do (
        set /a "next=%%i + 1"
        for %%j in (!next!) do (
            echo For want of a !word_%%i! the !word_%%j! was lost.
        )
    )
)

:: set /a "limit=count - 1" Establece el número de pares contiguos a procesar.
:: for /L %%i in (1, 1, %limit%) Genera la secuencia de índices de las palabras iniciales de cada verso.
:: for %%j in (!next!) Resuelve la indirección dinámica para leer la variable word_!next!.
:: echo For want of a ... Imprime el verso correspondiente enviando el salto de línea a stdout.

:: -----------------------------------------------------------------------------
:: SECCIÓN 5: Generación de la estrofa final de cierre
:: -----------------------------------------------------------------------------
echo And all for the want of a !word_1!.
exit /b 0

:: echo And all for the want of a !word_1!. Imprime la cláusula de cierre utilizando la primera palabra indexada.
:: exit /b 0 Termina la ejecución con código de salida exitoso (Zero Exit Code).
