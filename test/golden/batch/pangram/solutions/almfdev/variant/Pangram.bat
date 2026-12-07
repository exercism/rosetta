@echo off
setlocal enabledelayedexpansion

:: @ Operador de supresión de comando. 
:: Oculta la línea actual para que no se imprima en pantalla antes de ejecutarse.
:: echo Comando de visualización de texto en la consola.

:: setlocal Limita el alcance de las variables que se creen o modifiquen dentro de este script, evitando que contaminen el entorno global del sistema tras finalizar la ejecución.
:: enabledelayedexpansion: Activa la expansión retardada de variables. Al activar esta opción, las variables encerradas entre exclamaciones (!var!) se evalúan dinámicamente en el momento exacto en que la línea se ejecuta, lo cual es necesario para modificar y leer variables dentro de bucles FOR o bloques IF.

set "sentence=%~1"
set "result=true"

:: set Comando asignador de variables de entorno.
:: "" Buenas prácticas para evitar que espacios al final de la línea o caracteres especiales alteren la variable.
:: = Asigna el valor del lado derecho al nombre del lado izquierdo
:: %1 Variable de argumento de posición que captura el primer parámetro enviado al script al ejecutarlo.
:: ~ Operador de eliminación de comillas %1 (%~1) remueve comillas dobles externas que rodean al texto recibido, si las tuviera.
:: Inicializa la variable result con la cadena "true" asume como hipótesis inicial que el texto evaluado ES un pangrama.

:: caso cadena nula
if not defined sentence (
    set "result=false"
    goto :output
)

:: if estructura condicional
:: nop operador logico de negacion
:: defined Operador de verificacion de existencia de variables. Verdadero si la variable existe y no es nula
:: Asigna "false" si la frase está vacía
:: goto instruccion de salto incondicional del flujo de ejecucion
:: etiqueta de destino, marca el lugar del salto inmediato (goto)

:: Asegurar lowcase
for %%L in (a b c d e f g h i j k l m n o p q r s t u v w x y z) do (
    set "sentence=!sentence:%%L=%%L!"
)

:: for bucle de iteracion
:: %%L: Variable de iteración exclusiva del bucle 
:: in (...) Define el conjunto de elementos a recorrer
:: do acciones a realizar por cada iteracion
:: !sentence:...! Acceso a la variable sentence mediante la expansion retardada.
:: :%%L representa el texto a buscar [En Batch, las operaciones de busqueda sobre variables no son sensibles a mayúsculas]
:: La parte tras el igual (=%%L) indica el texto de reemplazo.
:: Reemplaza cualquier aparición de la variable de la lista (%%L) por su versión explícita en minúscula

:: Verificar la presencia de cada letra del abecedario
for %%A in (a b c d e f g h i j k l m n o p q r s t u v w x y z) do (
    if "!sentence:%%A=!"=="!sentence!" (
        set "result=false"
        goto :output
    )
)

:: for bucle de iteracion
:: %%A: Variable de iteracion exclusiva del bucle 
:: in (...) Define el conjunto de elementos a recorrer
:: do acciones a realizar por cada iteracion
:: if estrucutra condicional dentro del bucle, termina en el siguiente ')' inmediato
:: !sentence:%%A=! : Intenta eliminar todas las apariciones de la letra %%A en sentence. 
:: %%A=! Al no escribir nada entre = y la exclamacion de cierre !, se indica reemplace %%A por la cadena vacia.
:: == (Operador de igualdad de cadenas) Compara dos expresiones de texto carácter por caracter.
:: "!sentence:%%A=!"=="!sentence!" compara la cadena con el caracter eliminado con la cadena original
:: Si existe igualdad, quiere decir que la variable %%A no estaba presente en la cadena
:: set "result=false" si falta alguna variable, se rompe la condicion del panagrama, se asigna false
:: Corta la ejecucion del bucle inmediatamente y salta a la etiqueta de salida :output.

:output
echo !result!

:: output etiqueta de destino de salto dentro del script nombrado.
:: Imprime el valor final almacenado en la variable result (true o false).

:: Comando para finalizar el proceso.
:: /b Modificador de proceso local Termina solo el script actual sin cerrar la ventana principal del proceso cmd.exe
:: 0 Codigo de retorno Devuelve 0 al sistema
exit /b 1
