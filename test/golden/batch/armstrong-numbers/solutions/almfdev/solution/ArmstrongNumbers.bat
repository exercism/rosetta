@echo off
setlocal enabledelayedexpansion

:: LAMF documentado en español

:: @ Operador de supresión que evita que se imprima la instrucción actual (@echo off).
:: echo off Deshabilita la impresión en pantalla de las líneas siguientes del script.

:: setlocal Limita el alcance de las variables creadas o modificadas a este script.
:: enabledelayedexpansion Evalúa las variables !var! dinámicamente en tiempo de ejecución.

set "number=%~1"
set "result=false"

:: set Comando asignador de variables de entorno.
:: "" Buenas prácticas para evitar que espacios al final de la línea o caracteres especiales alteren la variable.
:: %~1 Captura el primer argumento eliminando comillas dobles externas.
:: Inicializamos result como false por defecto.

if not defined number goto :output
:: Si la variable viene vacía, goto ordena un salto inmediato al punto de anclaje output.

rem 1. Medir la longitud del número (cantidad de dígitos / potencia)
set "len=0"
:len_loop
set "char=!number:~%len%,1!"
if not "!char!"=="" (
    set /a "len+=1"
    goto :len_loop
)
:: Asignamos 0 a la variable len
:: Definimos el punto de anclaje len_loop
:: !variable:~[inicio],[longitud]! Operador de subcadena, extrae un carácter en la posición inicio
:: Dependiendo si char es nulo, goto te devuelve al punto de anclaje len_loop

rem 2. Sumar cada dígito elevado a la potencia de la longitud (len)
set /a "sum=0"
set /a "maxIdx=len - 1"

:: definimos las variables para el bloque for 


for /L %%i in (0, 1, %maxIdx%) do (
    REM /L Indica a Batch que trate la lista como un rango de números enteros
    REM Extraer el dígito actual en la posición %%i (índice %%i, longitud 1)
    set "digit=!number:~%%i,1!"
    
    REM Calcular la potencia digit^len multiplicando iterativamente, len representa la potencia
    set /a "power=1"
    for /L %%p in (1, 1, %len%) do (
        set /a "power*=digit"
        REM *= operador abreviado ie power=power*digit 
    )
    
    REM Acumular la potencia obtenida en la variable sum
    set /a "sum+=power"
    REM *= operador abreviado ie sum=sum+power
)

rem 3. Comprobar si la suma de las potencias equivale al número original
if !sum! equ %number% (
    set "result=true"
)

:: Punto de anclaje output

:output
echo !result!

:: Imprime el valor final almacenado en la variable result (true o false).

:: exit Comando para finalizar el proceso.
:: /b Modificador de proceso local: termina solo el script actual sin cerrar la ventana principal del proceso cmd.exe.
:: 0 Código de salida exitoso devuelto al sistema.

exit /b 0