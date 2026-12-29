# ==========================================
# WINDOWS IT SUPPORT TOOLKIT
# Diagnostic Report
# ==========================================

$ReportDate = Get-Date -Format "yyyy-MM-dd_HH-mm-ss"
$ComputerName = $env:COMPUTERNAME
$UserName = $env:USERNAME

$ReportPath = Join-Path $PSScriptRoot "..\reports\DiagnosticReport_$ReportDate.txt"

$ReportContent = @"
==========================================
       WINDOWS IT SUPPORT TOOLKIT
             DIAGNOSTIC REPORT
==========================================

Generated: $(Get-Date)
Computer Name: $ComputerName
Username: $UserName

"@

# Collect system information

$OS = Get-CimInstance Win32_OperatingSystem
$CPU = Get-CimInstance Win32_Processor
$Computer = Get-CimInstance Win32_ComputerSystem

$SystemInfo = @"

SYSTEM INFORMATION
------------------------------------------

Operating System: $($OS.Caption)
Windows Version: $($OS.Version)
Processor: $($CPU.Name)
Installed RAM: $([math]::Round($Computer.TotalPhysicalMemory / 1GB, 2)) GB

"@

$ReportContent += $SystemInfo

# Collect performance information

$OS = Get-CimInstance Win32_OperatingSystem
$CPUUsage = (Get-CimInstance Win32_Processor | Measure-Object -Property LoadPercentage -Average).Average

$TotalMemory = [math]::Round($OS.TotalVisibleMemorySize / 1MB, 2)
$FreeMemory = [math]::Round($OS.FreePhysicalMemory / 1MB, 2)
$UsedMemory = [math]::Round($TotalMemory - $FreeMemory, 2)

$MemoryUsage = [math]::Round(($UsedMemory / $TotalMemory) * 100, 2)

if ($MemoryUsage -ge 90) {
    $MemoryStatus = "HIGH"
}
elseif ($MemoryUsage -ge 75) {
    $MemoryStatus = "ELEVATED"
}
else {
    $MemoryStatus = "NORMAL"
}


$PerformanceInfo = @"

PERFORMANCE INFORMATION
------------------------------------------

CPU Usage: $CPUUsage%
Total Memory: $TotalMemory GB
Used Memory: $UsedMemory GB
Free Memory: $FreeMemory GB
Memory Usage: $MemoryUsage%
Memory Status: $MemoryStatus

"@

$ReportContent += $PerformanceInfo

# Save diagnostic report

$ReportContent | Out-File -FilePath $ReportPath -Encoding utf8

Write-Host ""
Write-Host "Diagnostic report generated successfully!" -ForegroundColor Green
Write-Host "Saved to: $ReportPath" -ForegroundColor Cyan