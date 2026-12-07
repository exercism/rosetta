@echo off
setlocal EnableDelayedExpansion

:: LAMF documentado en español

:: @ Operador de supresión de eco que evita que se imprima la línea actual en la consola.
:: echo off Deshabilita la impresión automática en pantalla de los comandos que se van ejecutando.

:: setlocal Inicia una sesión local para variables de entorno; impide que los cambios afecten la sesión global de cmd.
:: EnableDelayedExpansion Habilita la evaluación tardía de variables mediante la sintaxis !var!, necesaria para evaluar variables cuyo valor cambia dentro de bloques relacionales o bucles en tiempo de ejecución.

set "start=%~1"
set "end=%~2"

:: set Comando de asignación de variables de entorno.
:: %~1 Captura el índice del verso inicial del rango solicitado.
:: %~2 Captura el índice del verso final del rango solicitado.

:: -----------------------------------------------------------------------------
:: SECCIÓN 1: Definición de vectores asociativos de datos (Animales y Comentarios)
:: -----------------------------------------------------------------------------
set "animal_1=fly"
set "animal_2=spider"
set "animal_3=bird"
set "animal_4=cat"
set "animal_5=dog"
set "animal_6=goat"
set "animal_7=cow"
set "animal_8=horse"

set "remark_2=It wriggled and jiggled and tickled inside her."
set "remark_3=How absurd to swallow a bird!"
set "remark_4=Imagine that, to swallow a cat!"
set "remark_5=What a hog, to swallow a dog!"
set "remark_6=Just opened her throat and swallowed a goat!"
set "remark_7=I don't know how she swallowed a cow!"
set "remark_8=She's dead, of course!"

:: set "animal_..." Vector hash que mapea cada posición numérica con el nombre del animal correspondiente.
:: set "remark_..." Vector hash con los comentarios o exclamaciones específicas para cada animal introducido.

:: -----------------------------------------------------------------------------
:: SECCIÓN 2: Generación del rango de versos [start, end]
:: -----------------------------------------------------------------------------
for /L %%V in (%start%, 1, %end%) do (
    call :generate_verse %%V
)

exit /b 0

:: for /L %%V in (...) Recorre linealmente todos los números de verso requeridos en el lote.
:: call :generate_verse Invoca la subrutina generadora para ensamblar el verso individual %%V.
:: exit /b 0 Finaliza el script principal limpiamente con código de retorno cero.

:: -----------------------------------------------------------------------------
:: SUBRUTINA: Generación de un verso individual
:: Parámetro %1: Número del verso a emitir (1 a 8)
:: -----------------------------------------------------------------------------
:generate_verse
set "v=%~1"

:: Encabezado del verso (Común a todos los animales)
echo I know an old lady who swallowed a !animal_%v%!.

:: Imprimir comentario específico según el animal (si existe)
if defined remark_%v% (
    echo !remark_%v%!
)

:: Caso especial: Si es el caballo (verso 8), finaliza inmediatamente el verso
if %v% equ 8 exit /b 0

:: Cadenas regresivas de persecución (para versos mayores a 1)
if %v% GEQ 1 (
    for /L %%i in (%v%, -1, 2) do (
        set /a "prev=%%i - 1"
        for %%p in (!prev!) do (
            if %%p equ 2 (
                echo She swallowed the !animal_%%i! to catch the spider that wriggled and jiggled and tickled inside her.
            ) else (
                echo She swallowed the !animal_%%i! to catch the !animal_%%p!.
            )
        )
    )
)

:: Cierre del verso (Común a los versos 1 al 7)
echo I don't know why she swallowed the fly. Perhaps she'll die.
exit /b 0

:: :generate_verse Etiqueta de la subrutina del motor de versos.
:: if %v% equ 8 Corta la ejecución para el caballo ya que "She's dead, of course!" concluye el verso sin encadenamiento.
:: for /L %%i in (%v%, -1, 2) Recorre de manera descendente para formar las persecuciones recursivas (ej. cat -> bird -> spider -> fly).
:: if %%p equ 2 Modifica la plantilla para incluir la coletilla descriptiva especial de la araña al ser atrapada por el pájaro.
