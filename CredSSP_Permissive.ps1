#Requires -Version 5.1
# ============================================================
# RDS Manager — CredSSP Permissive Mode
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

$credSSPPath = "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System\CredSSP\Parameters"
if (-not (Test-Path $credSSPPath)) {
    New-Item -Path $credSSPPath -Force | Out-Null
}
Set-ItemProperty -Path $credSSPPath -Name "AllowEncryptionOracle" -Value 2 -Type DWord
Write-Host "CredSSP AllowEncryptionOracle set to 2 (Vulnerable) - allows legacy clients" -ForegroundColor Yellow
Write-Host "WARNING: Only use this behind an RD Gateway - never with raw RDP exposed to internet" -ForegroundColor Red