@echo off
setlocal enabledelayedexpansion
set colorCode=%~2
set "result="

REM Define color-to-number mapping using the mnemonic:
REM Better Be Right Or Your Great Big Values Go Wrong
set "color[0]=black"
set "color[1]=brown"
set "color[2]=red"
set "color[3]=orange"
set "color[4]=yellow"
set "color[5]=green"
set "color[6]=blue"
set "color[7]=violet"
set "color[8]=grey"
set "color[9]=white"

REM Create reverse mapping for color name to number lookup
set "value[black]=0"
set "value[brown]=1"
set "value[red]=2"
set "value[orange]=3"
set "value[yellow]=4"
set "value[green]=5"
set "value[blue]=6"
set "value[violet]=7"
set "value[grey]=8"
set "value[white]=9"

REM Check if no parameter provided or help requested
if "%colorCode%"=="" goto :showHelp
if "%colorCode%"=="help" goto :showHelp
if "%colorCode%"=="/?" goto :showHelp
if "%colorCode%"=="--help" goto :showHelp

REM Convert input to lowercase for case-insensitive matching
for %%i in (A B C D E F G H I J K L M N O P Q R S T U V W X Y Z) do (
    call set "colorCode=%%colorCode:%%i=%%i%%"
)

REM Special command to list all colors
if "%colorCode%"=="list" goto :listColors
if "%colorCode%"=="colors" goto :listColors
if "%colorCode%"=="all" goto :listColors

REM Look up the color value
set "colorValue=!value[%colorCode%]!"

if defined colorValue (
    set "result=!colorValue!"
) else (
    set "result=Invalid color. Use 'help' to see available colors."
)

echo !result!
goto :eof

:listColors
echo Available resistor color codes:
echo.
for /L %%i in (0,1,9) do (
    echo %%i: !color[%%i]!
)
echo.
echo Mnemonic: Better Be Right Or Your Great Big Values Go Wrong
goto :eof

:showHelp
echo Resistor Color Code Lookup Tool
echo.
echo Usage: %~nx0 [color_name^|command]
echo.
echo Commands:
echo   help     - Show this help message
echo   list     - List all available colors and their values
echo   colors   - Same as 'list'
echo   all      - Same as 'list'
echo.
echo Color Names:
echo   black, brown, red, orange, yellow, green, blue, violet, grey, white
echo.
echo Examples:
echo   %~nx0 red        - Returns: 2
echo   %~nx0 blue       - Returns: 6
echo   %~nx0 list       - Shows all colors and values
echo.
echo Mnemonic to remember: Better Be Right Or Your Great Big Values Go Wrong
goto :eof
