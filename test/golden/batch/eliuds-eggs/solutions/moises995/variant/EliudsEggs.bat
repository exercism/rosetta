@echo off
setlocal enabledelayedexpansion
CHCP 65001

:inicio
cls
set /p decimal=Bienvenido, introduzca un número:
if not defined decimal (goto :inicio)
echo %decimal%|findstr /x /r "^[0-9]*$" >nul
if errorlevel 1 (echo Introduzca un número válido && pause && goto :inicio)

if %decimal% GEQ 2147483646 (echo Numero demasiado grande. El limite para el CMD es 2147483647 && echo Vuelva a intentarlo && pause && goto :inicio)

:binario
cls
set temp=%decimal%
set "binario="
FOR /L %%i IN (0,1,32) DO (
	IF !temp! GTR 0 (
	SET /a residuo=!temp!%%2
	SET /a temp/=2
	set binario=!residuo!!binario!))


echo Tu número decimal en binario es: !binario!
echo Pulse una tecla para continuar
pause >nul

:longitud
set digitos=!binario!
set longitud=0
FOR /L %%b IN (0,1,32) DO (
	set cortado=!digitos:~%%b,1!
	IF NOT "!cortado!" == ""  (
		set /a longitud+=1))
:huevos
set temp3=!binario!
set huevos=0
FOR /L %%c IN (0,1,!longitud!-1) DO (
	set cortado2=!temp3:~%%c,1!
	IF !cortado2! == 1 (
		set /a huevos+=1))
echo El número de huevos en la granja es !huevos!
pause

:repetir
cls
set /p repetir=¿Quiere volver a intentarlo?(Si/No):
If not defined repetir (goto :repetir)
If /i %repetir% == Si (goto :inicio)
If /i %repetir% == no (echo Gracias por participar && echo Pulse una tecla para salir && pause >nul && exit)

echo %repetir%|findstr /r /x /i "Si No" >nul
if errorlevel 1 (echo Por favor, introduzca una respuesta válida && Echo Pulse una tecla para volver a intentarlo && pause >nul && goto :repetir)