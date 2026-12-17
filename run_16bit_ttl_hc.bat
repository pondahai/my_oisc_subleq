@echo off
chcp 65001 >nul
setlocal

set "CIRC=%~dp0A16D16\oisc_D16A16bit_ttl_hc.circ"
set "LIB=%~dp0A16D16\logi7400\logi7400ic_hc.circ"

if defined LOGISIM_JAR (
    set "JAR=%LOGISIM_JAR%"
) else (
    set "JAR=%~dp0logisim-evolution.jar"
)

if not exist "%JAR%" (
    echo [ERROR] Logisim-evolution JAR not found: "%JAR%"
    echo.
    echo Please download Logisim-evolution 5.0.4-HC and either:
    echo   1. Set environment variable LOGISIM_JAR to its full path, or
    echo   2. Place logisim-evolution.jar in this folder: %~dp0
    pause
    exit /b 1
)

if not exist "%CIRC%" (
    echo [ERROR] Circuit file not found: "%CIRC%"
    pause
    exit /b 1
)

if not exist "%LIB%" (
    echo [ERROR] 7400 library file not found: "%LIB%"
    pause
    exit /b 1
)

where javaw >nul 2>nul
if errorlevel 1 (
    echo [ERROR] Java ^(javaw^) not found. Please install Java first.
    pause
    exit /b 1
)

start "" javaw -jar "%JAR%" "%CIRC%"
