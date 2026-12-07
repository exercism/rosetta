@echo off
setlocal enabledelayedexpansion

::LAMF documentado en español

:: @ Operador de supresión de comando. 
:: echo off Oculta la línea actual para que no se imprima en pantalla antes de ejecutarse.

:: setlocal Limita el alcance de las variables que se creen o modifiquen dentro de este script
:: enabledelayedexpansion las variables encerradas entre exclamaciones (!var!) se evaluan dinamicamente en el momento que la linea se ejecuta

set "nucleotide=%~1"

:: set Comando asignador de variables de entorno.
:: "" Buenas prácticas para evitar que espacios al final de la línea o caracteres especiales alteren la variable.
:: = Asigna el valor del lado derecho al nombre del lado izquierdo
:: %1 Variable de argumento de posición que captura el primer parámetro enviado al script al ejecutarlo.
:: ~ Operador de eliminación de comillas %1 (%~1) remueve comillas dobles externas que rodean al texto recibido, si las tuviera.

:: Designamos los Contadores iniciales
set /a "countA=0"
set /a "countC=0"
set /a "countG=0"
set /a "countT=0"

:: /a indica a Batch que trate el lado derecho como una expresion aritmetica y no como texto

:: caso en que la cadena nucleotide trajera valores nulos
if not defined nucleotide (
    goto :output
)

:: Se define un salto inmediato a la etiqueta output

:: Obtener la longitud de la cadena
set "len=0"
:length_loop
set "char=!nucleotide:~%len%,1!"
if not "!char!"=="" (
    set /a "len+=1"
    goto :length_loop
)
:: Asignamos 0 a la variable len
:: Punto de anclaje llamado length_loop
:: !...! Lee el valor actual de la variable en tiempo de ejecucion
:: : indica que va a realizar un recorte o modificación sobre el contenido
:: ~%len%,1 Operador de extraccion, empieza en %len%, extrae 1 caracter
:: ie Si nucleotide = AGCT y len vale 2, extrae [C] y lo guarda en char
:: "!char!"=="" condiciona a que el valor sea vacio
:: "len+=1" ordena avanzar una posicion
:: acorde a la condicion del IF goto :length_loop ordena un salto al punto de anclaje

:: Recorrer e inspeccionar cada carácter
set /a "maxIdx=len - 1"
for /L %%i in (0, 1, %maxIdx%) do (
    set "c=!nucleotide:~%%i,1!"

    if "!c!"=="A" (
        set /a "countA+=1"
    ) else if "!c!"=="C" (
        set /a "countC+=1"
    ) else if "!c!"=="G" (
        set /a "countG+=1"
    ) else if "!c!"=="T" (
        set /a "countT+=1"
    ) else (
        echo Invalid nucleotide in strand
        exit /b 1
    )
)
:: Se define la variable maxIdx=len - 1 
:: for /L %%i in (0, 1, %maxIdx%) itera desde 0 hasta el final de la cadena de uno en uno
:: La bandera /L genera una secuencia numerica.
:: devolver un codigo distinto de cero indica que el proceso fallo intencionalmente
:: Si un caracter no coincide con A, C, G o T, la condicion entra al else final

:output
echo !countA!,!countC!,!countG!,!countT!

:: Punto de anclaje output
:: Imprime los conteos

exit /b 0