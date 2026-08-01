@echo off
setlocal EnableExtensions
title ChatGPT Desktop - One Click Installer

REM ============================================================
REM  ChatGPT Desktop - One Click Installer
REM  Installs winget (App Installer) if missing, then installs
REM  the official ChatGPT desktop app via winget.
REM  Double-click this file. It will request Administrator (UAC).
REM ============================================================

REM ---- Self-elevate to Administrator ----
net session >nul 2>&1
if not %errorlevel%==0 (
  echo Requesting administrator privileges...
  powershell -NoProfile -Command "Start-Process '%~f0' -Verb RunAs"
  exit /b
)

echo ============================================================
echo   ChatGPT Desktop - One Click Installer
echo ============================================================
echo.

REM ---- If winget already exists, skip straight to ChatGPT ----
where winget >nul 2>&1
if %errorlevel%==0 goto :INSTALL_CHATGPT

echo [..] winget not found. Installing winget first...
echo.

set "TMPDIR=%TEMP%\winget_setup"
set "VER=1.29.280"
set "BASE=https://github.com/microsoft/winget-cli/releases/download/v%VER%"
if not exist "%TMPDIR%" mkdir "%TMPDIR%"

echo [1/4] Downloading DesktopAppInstaller package...
powershell -NoProfile -ExecutionPolicy Bypass -Command "[Net.ServicePointManager]::SecurityProtocol=[Net.SecurityProtocolType]::Tls12; Invoke-WebRequest -Uri '%BASE%/Microsoft.DesktopAppInstaller_8wekyb3d8bbwe.msixbundle' -OutFile '%TMPDIR%\DesktopAppInstaller.msixbundle'"
if errorlevel 1 goto :ERR

echo [2/4] Downloading dependencies...
powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-WebRequest -Uri '%BASE%/DesktopAppInstaller_Dependencies.zip' -OutFile '%TMPDIR%\deps.zip'"
if errorlevel 1 goto :ERR

echo [3/4] Extracting dependencies...
powershell -NoProfile -ExecutionPolicy Bypass -Command "Expand-Archive -Force -Path '%TMPDIR%\deps.zip' -DestinationPath '%TMPDIR%\deps'"
if errorlevel 1 goto :ERR

echo [4/4] Installing dependencies and winget...
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-ChildItem '%TMPDIR%\deps' -Recurse -Filter *.appx ^| Where-Object { $_.Name -notmatch 'arm64' } ^| ForEach-Object { try { Add-AppxPackage -Path $_.FullName -ErrorAction Stop } catch {} }; Add-AppxPackage -Path '%TMPDIR%\DesktopAppInstaller.msixbundle'"
if errorlevel 1 goto :ERR

echo [OK] winget installed.
echo.

:INSTALL_CHATGPT
echo [..] Installing ChatGPT Desktop...
where winget >nul 2>&1
if %errorlevel%==0 (
  winget install --id 9PLM9XGG6VKS -e --source msstore --accept-package-agreements --accept-source-agreements
) else (
  "%LOCALAPPDATA%\Microsoft\WindowsApps\winget.exe" install --id 9PLM9XGG6VKS -e --source msstore --accept-package-agreements --accept-source-agreements
)

echo.
echo ============================================================
echo   Done. ChatGPT Desktop should be installed now.
echo   Find "ChatGPT" in the Start Menu and sign in.
echo ============================================================
echo.
pause
exit /b 0

:ERR
echo.
echo [ERROR] A step failed. Check your internet connection, run as
echo         Administrator, then try again. If it keeps failing,
echo         copy the error message and ask for help.
echo.
pause
exit /b 1
