@echo off
setlocal enabledelayedexpansion

:: Derive project name from parent folder name (projects/<project>/preview -> <project>)
for %%I in ("%~dp0..") do set "PROJECT_NAME=%%~nxI"

title NoctAssetForge - Preview [%PROJECT_NAME%]

set "TARGET_URL=http://localhost:5173/projects/%PROJECT_NAME%/preview/"

echo ========================================================
echo   NoctAssetForge - Project Contextual Preview
echo   Project: %PROJECT_NAME%
echo   URL: %TARGET_URL%
echo ========================================================
echo.

:: Check if Vite server is already active on port 5173
curl -s http://localhost:5173 >nul 2>&1
if %errorlevel% equ 0 (
  echo Dev server already running! Opening preview tab...
  start %TARGET_URL%
  exit /b
)

:: If server is not running, navigate to repo root and start Vite
echo Dev server is not running. Starting server and opening preview...
for %%I in ("%~dp0..\..\..") do set "REPO_ROOT=%%~fI"

cd /d "%REPO_ROOT%"
timeout /t 2 /nobreak >nul
start %TARGET_URL%
npm run view
