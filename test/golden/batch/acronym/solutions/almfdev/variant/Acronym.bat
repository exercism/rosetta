@echo off
setlocal enabledelayedexpansion

:: LAMF documentado en español

:: @ Operador de supresión que evita que se imprima la instrucción actual (@echo off).
:: echo off Deshabilita la impresión en pantalla de las líneas siguientes del script.

:: setlocal Limita el alcance de las variables creadas o modificadas a este script.
:: enabledelayedexpansion Evalúa las variables !var! dinámicamente en tiempo de ejecución.

set "phrase=%~1 %~2 %~3 %~4 %~5 %~6 %~7 %~9 %~9"
set "acronym="

:: set Comando asignador de variables de entorno.
:: "" Buenas prácticas para evitar que espacios al final de la línea o caracteres especiales alteren la variable.
:: = Asigna el valor del lado derecho al nombre del lado izquierdo.
:: %1 Variable de argumento de posición que captura el primer parámetro enviado al script al ejecutarlo.
:: ~ Operador de eliminación de comillas: %~1 remueve comillas dobles externas que rodean al texto recibido.

:: En caso de que la variable sea vacía
if not defined phrase goto :output
:: Si viene vacía, goto ordena un salto inmediato al punto de anclaje output.

:: 1. Reemplazar guiones y guiones bajos por espacios, y quitar apóstrofes
set "phrase=!phrase:-= !"
set "phrase=!phrase:_= !"
set "phrase=!phrase:'=!"
:: Cada renglón normaliza separadores a espacios y elimina puntuación innecesaria.

:: Cuando un bucle FOR sin banderas recibe una cadena entre paréntesis, Batch la tokeniza 
:: automáticamente dividiéndola en palabras separadas por espacios. En cada iteración, %%W contendrá una sola palabra.
:: Recorrer palabra por palabra
for %%W in (!phrase!) do (

    REM Almacenamos la palabra actual en la variable word (uso de REM dentro del bloque FOR por seguridad)
    set "word=%%W"
    
    REM Extraer la primera letra (índice 0, longitud 1)
    set "first=!word:~0,1!"

    REM Convertir esa primera letra a mayúscula
    for %%L in (A B C D E F G H I J K L M N O P Q R S T U V W X Y Z) do (
        set "first=!first:%%L=%%L!"
    )
    
    REM Acumular la letra en el acrónimo y concatenar
    set "acronym=!acronym!!first!"
)

:: Punto de anclaje output

:output
echo !acronym!

:: Imprime el valor final almacenado en la variable acronym.

:: exit Comando para finalizar el proceso.
:: /b Modificador de proceso local: termina solo el script actual sin cerrar la ventana principal del proceso cmd.exe.
:: 0 Código de salida exitoso devuelto al sistema.

exit /b 0