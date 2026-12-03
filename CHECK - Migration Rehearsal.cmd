@echo off
title Vault Migration - Rehearsal (read only)
cd /d "%~dp0"
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0_Migration_Rehearsal.ps1"
echo.
echo This window stays open. Close it when you have read the result.
pause >nul
