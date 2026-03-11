#Requires -Version 5.1
# ============================================================
# RDS Manager — Active Sessions Viewer
# Compatible : PowerShell 5.1 ONLY | Windows Server 2025
# Run as     : Administrator
# PS Version : Verified PS 5.1 — NOT compatible with PS 7.x
# ============================================================
# DISCLAIMER : Run at your own risk. See DISCLAIMER.md.
#              Changes may affect server security posture.
# ============================================================
if ($PSVersionTable.PSVersion.Major -ne 5) {
    Write-Warning "This script requires PowerShell 5.1. Current version: $($PSVersionTable.PSVersion)"
    Write-Warning "Do NOT run this script in PowerShell 7.x or PowerShell Core."
    exit 1
}

Write-Host "=== ACTIVE RDP SESSIONS ===" -ForegroundColor Green
query session
Write-Host ""
Write-Host "=== RECENT SESSION EVENTS (last 30) ===" -ForegroundColor Green
$sessionIds = @(21,23,24,25)
$sessionEvents = Get-WinEvent -LogName "Microsoft-Windows-TerminalServices-LocalSessionManager/Operational" -MaxEvents 30 -ErrorAction SilentlyContinue
if ($sessionEvents) {
    $sessionEvents | Where-Object { $sessionIds -contains $_.Id } |
        Select-Object TimeCreated, Id, @{N='Msg';E={$_.Message.Split([Environment]::NewLine)[0]}} |
        Format-Table -AutoSize
} else {
    Write-Host "No session events found or log not available"
}