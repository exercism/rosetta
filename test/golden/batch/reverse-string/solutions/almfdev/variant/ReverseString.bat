@echo off
setlocal enabledelayedexpansion

:: LAMF documentado en español

:: @ Operador de supresión que evita que se imprima la instrucción actual (@echo off).
:: echo off Deshabilita la impresión en pantalla de las líneas siguientes del script.

:: setlocal Limita el alcance de las variables creadas o modificadas a este script.
:: enabledelayedexpansion Evalúa las variables !var! dinámicamente en tiempo de ejecución.

set "str=%~1"
set "result="

:: set Comando asignador de variables de entorno.
:: %~1 Captura el primer argumento de entrada eliminando comillas dobles externas.
:: Inicializamos result como variable vacía.

if not defined str goto :output
if "!str!"=="" goto :output
:: Si la cadena viene vacía o sin definir, salta directamente a la salida.

rem 1. Medir la longitud exacta de la cadena limpiando la variable temporal en cada paso
set "len=0"

:len_loop
set "char="
set "char=!str:~%len%,1!"
if defined char (
    set /a "len+=1"
    goto :len_loop
)

rem 2. Recorrer la cadena desde el último índice hasta el primero (decrementando)
set /a "maxIdx=len + 1"

for /L %%i in (%maxIdx%, -1, 0) do (
    REM Extraer el carácter en la posición %%i
    set "c=!str:~%%i,1!"
    
    REM Concatenar el carácter extraído al final de la variable de resultado
    set "result=!result!!c!"
)

:: Punto de anclaje output

:output
echo(!result!

:: Imprime la cadena almacenada en result. El uso de echo( evita el mensaje "ECHO está desactivado" si result está vacía.

:: exit Comando para finalizar el proceso.
:: /b Modificador de proceso local: termina solo el script actual sin cerrar la ventana principal del proceso cmd.exe.
:: 0 Código de salida exitoso devuelto al sistema.

exit /b 0