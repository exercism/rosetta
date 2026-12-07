@echo off
setlocal enabledelayedexpansion

:: LAMF documentado en español

:: @ Operador de supresión de eco que evita que se imprima la línea actual en la consola.
:: echo off Deshabilita la impresión automática en pantalla de los comandos que se van ejecutando.

:: setlocal Inicia una sesión local para variables de entorno; impide que los cambios afecten la sesión global de cmd.
:: enabledelayedexpansion Habilita la evaluación tardía de variables mediante la sintaxis !var!, necesaria para evaluar variables cuyo valor cambia dentro de bloques relacionales o bucles en tiempo de ejecución.

set "rawH=%~1"
set "rawM=%~2"
set "result="

:: set Comando de asignación de variables de entorno.
:: %~1 y %~2 Capturan el primer y segundo parámetro recibidos desde el ejecutor de pruebas, aplicando el operador ~ para remover comillas envolventes si existieran.
:: result Se inicializa en nulo como buena práctica para evitar arrastrar residuos de ejecuciones previas en memoria.

:: -----------------------------------------------------------------------------
:: SECCIÓN 1: Manejo de valores nulos o parámetros omitidos
:: -----------------------------------------------------------------------------
if not defined rawH set "rawH=0"
if not defined rawM set "rawM=0"
if "!rawH!"=="" set "rawH=0"
if "!rawM!"=="" set "rawM=0"

:: if not defined Comprueba la existencia en la tabla de símbolos del proceso; asigna "0" si el parámetro no fue enviado.
:: if "!rawH!"=="" Protege contra el paso de cadenas vacías explícitas (ej. "").

:: -----------------------------------------------------------------------------
:: SECCIÓN 2: Normalización de cadenas y saneamiento de ceros a la izquierda 
:: -----------------------------------------------------------------------------
:: En set /a, cualquier constante numérica entera que comience con '0' (ej. "08" o "09") 
:: es interpretada sintácticamente por cmd.exe como una constante en Base 8 (Octal).
:: Como '8' y '9' no son dígitos octales válidos, la evaluación aritmética arrojaría un error de sintaxis.
:: Estos bucles remueven sistemáticamente los ceros a la izquierda reservando el signo y manteniendo el '0' escalar.

:clean_h
if "!rawH:~0,1!"=="0" if not "!rawH!"=="0" (
    set "rawH=!rawH:~1!"
    goto :clean_h
)

:: !rawH:~0,1! Extrae una subcadena de longitud 1 desde el índice 0 (primer carácter).
:: if not "!rawH!"=="0" Impide que el valor escalar "0" sea completamente borrado.
:: !rawH:~1! Aplica rebanado de cadena (slicing) removiendo el primer carácter (desplazamiento desde el índice 1).
:: goto :clean_h Reingresa a la etiqueta hasta despojar todos los ceros redundantes a la izquierda.

:clean_m
if "!rawM:~0,1!"=="0" if not "!rawM!"=="0" (
    set "rawM=!rawM:~1!"
    goto :clean_m
)

:: Repite el procedimiento de saneamiento octal para el parámetro de minutos.

:: -----------------------------------------------------------------------------
:: SECCIÓN 3: Conversión de tipos y proyección a minutos totales
:: -----------------------------------------------------------------------------
set /a "h=rawH"
set /a "m=rawM"

:: set /a (Arithmetic) Evalúa las cadenas de texto parseadas a tipos de entero de 32 bits.

set /a "totalMinutes=(h * 60) + m"

:: Mapeo escalar a dimensión única: convierte cualquier combinación de horas y minutos en 
:: un total continuo de minutos transcurridos desde el origen escalar (00:00).
:: Esto simplifica el control de acarreos y los desbordamientos (rollovers) positivos y negativos.

:: -----------------------------------------------------------------------------
:: SECCIÓN 4: Aritmética Modular en Espacio Circual (Reloj de 24 horas = 1440 minutos)
:: -----------------------------------------------------------------------------
set /a "totalMinutes=totalMinutes %% 1440"

:: %% Operador de módulo (residuo). Se duplica el símbolo '%%' en scripts de Batch para escapar el carácter de control.
:: Reduce cualquier magnitud de tiempo transcurrido (incluso mayor a 24h) al residuo congruente del espacio de un día [0, 1439].

if !totalMinutes! lss 0 set /a "totalMinutes+=1440"

:: lss (Less Than / Menor que): Evaluación relacional para números negativos.
:: En cmd.exe, el operador de residuo devuelve un valor negativo si el dividendo es negativo (ej. -40 %% 1440 = -40).
:: Sumar la constante circular del período (1440 minutos) proyecta el residuo al sistema modular congruente positivo [0, 1439].

:: -----------------------------------------------------------------------------
:: SECCIÓN 5: Descomposición de la hora normalizada
:: -----------------------------------------------------------------------------
set /a "finalH=totalMinutes / 60"
set /a "finalM=totalMinutes %% 60"

:: Divisiones de enteros en set /a aplican truncamiento hacia abajo (piso entero).
:: finalH Obtiene la cantidad de horas completas dentro del ciclo de 24h [0 - 23].
:: finalM Obtiene los minutos remanentes en el ciclo de 60m [0 - 59].

:: -----------------------------------------------------------------------------
:: SECCIÓN 6: Formateo y Relleno de Caracteres (Padding de 2 dígitos: "HH:MM")
:: -----------------------------------------------------------------------------
set "fmtH=0!finalH!"
set "fmtH=!fmtH:~-2!"

set "fmtM=0!finalM!"
set "fmtM=!fmtM:~-2!"

:: 0!finalX! Antepone un cero conceptual a la variable numérica (ej. si finalH=8, resulta en "08"; si es 11, en "011").
:: !var:~-2! Extrae los últimos 2 caracteres desde la derecha (índice negativo -2), garantizando una longitud fija de 2 dígitos.

set "result=!fmtH!:!fmtM!"

:: Concatenación explícita mediante delimitadores para construir la representación en cadena con formato ISO de hora "HH:MM".

:: -----------------------------------------------------------------------------
:: SECCIÓN 7: Punto de Salida e Imclusión de Salida Estándar
:: -----------------------------------------------------------------------------
:output
echo !result!

:: echo !result! Envía el resultado procesado a la corriente de salida estándar (stdout), donde es capturado por stdout.bin en el runner de pruebas.

:: exit Comando que finaliza la ejecución de un bloque o rutina.
:: /b (Batch exit) Termina únicamente la ejecución de este script sin cerrar el proceso ejecutor de la ventana CMD.
:: 0 Código de estado devuelto al sistema (Zero Exit Code: Éxito).

exit /b 0