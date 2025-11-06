@echo off
title Fix PowerShell Issues - LaverUserSystem
echo.
echo ========================================
echo  PowerShell Troubleshoot Script
echo ========================================
echo.
echo This will attempt to fix PowerShell issues and start the server
echo.
pause

REM Reset PowerShell execution policy
powershell -Command "Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser -Force"

REM Start server using Command Prompt instead
echo.
echo Starting server with Command Prompt (bypassing PowerShell)...
echo.
cd /d "%~dp0"
php -S localhost:8000 router.php

pause