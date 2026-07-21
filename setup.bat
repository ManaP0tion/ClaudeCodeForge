@echo off
title Claude Code Installer - Checking Privileges

:: Check Administrator Privileges
openfiles >nul 2>&1
if %errorLevel% == 0 (
    goto :run_setup
) else (
    goto :request_admin
)

:request_admin
echo Requesting administrator privileges...
powershell -Command "Start-Process -FilePath '%~dpnx0' -Verb RunAs"
exit /b

:run_setup
cd /d "%~dp0"
title Claude Code Installer

:: Convert setup.ps1 to UTF-8 with BOM to prevent Korean character parsing error on PowerShell 5.1
powershell -NoProfile -ExecutionPolicy Bypass -Command "$path = Join-Path (Get-Location) 'setup.ps1'; if (Test-Path $path) { $content = [System.IO.File]::ReadAllText($path); [System.IO.File]::WriteAllText($path, $content, [System.Text.Encoding]::UTF8) }"

powershell -NoProfile -ExecutionPolicy Bypass -File "setup.ps1"
if %errorLevel% neq 0 (
    echo.
    echo [ERROR] An error occurred during installation.
    pause
)
exit /b
