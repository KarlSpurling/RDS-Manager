#Requires -Version 5.1
# ============================================================
# RDS Manager — Auth Failures Viewer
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

Write-Host "=== AUTH FAILURES — LAST 2 HOURS ===" -ForegroundColor Red
$failEvents = Get-WinEvent -LogName Security -FilterXPath "*[System[EventID=4625]][System[TimeCreated[timediff(@SystemTime) <= 7200000]]]" -MaxEvents 50 -ErrorAction SilentlyContinue
if ($failEvents) {
    $failEvents | Select-Object TimeCreated,
        @{N='Account';E={$_.Properties[5].Value}},
        @{N='Domain';E={$_.Properties[6].Value}},
        @{N='LogonType';E={$_.Properties[10].Value}},
        @{N='SourceIP';E={$_.Properties[19].Value}},
        @{N='Process';E={$_.Properties[18].Value}} |
        Format-Table -AutoSize
} else {
    Write-Host "No auth failures in last 2 hours"
}

Write-Host ""
Write-Host "=== GATEWAY ERRORS AND WARNINGS ===" -ForegroundColor Yellow
$gwErrors = Get-WinEvent -LogName "Microsoft-Windows-TerminalServices-Gateway/Operational" -MaxEvents 20 -ErrorAction SilentlyContinue
if ($gwErrors) {
    $gwErrors | Where-Object { $_.LevelDisplayName -eq "Error" -or $_.LevelDisplayName -eq "Warning" } |
        Select-Object TimeCreated, Id, LevelDisplayName, @{N='Msg';E={$_.Message.Split([Environment]::NewLine)[0]}} |
        Format-Table -AutoSize
} else {
    Write-Host "No gateway errors or warnings found"
}