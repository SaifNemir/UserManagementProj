@echo off
title LaverUserSystem - Open Project in Browser
echo.
echo Opening LaverUserSystem in your default browser...
echo.

cd /d "%~dp0"

REM Try to open the server if it's running
start http://localhost:8000

REM Also open the offline version as backup
start index.html

echo.
echo Opened project in browser!
echo - Server version: http://localhost:8000 (if server is running)
echo - Offline version: index.html
echo.
pause