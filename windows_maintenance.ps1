<#
.SYNOPSIS
    Automated Windows Maintenance and Network Troubleshooting Script.
.DESCRIPTION
    This script safely clears the Windows Temp directory, the user's Temp directory, 
    and flushes the DNS resolver cache to fix common connectivity issues.
#>

Write-Host "Starting Windows Maintenance..." -ForegroundColor Cyan

# 1. Clear Windows System Temp
$systemTemp = "C:\Windows\Temp\*"
Write-Host "Clearing System Temp Files..."
Remove-Item -Path $systemTemp -Recurse -Force -ErrorAction SilentlyContinue

# 2. Clear User Temp
$userTemp = "$env:TEMP\*"
Write-Host "Clearing User Temp Files..."
Remove-Item -Path $userTemp -Recurse -Force -ErrorAction SilentlyContinue

# 3. Flush DNS Cache (Fixes common network issues)
Write-Host "Flushing DNS Cache..."
ipconfig /flushdns

Write-Host "Maintenance Complete! Your system should be running smoother." -ForegroundColor Green
