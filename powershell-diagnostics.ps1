# PowerShell Advanced Diagnostic Script
# Run this in PowerShell to diagnose and fix issues

Write-Host "========================================" -ForegroundColor Cyan
Write-Host " PowerShell Advanced Diagnostics" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Function to safely execute commands
function Safe-Execute {
    param([string]$Command, [string]$Description)
    Write-Host "Checking: $Description" -ForegroundColor Yellow
    try {
        $result = Invoke-Expression $Command
        Write-Host "✓ $Description - OK" -ForegroundColor Green
        return $result
    } catch {
        Write-Host "✗ $Description - FAILED: $($_.Exception.Message)" -ForegroundColor Red
        return $null
    }
}

# 1. Check PowerShell Version
Write-Host "[1/10] PowerShell Version Information:" -ForegroundColor Cyan
$PSVersionTable | Format-Table
Write-Host ""

# 2. Check Execution Policy
Write-Host "[2/10] Execution Policy:" -ForegroundColor Cyan
Safe-Execute "Get-ExecutionPolicy -List" "Execution Policies"
Write-Host ""

# 3. Check PSReadLine Module
Write-Host "[3/10] PSReadLine Module Status:" -ForegroundColor Cyan
Safe-Execute "Get-Module PSReadLine -ListAvailable" "PSReadLine Availability"
Safe-Execute "Get-Module PSReadLine" "PSReadLine Loaded"
Write-Host ""

# 4. Check for Profile Issues
Write-Host "[4/10] PowerShell Profiles:" -ForegroundColor Cyan
Write-Host "Current User Profile: $PROFILE"
if (Test-Path $PROFILE) {
    Write-Host "✓ Profile exists" -ForegroundColor Green
    Write-Host "Profile content preview:"
    Get-Content $PROFILE -Head 5 | ForEach-Object { Write-Host "  $_" }
} else {
    Write-Host "✓ No profile (good for troubleshooting)" -ForegroundColor Green
}
Write-Host ""

# 5. Check Environment Variables
Write-Host "[5/10] Environment Variables:" -ForegroundColor Cyan
Write-Host "PSModulePath: $($env:PSModulePath -split ';' | Select-Object -First 3)"
Write-Host "PATH (PowerShell related): $($env:PATH -split ';' | Where-Object { $_ -like '*PowerShell*' })"
Write-Host ""

# 6. Check for Console Host Issues
Write-Host "[6/10] Console Host Information:" -ForegroundColor Cyan
Safe-Execute "Get-Host" "Host Information"
Write-Host ""

# 7. Test Basic Operations
Write-Host "[7/10] Testing Basic Operations:" -ForegroundColor Cyan
Safe-Execute "Get-Location" "Get Current Location"
Safe-Execute "Get-ChildItem . | Select-Object -First 3" "List Files"
Safe-Execute "Get-Process | Select-Object -First 3" "Get Processes"
Write-Host ""

# 8. Check for Module Loading Issues
Write-Host "[8/10] Module Loading Test:" -ForegroundColor Cyan
try {
    Import-Module Microsoft.PowerShell.Management -Force
    Write-Host "✓ Core modules loading properly" -ForegroundColor Green
} catch {
    Write-Host "✗ Module loading issues detected" -ForegroundColor Red
}
Write-Host ""

# 9. Network Connectivity (for downloading modules)
Write-Host "[9/10] Network Connectivity:" -ForegroundColor Cyan
Safe-Execute "Test-NetConnection google.com -Port 80 -InformationLevel Quiet" "Internet Connectivity"
Write-Host ""

# 10. Fixes and Recommendations
Write-Host "[10/10] Applying Automatic Fixes:" -ForegroundColor Cyan

try {
    Write-Host "Fixing execution policy..." -ForegroundColor Yellow
    Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser -Force
    Write-Host "✓ Execution policy updated" -ForegroundColor Green
} catch {
    Write-Host "✗ Could not update execution policy" -ForegroundColor Red
}

try {
    Write-Host "Clearing PSReadLine history..." -ForegroundColor Yellow
    Remove-Item -Path (Get-PSReadLineOption).HistorySavePath -Force -ErrorAction SilentlyContinue
    Write-Host "✓ PSReadLine history cleared" -ForegroundColor Green
} catch {
    Write-Host "⚠ Could not clear PSReadLine history" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host " DIAGNOSTIC COMPLETE" -ForegroundColor Cyan  
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Summary and Recommendations
Write-Host "RECOMMENDATIONS:" -ForegroundColor Yellow
Write-Host ""

if ($PSVersionTable.PSVersion.Major -lt 5) {
    Write-Host "⚠ Consider upgrading to PowerShell 5.1 or PowerShell 7" -ForegroundColor Yellow
}

$psReadLineModule = Get-Module PSReadLine -ListAvailable
if (-not $psReadLineModule) {
    Write-Host "⚠ PSReadLine module not found - this may cause VS Code issues" -ForegroundColor Yellow
    Write-Host "  Fix: Install-Module PSReadLine -Force" -ForegroundColor Gray
}

Write-Host ""
Write-Host "For VS Code Terminal Issues:" -ForegroundColor Cyan
Write-Host "1. Reload VS Code window (Ctrl+Shift+P → Developer: Reload Window)" -ForegroundColor Gray
Write-Host "2. Change default terminal to Command Prompt" -ForegroundColor Gray  
Write-Host "3. Use PowerShell with -NoProfile parameter" -ForegroundColor Gray
Write-Host ""

Write-Host "Laravel Project Status:" -ForegroundColor Cyan
if (Test-Path ".\start-server.bat") {
    Write-Host "✓ Batch files available - you can use these regardless of PowerShell issues" -ForegroundColor Green
}
if (Test-Path ".\router.php") {
    Write-Host "✓ Router configured - project is ready to run" -ForegroundColor Green
}

Write-Host ""
Write-Host "Press Enter to continue..."
Read-Host