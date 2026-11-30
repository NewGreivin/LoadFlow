@echo off
setlocal

title Generador de Instalador BotFlow
echo ==============================================================================
echo                 GENERADOR DE INSTALADOR OFICIAL BOTFLOW
echo ==============================================================================
echo.

set "SCRIPT_DIR=%~dp0"
cd /d "%SCRIPT_DIR%.."

echo [*] Directorio del proyecto: %CD%

set "ISCC_EXE="
if exist "%LOCALAPPDATA%\Programs\Inno Setup 6\ISCC.exe" set "ISCC_EXE=%LOCALAPPDATA%\Programs\Inno Setup 6\ISCC.exe"
if not defined ISCC_EXE if exist "%ProgramFiles%\Inno Setup 6\ISCC.exe" set "ISCC_EXE=%ProgramFiles%\Inno Setup 6\ISCC.exe"
if not defined ISCC_EXE if exist "C:\Program Files (x86)\Inno Setup 6\ISCC.exe" set "ISCC_EXE=C:\Program Files (x86)\Inno Setup 6\ISCC.exe"

if not defined ISCC_EXE (
    where iscc.exe >nul 2>&1
    if not errorlevel 1 set "ISCC_EXE=iscc.exe"
)

if not defined ISCC_EXE (
    echo [ERROR] No se encontro el compilador de Inno Setup 6.
    echo         Instalalo ejecutando: winget install JRSoftware.InnoSetup
    exit /b 1
)

echo [*] Compilador Inno Setup: "%ISCC_EXE%"
echo.
echo [*] Fase 1: Compilando la aplicacion y ejecutando tests (Gradle)...
call gradlew.bat clean test fatJar packageExe
if errorlevel 1 (
    echo.
    echo [ERROR] Fallo la compilacion de Gradle.
    exit /b 1
)

if not exist "dist\BotFlow\BotFlow.exe" (
    echo [ERROR] No se encontro dist\BotFlow\BotFlow.exe.
    exit /b 1
)

if not exist "dist\BotFlow\app\BotFlow.cfg" (
    echo [ERROR] No se encontro dist\BotFlow\app\BotFlow.cfg.
    exit /b 1
)

if not exist "dist\installer" mkdir "dist\installer"

echo.
echo [*] Fase 2: Generando instalador profesional con Inno Setup...
"%ISCC_EXE%" "installer\inno\setup.iss"
if errorlevel 1 (
    echo.
    echo [ERROR] Fallo la compilacion de Inno Setup.
    exit /b 1
)

echo.
echo ==============================================================================
echo [EXITO] Instalador creado en dist\installer\BotFlow-Setup.exe
echo ==============================================================================
exit /b 0
