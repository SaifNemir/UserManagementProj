@echo off
title LaverUserSystem - PHP Development Server
color 0A
echo.
echo ========================================
echo  LaverUserSystem - Laravel Project
echo ========================================
echo.
echo Starting PHP Development Server...
echo.
echo Server will be available at:
echo   http://localhost:8000
echo.
echo Available pages:
echo   - Main: http://localhost:8000
echo   - Demo: http://localhost:8000/simple-demo.php
echo   - Overview: http://localhost:8000/project-overview.html
echo.
echo Press Ctrl+C to stop the server
echo ========================================
echo.

cd /d "%~dp0"
php -S localhost:8000 router.php

echo.
echo Server stopped. Press any key to exit...
pause > nul