@echo off
setlocal enabledelayedexpansion

:: LAMF documentado en español

:: @ Operador de supresión de eco que evita que se imprima la línea actual en la consola.
:: echo off Deshabilita la impresión automática en pantalla de los comandos que se van ejecutando.

:: setlocal Inicia una sesión local para variables de entorno; impide que los cambios afecten la sesión global de cmd.
:: enabledelayedexpansion Habilita la evaluación tardía de variables mediante la sintaxis !var!, necesaria para evaluar variables cuyo valor cambia dentro de bloques relacionales o bucles en tiempo de ejecución.

set "word=%~1"
set "score=0"

:: set Comando de asignación de variables de entorno.
:: %~1 Captura el primer argumento posicional eliminando las comillas dobles envolventes.
:: score Inicializa el acumulador de puntuación total en 0.

:: -----------------------------------------------------------------------------
:: SECCIÓN 1: Recepción de argumentos y sanitización de casos borde
:: -----------------------------------------------------------------------------
if "%word%"=="" (
    echo 0
    exit /b 0
)

:: if "%word%"=="" Evalúa si el parámetro de entrada está vacío o fue omitido.
:: echo 0 Envía 0 a la salida estándar como resultado del caso nulo.
:: exit /b 0 Finaliza el script con código de salida exitoso sin cerrar el proceso intérprete.

:: -----------------------------------------------------------------------------
:: SECCIÓN 2: Normalización de cadena (Conversión a mayúsculas)
:: -----------------------------------------------------------------------------
for %%A in (A B C D E F G H I J K L M N O P Q R S T U V W X Y Z) do (
    set "word=!word:%%A=%%A!"
)

:: for %%A Iteración sobre la secuencia alfabética de la A a la Z.
:: !word:%%A=%%A! Aprovecha que la sustitución de caracteres en CMD es insensible a mayúsculas/minúsculas para forzar la conversión global de cada letra a su versión mayúscula.

:: -----------------------------------------------------------------------------
:: SECCIÓN 3: Determinación dinámica de la longitud de la cadena
:: -----------------------------------------------------------------------------
set "len=0"

:len_loop
if not "!word:~%len%,1!"=="" (
    set /a len+=1
    goto len_loop
)

:: set "len=0" Inicializa el puntero de índice y contador de cardinalidad.
:: :len_loop Etiqueta de control para la iteración de medición.
:: !word:~%len%,1! Operador de rebanado de cadena que extrae 1 carácter a partir de la posición %len%.
:: set /a len+=1 Realiza la operación aritmética de incremento de longitud en 1.
:: goto len_loop Salto condicional que repite el ciclo mientras la extracción no devuelva una cadena vacía.

:: -----------------------------------------------------------------------------
:: SECCIÓN 4: Pipeline principal de procesamiento e iteración
:: -----------------------------------------------------------------------------
set /a max_idx=len + 1

for /l %%i in (0, 1, %max_idx%) do (
    set "char=!word:~%%i,1!"
    call :get_char_score "!char!" char_score
    set /a score+=char_score
)

:: set /a max_idx=len - 1 Calcula el índice final (cero-indexado) para el límite del bucle.
:: for /l %%i in (0, 1, %max_idx%) Bucle aritmético secuencial que recorre los índices desde 0 hasta max_idx con paso 1.
:: set "char=!word:~%%i,1!" Extrae el carácter individual situado en la posición %%i.
:: call :get_char_score Invoca la subrutina local enviando el carácter y el nombre de la variable receptora por referencia.
:: set /a score+=char_score Acumula el puntaje devuelto por la subrutina en la variable score.

:: -----------------------------------------------------------------------------
:: SECCIÓN 5: Salida estándar y código de retorno
:: -----------------------------------------------------------------------------
echo !score!
exit /b 0

:: echo !score! Imprime la puntuación acumulada total hacia STDOUT (usando evaluación tardía).
:: exit /b 0 Termina el flujo del programa devolviendo el código 0 (éxito).

:: -----------------------------------------------------------------------------
:: SUBRUTINA: Mapping y evaluación de puntuación de Scrabble
:: -----------------------------------------------------------------------------
:get_char_score
set "c=%~1"
set "%~2=0"

for %%L in (A E I O U L N R S T) do if "%c%"=="%%L" (set "%~2=1" & exit /b 0)
for %%L in (D G) do if "%c%"=="%%L" (set "%~2=2" & exit /b 0)
for %%L in (B C M P) do if "%c%"=="%%L" (set "%~2=3" & exit /b 0)
for %%L in (F H V W Y) do if "%c%"=="%%L" (set "%~2=4" & exit /b 0)
for %%L in (K) do if "%c%"=="%%L" (set "%~2=5" & exit /b 0)
for %%L in (J X) do if "%c%"=="%%L" (set "%~2=8" & exit /b 0)
for %%L in (Q Z) do if "%c%"=="%%L" (set "%~2=10" & exit /b 0)
exit /b 0

:: :get_char_score Etiqueta de la subrutina receptora de %1 (carácter) y %2 (variable destino).
:: set "c=%~1" Asigna el carácter a evaluar limpiando comillas.
:: set "%~2=0" Inicializa la variable de salida por referencia con valor predeterminado 0.
:: for %%L in (...) do if "%c%"=="%%L" Evalúa la pertenencia del carácter en los conjuntos de reglas del Scrabble.
:: (set "%~2=X" & exit /b 0) Asigna el valor correspondiente en caso de coincidencia y fuerza la salida inmediata de la subrutina mediante el operador secuenciador &.
