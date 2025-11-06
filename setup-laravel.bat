@echo off
title LaverUserSystem - Complete Laravel Setup
color 0B
echo.
echo ========================================
echo  LaverUserSystem - Laravel Setup
echo ========================================
echo.
echo This will run the complete Laravel setup:
echo 1. Install Composer dependencies
echo 2. Generate application key
echo 3. Run database migrations
echo 4. Seed sample data
echo 5. Start development server
echo.
echo Make sure MySQL is running first!
echo.
pause

cd /d "%~dp0"

echo.
echo [1/5] Installing Composer dependencies...
composer install
if errorlevel 1 (
    echo ERROR: Composer install failed!
    pause
    exit /b 1
)

echo.
echo [2/5] Generating application key...
php artisan key:generate
if errorlevel 1 (
    echo ERROR: Key generation failed!
    pause
    exit /b 1
)

echo.
echo [3/5] Running database migrations...
php artisan migrate
if errorlevel 1 (
    echo WARNING: Database migration failed. Make sure MySQL is running and .env is configured.
    echo Continuing anyway...
)

echo.
echo [4/5] Seeding sample data...
php artisan db:seed
if errorlevel 1 (
    echo WARNING: Database seeding failed.
    echo Continuing anyway...
)

echo.
echo [5/5] Starting development server...
echo.
echo ========================================
echo  Setup Complete! 
echo  Server starting at http://localhost:8000
echo  Default login: admin@example.com / password
echo ========================================
echo.
php artisan serve

echo.
echo Server stopped. Press any key to exit...
pause > nul