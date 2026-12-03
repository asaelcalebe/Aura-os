@echo off
chcp 65001 >nul
title Aurora OS - Instalador Oficial para Computador
color 0B
cls
echo ========================================================
echo          AURORA OS - INSTALADOR PARA COMPUTADOR
echo ========================================================
echo.
echo [1/3] Verificando navegadores compativeis no seu PC...

set "APP_URL=https://aura-os-assistente-de-voz-e-controle.ai.studio/?installed=1"
set "APP_NAME=Aurora OS"

set "BROWSER_EXE="
if exist "%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe" (
    set "BROWSER_EXE=%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe"
) else if exist "%ProgramFiles%\Microsoft\Edge\Application\msedge.exe" (
    set "BROWSER_EXE=%ProgramFiles%\Microsoft\Edge\Application\msedge.exe"
) else if exist "%ProgramFiles%\Google\Chrome\Application\chrome.exe" (
    set "BROWSER_EXE=%ProgramFiles%\Google\Chrome\Application\chrome.exe"
) else if exist "%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe" (
    set "BROWSER_EXE=%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe"
) else if exist "%LOCALAPPDATA%\Google\Chrome\Application\chrome.exe" (
    set "BROWSER_EXE=%LOCALAPPDATA%\Google\Chrome\Application\chrome.exe"
)

echo [2/3] Criando atalho na Area de Trabalho e Menu Iniciar...
powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "$ws = New-Object -ComObject WScript.Shell; " ^
  "$desktop = [System.IO.Path]::Combine($env:USERPROFILE, 'Desktop', 'Aurora OS.lnk'); " ^
  "$sDesktop = $ws.CreateShortcut($desktop); " ^
  "if ('%BROWSER_EXE%' -ne '') { " ^
  "  $sDesktop.TargetPath = '%BROWSER_EXE%'; " ^
  "  $sDesktop.Arguments = '--app=%APP_URL%'; " ^
  "} else { " ^
  "  $sDesktop.TargetPath = '%APP_URL%'; " ^
  "}; " ^
  "$sDesktop.Description = 'Aurora OS - Assistente de Voz e Controle'; " ^
  "$sDesktop.Save(); " ^
  "$start = [System.IO.Path]::Combine($env:APPDATA, 'Microsoft\Windows\Start Menu\Programs', 'Aurora OS.lnk'); " ^
  "$sStart = $ws.CreateShortcut($start); " ^
  "if ('%BROWSER_EXE%' -ne '') { " ^
  "  $sStart.TargetPath = '%BROWSER_EXE%'; " ^
  "  $sStart.Arguments = '--app=%APP_URL%'; " ^
  "} else { " ^
  "  $sStart.TargetPath = '%APP_URL%'; " ^
  "}; " ^
  "$sStart.Description = 'Aurora OS - Assistente de Voz e Controle'; " ^
  "$sStart.Save();"

echo.
echo [3/3] Instalacao concluida com sucesso!
echo.
echo O atalho 'Aurora OS' foi criado na sua Area de Trabalho e no Menu Iniciar.
echo Iniciando o Aurora OS em modo aplicativo agora...
echo.

if defined BROWSER_EXE (
    start "" "%BROWSER_EXE%" --app="%APP_URL%"
) else (
    start "" "%APP_URL%"
)

timeout /t 3 >nul
exit
