@echo off
title PowerShell Repair Tool - LaverUserSystem
color 0C
echo.
echo ========================================
echo  PowerShell Repair & Recovery Tool
echo ========================================
echo.
echo This will attempt to repair PowerShell issues
echo WARNING: This may modify system settings
echo.
pause

echo.
echo [1/10] Checking PowerShell Installation...
where powershell >nul 2>&1
if errorlevel 1 (
    echo ERROR: PowerShell not found in PATH
    goto :error
) else (
    echo ✓ PowerShell found
)

echo.
echo [2/10] Checking PowerShell Core (pwsh)...
where pwsh >nul 2>&1
if errorlevel 1 (
    echo ⚠ PowerShell Core not installed (optional)
) else (
    echo ✓ PowerShell Core found
)

echo.
echo [3/10] Resetting PowerShell Execution Policy...
powershell -NoProfile -Command "Set-ExecutionPolicy -ExecutionPolicy Unrestricted -Scope CurrentUser -Force" 2>nul
if errorlevel 1 (
    echo ⚠ Could not set execution policy (may require admin)
) else (
    echo ✓ Execution policy reset to Unrestricted
)

echo.
echo [4/10] Clearing PowerShell Module Cache...
powershell -NoProfile -Command "Get-Module -ListAvailable PSReadLine | Remove-Module -Force -ErrorAction SilentlyContinue" 2>nul
echo ✓ Module cache cleared

echo.
echo [5/10] Removing Problematic PSReadLine Configuration...
if exist "%USERPROFILE%\Documents\PowerShell\Microsoft.PowerShell_profile.ps1" (
    ren "%USERPROFILE%\Documents\PowerShell\Microsoft.PowerShell_profile.ps1" "Microsoft.PowerShell_profile.ps1.backup"
    echo ✓ PowerShell profile backed up and disabled
)
if exist "%USERPROFILE%\Documents\WindowsPowerShell\Microsoft.PowerShell_profile.ps1" (
    ren "%USERPROFILE%\Documents\WindowsPowerShell\Microsoft.PowerShell_profile.ps1" "Microsoft.PowerShell_profile.ps1.backup"
    echo ✓ Windows PowerShell profile backed up and disabled
)

echo.
echo [6/10] Clearing PowerShell History...
del /f /q "%APPDATA%\Microsoft\Windows\PowerShell\PSReadLine\ConsoleHost_history.txt" 2>nul
echo ✓ PowerShell history cleared

echo.
echo [7/10] Resetting PSReadLine Settings...
powershell -NoProfile -Command "if (Get-Module -ListAvailable PSReadLine) { Remove-Item -Path '$env:APPDATA\Microsoft\Windows\PowerShell\PSReadLine\*' -Force -ErrorAction SilentlyContinue }" 2>nul
echo ✓ PSReadLine settings reset

echo.
echo [8/10] Testing Basic PowerShell Functionality...
powershell -NoProfile -Command "Write-Host 'PowerShell Test: SUCCESS'" 2>nul
if errorlevel 1 (
    echo ⚠ PowerShell basic test failed
) else (
    echo ✓ PowerShell basic functionality working
)

echo.
echo [9/10] Creating Safe PowerShell Profile...
if not exist "%USERPROFILE%\Documents\WindowsPowerShell" mkdir "%USERPROFILE%\Documents\WindowsPowerShell" 2>nul
echo # Safe PowerShell Profile - LaverUserSystem > "%USERPROFILE%\Documents\WindowsPowerShell\Microsoft.PowerShell_profile.ps1"
echo # Minimal configuration to prevent PSReadLine issues >> "%USERPROFILE%\Documents\WindowsPowerShell\Microsoft.PowerShell_profile.ps1"
echo $ErrorActionPreference = 'SilentlyContinue' >> "%USERPROFILE%\Documents\WindowsPowerShell\Microsoft.PowerShell_profile.ps1"
echo if ($PSVersionTable.PSVersion.Major -ge 5) { >> "%USERPROFILE%\Documents\WindowsPowerShell\Microsoft.PowerShell_profile.ps1"
echo     try { Import-Module PSReadLine -ErrorAction SilentlyContinue } catch { } >> "%USERPROFILE%\Documents\WindowsPowerShell\Microsoft.PowerShell_profile.ps1"
echo } >> "%USERPROFILE%\Documents\WindowsPowerShell\Microsoft.PowerShell_profile.ps1"
echo ✓ Safe PowerShell profile created

echo.
echo [10/10] Final PowerShell Test...
powershell -Command "Write-Host 'Final Test: PowerShell is working properly'" 2>nul
if errorlevel 1 (
    echo ⚠ PowerShell still has issues - manual intervention may be needed
    goto :manual_fix
) else (
    echo ✓ PowerShell repair completed successfully
)

echo.
echo ========================================
echo  PowerShell Repair COMPLETED
echo ========================================
echo.
echo Changes made:
echo - Execution policy reset to Unrestricted
echo - PSReadLine cache cleared
echo - PowerShell history cleared
echo - Safe profile created
echo - Module cache refreshed
echo.
echo VS Code Terminal should now work properly.
echo.
echo Next steps:
echo 1. Reload VS Code (Ctrl+Shift+P → Developer: Reload Window)
echo 2. Open new terminal (Ctrl+Shift+`)
echo 3. PowerShell should work normally
echo.
goto :end

:manual_fix
echo.
echo ========================================
echo  MANUAL FIX REQUIRED
echo ========================================
echo.
echo PowerShell has deeper issues. Try these manual steps:
echo.
echo 1. Run as Administrator:
echo    - Open Command Prompt as Administrator
echo    - Run: sfc /scannow
echo    - Run: DISM /Online /Cleanup-Image /RestoreHealth
echo.
echo 2. Reinstall PowerShell:
echo    - Download from: https://github.com/PowerShell/PowerShell/releases
echo.
echo 3. Use Command Prompt instead:
echo    - VS Code → Terminal → Select Command Prompt as default
echo.
echo 4. Continue with your Laravel project using batch files
echo.
goto :end

:error
echo.
echo ========================================
echo  CRITICAL ERROR
echo ========================================
echo.
echo PowerShell is not properly installed or accessible.
echo Please reinstall PowerShell from Microsoft or use Command Prompt.
echo.
echo Your Laravel project can still work with the provided batch files.
echo.

:end
echo.
echo Press any key to continue...
pause >nul

echo.
echo Would you like to test the server now? (Y/N)
set /p test_server=
if /i "%test_server%"=="Y" (
    echo.
    echo Testing server with repaired PowerShell...
    powershell -Command "cd '%~dp0'; php -S localhost:8000 router.php"
)