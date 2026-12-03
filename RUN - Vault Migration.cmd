@echo off
title Vault Migration - Execution
cd /d "%~dp0"
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0RUN - Vault Migration.ps1"
set rc=%ERRORLEVEL%
echo.
if not "%rc%"=="0" echo Migration exited with code %rc%. Read the log before touching anything else.
echo This window stays open. Close it when you have read the result.
pause >nul
