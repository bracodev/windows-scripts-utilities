@echo off
title Windows Scripts Utilities
color 0A
echo ========================================
echo      WINDOWS SCRIPTS UTILITIES
echo ========================================
echo.

:: Cambiar al directorio donde está el script
cd /d "%~dp0"

:: Ejecutar PowerShell con la política adecuada
echo Iniciando utilidades de Windows...
echo.
powershell.exe -ExecutionPolicy Bypass -File "utilities.ps1"

:: Pausar para ver si hay errores
echo.
echo Script finalizado. Presione cualquier tecla para salir...
pause > nul