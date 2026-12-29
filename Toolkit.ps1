
# ==========================================
# WINDOWS IT SUPPORT TOOLKIT
# Main Launcher
# ==========================================

# Find the project directory
$ProjectPath = $PSScriptRoot

# Keep the menu running until the user exits
do {

    Clear-Host

    Write-Host "========================================" -ForegroundColor Cyan
    Write-Host "       WINDOWS IT SUPPORT TOOLKIT       " -ForegroundColor Cyan
    Write-Host "========================================" -ForegroundColor Cyan

    Write-Host ""
    Write-Host "1. System Health Check"
    Write-Host "2. Performance Diagnostics"
    Write-Host "3. Exit"
    Write-Host ""

    $Choice = Read-Host "Select an option"

    switch ($Choice) {

        "1" {
            Clear-Host

            Write-Host "Starting System Health Check..." -ForegroundColor Cyan

            & (Join-Path $ProjectPath "scripts\SystemHealth.ps1")

            Write-Host ""
            Read-Host "Press Enter to return to the menu"
        }

        "2" {
            Clear-Host

            Write-Host "Starting Performance Diagnostics..." -ForegroundColor Cyan

            & (Join-Path $ProjectPath "scripts\performanceDiagnostics.ps1")

            Write-Host ""
            Read-Host "Press Enter to return to the menu"
        }

        "3" {
            Write-Host ""
            Write-Host "Exiting Windows IT Support Toolkit..." -ForegroundColor Yellow
        }

        default {
            Write-Host ""
            Write-Host "Invalid selection. Please choose 1, 2, or 3." -ForegroundColor Red

            Start-Sleep -Seconds 2
        }
    }

} while ($Choice -ne "3")
