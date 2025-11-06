@echo off
title LaverUserSystem - Multi-Method Launcher
color 0E
:menu
cls
echo.
echo ========================================
echo  LaverUserSystem - Choose Launch Method
echo ========================================
echo.
echo 1. Start Server (Command Prompt)
echo 2. Start Server (PowerShell Bypass)
echo 3. Open Project Files Only
echo 4. Fix Terminal Issues
echo 5. Open in Browser (Offline)
echo 6. Complete Laravel Setup
echo 7. Exit
echo.
set /p choice="Choose an option (1-7): "

if "%choice%"=="1" goto cmd_server
if "%choice%"=="2" goto ps_bypass
if "%choice%"=="3" goto open_files
if "%choice%"=="4" goto fix_terminal
if "%choice%"=="5" goto browser_offline
if "%choice%"=="6" goto full_setup
if "%choice%"=="7" goto exit
echo Invalid choice. Please try again.
timeout /t 2 >nul
goto menu

:cmd_server
echo.
echo Starting server with Command Prompt...
cd /d "%~dp0"
php -S localhost:8000 router.php
pause
goto menu

:ps_bypass
echo.
echo Starting server bypassing PowerShell issues...
cmd /c "cd /d "%~dp0" && php -S localhost:8000 router.php"
pause
goto menu

:open_files
echo.
echo Opening project files...
start .
start index.html
pause
goto menu

:fix_terminal
echo.
echo Attempting to fix terminal issues...
powershell -NoProfile -Command "Set-ExecutionPolicy RemoteSigned -Scope CurrentUser -Force"
echo Terminal fix attempted.
pause
goto menu

:browser_offline
echo.
echo Opening offline version...
start index.html
start project-overview.html
pause
goto menu

:full_setup
echo.
echo Running complete Laravel setup...
call setup-laravel.bat
pause
goto menu

:exit
echo.
echo Goodbye!
timeout /t 1 >nul
exit