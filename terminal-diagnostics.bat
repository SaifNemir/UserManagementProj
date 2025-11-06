@echo off
title VS Code Terminal Diagnostics & Fix
color 0B
echo.
echo ========================================
echo  VS Code Terminal Diagnostics
echo ========================================
echo.
echo Running comprehensive terminal diagnostics...
echo.

REM Check current directory
echo [1/8] Current Directory:
cd
echo.

REM Check PowerShell version and status
echo [2/8] PowerShell Diagnostics:
powershell -Command "Write-Host 'PowerShell Version:' $PSVersionTable.PSVersion"
powershell -Command "Write-Host 'Execution Policy:' (Get-ExecutionPolicy)"
echo.

REM Check if PHP is available
echo [3/8] PHP Availability:
php --version 2>nul
if errorlevel 1 (
    echo WARNING: PHP not found in PATH
) else (
    echo PHP is available
)
echo.

REM Check if Composer is available
echo [4/8] Composer Availability:
composer --version 2>nul
if errorlevel 1 (
    echo WARNING: Composer not found in PATH
) else (
    echo Composer is available
)
echo.

REM Check project files
echo [5/8] Project Files Check:
if exist "start-server.bat" (echo ✓ start-server.bat) else (echo ✗ start-server.bat missing)
if exist "router.php" (echo ✓ router.php) else (echo ✗ router.php missing)
if exist "simple-demo.php" (echo ✓ simple-demo.php) else (echo ✗ simple-demo.php missing)
if exist ".vscode\settings.json" (echo ✓ VS Code settings) else (echo ✗ VS Code settings missing)
echo.

REM Check port availability
echo [6/8] Port 8000 Availability:
netstat -an | findstr ":8000" >nul
if errorlevel 1 (
    echo ✓ Port 8000 is available
) else (
    echo ⚠ Port 8000 is in use
    echo Processes using port 8000:
    netstat -ano | findstr ":8000"
)
echo.

REM Apply PowerShell fixes
echo [7/8] Applying PowerShell Fixes:
powershell -NoProfile -Command "Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser -Force" 2>nul
if errorlevel 1 (
    echo WARNING: Could not set PowerShell execution policy
) else (
    echo ✓ PowerShell execution policy updated
)
echo.

REM Test basic server start
echo [8/8] Testing Server Start:
echo Starting PHP server test (5 seconds)...
start /B php -S localhost:8001 -t . >nul 2>&1
timeout /t 2 >nul
curl -s http://localhost:8001 >nul 2>&1
if errorlevel 1 (
    echo ⚠ Server test failed or curl not available
) else (
    echo ✓ PHP server can start successfully
)
taskkill /f /im php.exe >nul 2>&1
echo.

echo ========================================
echo  DIAGNOSTIC COMPLETE
echo ========================================
echo.
echo Recommended Actions:
echo 1. Reload VS Code: Ctrl+Shift+P → "Developer: Reload Window"
echo 2. Open new terminal: Ctrl+Shift+`
echo 3. Terminal should now default to Command Prompt
echo 4. If issues persist, use the batch files directly
echo.
echo Available Launchers:
echo - launcher.bat     (Menu system)
echo - start-server.bat (Direct server start)  
echo - fix-terminal.bat (Additional PowerShell fixes)
echo.
pause

echo.
echo Would you like to start the server now? (Y/N)
set /p start_server=
if /i "%start_server%"=="Y" (
    echo.
    echo Starting LaverUserSystem server...
    php -S localhost:8000 router.php
)

pause