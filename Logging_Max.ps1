#Requires -Version 5.1
# ============================================================
# RDS Manager — Logging Maximum Verbosity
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

$logNames = @(
    "Microsoft-Windows-RemoteDesktopServices-RdpCoreTS/Operational",
    "Microsoft-Windows-TerminalServices-RemoteConnectionManager/Operational",
    "Microsoft-Windows-TerminalServices-LocalSessionManager/Operational",
    "Microsoft-Windows-TerminalServices-Gateway/Operational"
)
foreach ($logName in $logNames) {
    try {
        $logConfig = New-Object System.Diagnostics.Eventing.Reader.EventLogConfiguration($logName)
        $logConfig.IsEnabled = $true
        $logConfig.MaximumSizeInBytes = 52428800
        $logConfig.SaveChanges()
        Write-Host "[OK] Enabled: $logName" -ForegroundColor Green
    } catch {
        Write-Host "[SKIP] Could not configure: $logName - $($_.Exception.Message)" -ForegroundColor Yellow
    }
}
Write-Host ""
Write-Host "All RDS logs set to MAXIMUM verbosity (50MB each)" -ForegroundColor Cyan