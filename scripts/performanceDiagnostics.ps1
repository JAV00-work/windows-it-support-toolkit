# ==========================================
# CPU Performance Check
# ==========================================

$Processor = Get-CimInstance Win32_Processor

$CPUUsage = $Processor.LoadPercentage

Write-Host "`n===== CPU PERFORMANCE =====" -ForegroundColor Cyan
Write-Host "CPU Usage: $CPUUsage%"

if ($CPUUsage -ge 90) {
    Write-Host "WARNING: High CPU usage detected!" -ForegroundColor Red
}
elseif ($CPUUsage -ge 75) {
    Write-Host "NOTICE: CPU usage is elevated." -ForegroundColor Yellow
}
else {
    Write-Host "CPU usage is within the configured threshold." -ForegroundColor Green
}
# ==========================================
# MEMORY PERFORMANCE CHECK
# ==========================================

$Memory = Get-CimInstance Win32_OperatingSystem

$TotalMemory = $Memory.TotalVisibleMemorySize
$FreeMemory = $Memory.FreePhysicalMemory

# Convert memory values from KB to GB
$TotalMemoryGB = [math]::Round($TotalMemory / 1MB, 2)
$FreeMemoryGB = [math]::Round($FreeMemory / 1MB, 2)
$UsedMemoryGB = [math]::Round(($TotalMemory - $FreeMemory) / 1MB, 2)

# Calculate memory usage percentage
$UsedPercentage = [math]::Round(
    (($TotalMemory - $FreeMemory) / $TotalMemory) * 100, 2
)

Write-Host "`n===== MEMORY PERFORMANCE =====" -ForegroundColor Cyan

Write-Host "Memory Usage: $UsedPercentage%"
Write-Host "Total RAM: $TotalMemoryGB GB"
Write-Host "Used RAM: $UsedMemoryGB GB"
Write-Host "Available RAM: $FreeMemoryGB GB"

if ($UsedPercentage -ge 90) {
    Write-Host "WARNING: High memory usage detected!" -ForegroundColor Red
}
elseif ($UsedPercentage -ge 75) {
    Write-Host "NOTICE: Memory usage is elevated." -ForegroundColor Yellow
}
else {
    Write-Host "Memory usage is within the configured threshold." -ForegroundColor Green
}

# ==========================================
# TOP MEMORY-CONSUMING PROCESSES
# ==========================================

Write-Host "`n===== TOP 10 MEMORY CONSUMERS =====" -ForegroundColor Cyan

$TopProcesses = Get-Process |
    Sort-Object WorkingSet64 -Descending |
    Select-Object -First 10 ProcessName,
    @{Name="MemoryMB";Expression={
        [math]::Round($_.WorkingSet64 / 1MB, 2)
    }},
    Id

$TopProcesses | Format-Table -AutoSize
# ==========================================
# TOP 10 CPU-CONSUMING PROCESSES
# ==========================================

Write-Host "`n===== TOP 10 CPU CONSUMERS =====" -ForegroundColor Cyan

# Capture initial CPU times
$InitialProcesses = Get-Process

# Wait for sampling interval
$SampleInterval = 5
Start-Sleep -Seconds $SampleInterval

# Capture CPU times again
$FinalProcesses = Get-Process

# Calculate CPU usage during sampling
$CPUResults = foreach ($Process in $FinalProcesses) {

    $PreviousProcess = $InitialProcesses |
        Where-Object { $_.Id -eq $Process.Id }

    if ($PreviousProcess -and $null -ne $Process.CPU) {

        $CPUTimeDifference = $Process.CPU - $PreviousProcess.CPU

        $CPUPercentage = ($CPUTimeDifference / $SampleInterval) /
            [Environment]::ProcessorCount * 100

        if ($CPUPercentage -gt 0) {

            [PSCustomObject]@{
                ProcessName = $Process.ProcessName
                CPUPercent  = [math]::Round($CPUPercentage, 2)
                Id          = $Process.Id
            }
        }
    }
}

# Display highest CPU-consuming processes
if ($CPUResults) {
    $CPUResults |
        Sort-Object CPUPercent -Descending |
        Select-Object -First 10 |
        Format-Table -AutoSize
}
else {
    Write-Host "No measurable CPU activity detected during sampling." -ForegroundColor Yellow
}