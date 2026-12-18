@echo off
setlocal EnableExtensions
title Servidor Aventura 1.21.1 (NeoForge)
cd /d "%~dp0"

where java >nul 2>nul
if errorlevel 1 (
  echo [ERROR] No se encontro Java en el PATH.
  echo Instala Java 21 (Eclipse Temurin) y agrega su carpeta bin al PATH.
  pause
  exit /b 1
)

set "JVER="
for /f "tokens=3" %%v in ('java -version 2^>^&1 ^| findstr /i "version"') do if not defined JVER set "JVER=%%v"
set "JVER=%JVER:"=%"
for /f "tokens=1 delims=._-" %%m in ("%JVER%") do set "JMAJOR=%%m"

if not "%JMAJOR%"=="21" (
  echo [ERROR] Se detecto Java %JVER%. Este servidor necesita Java 21.
  echo Descargalo de https://adoptium.net/temurin/releases/?version=21
  pause
  exit /b 1
)

echo Iniciando servidor con Java %JVER% ...
echo RAM configurada en user_jvm_args.txt  -  NeoForge 21.1.268
echo.
java @user_jvm_args.txt @libraries/net/neoforged/neoforge/21.1.268/win_args.txt --nogui
echo.
echo El servidor se ha detenido.
pause
