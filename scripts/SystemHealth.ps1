
# ==========================================
# Windows IT Support Toolkit
# Script: SystemHealth.ps1
# Purpose: Collect basic Windows system info
# ==========================================

Write-Host "`n===== SYSTEM HEALTH REPORT =====" -ForegroundColor Cyan

# Computer information
$Computer = Get-CimInstance Win32_ComputerSystem
$OperatingSystem = Get-CimInstance Win32_OperatingSystem
$Processor = Get-CimInstance Win32_Processor

# Display computer name
Write-Host "`nComputer Name:" $Computer.Name

# Display Windows version
Write-Host "Operating System:" $OperatingSystem.Caption
Write-Host "Version:" $OperatingSystem.Version

# Display processor
Write-Host "Processor:" $Processor.Name

# Calculate installed memory
$RAM = [math]::Round($Computer.TotalPhysicalMemory / 1GB, 2)
Write-Host "Installed RAM: $RAM GB"

# Calculate available disk space
$Disk = Get-CimInstance Win32_LogicalDisk -Filter "DeviceID='C:'"
$FreeSpace = [math]::Round($Disk.FreeSpace / 1GB, 2)
$TotalSpace = [math]::Round($Disk.Size / 1GB, 2)

Write-Host "`n===== DISK INFORMATION =====" -ForegroundColor Cyan
Write-Host "Total C: Drive: $TotalSpace GB"
Write-Host "Free C: Space: $FreeSpace GB"

# Calculate system uptime
$LastBoot = $OperatingSystem.LastBootUpTime
$Uptime = (Get-Date) - $LastBoot

Write-Host "`n===== SYSTEM UPTIME =====" -ForegroundColor Cyan
Write-Host "Days: $($Uptime.Days)"
Write-Host "Hours: $($Uptime.Hours)"

Write-Host "`n===== REPORT COMPLETE =====" -ForegroundColor Green