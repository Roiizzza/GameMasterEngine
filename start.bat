@echo off
chcp 65001 >nul
setlocal
cd /d "%~dp0"
title Godot Master Engine

rem --- Setup beim ersten Start (oder mit "start.bat setup" erneut) ---
if not exist "tools\setup-state.json" goto :setup
if /i "%~1"=="setup" goto :setup
goto :menu

:setup
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0setup.ps1"
if errorlevel 1 (
  echo.
  echo Setup hatte einen Fehler. Details stehen oben.
  pause
)

:menu
set "PATH=%USERPROFILE%\.local\bin;%PATH%"
cls
echo.
echo   ============================================
echo      GODOT MASTER ENGINE
echo   ============================================
echo.
echo   [1]  Spieleplaner  - Agenten recherchieren und planen neue Spielideen
echo   [2]  Ideen ansehen - Planer-Webseite im Browser oeffnen
echo   [3]  Spiel bauen   - ausgewaehlte Idee umsetzen (Claude stellt erst Fragen)
echo   [4]  Weiterarbeiten - letzte Claude-Sitzung fortsetzen
echo   [5]  Nur Claude Code oeffnen
echo   [6]  Godot-Editor oeffnen
echo   [7]  Setup erneut ausfuehren (Updates)
echo.
set /p choice="  Auswahl (1-7): "

if "%choice%"=="1" ( claude "/game-planner" & goto :end )
if "%choice%"=="2" ( powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0tools\planner.ps1" & goto :menu )
if "%choice%"=="3" ( claude "/build-game" & goto :end )
if "%choice%"=="4" ( claude --continue & goto :end )
if "%choice%"=="5" ( claude & goto :end )
if "%choice%"=="6" ( powershell -NoProfile -ExecutionPolicy Bypass -Command "$s=Get-Content 'tools\setup-state.json' -Raw | ConvertFrom-Json; Start-Process $s.godot_path -ArgumentList '--editor','--path','game'" & goto :menu )
if "%choice%"=="7" goto :setup
goto :menu

:end
endlocal
