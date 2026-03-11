#Requires -Version 5.1
# ============================================================
# RDS Manager — Enable TLS 1.0 and 1.1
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

# TLS 1.0 Server
$tls10Path = "HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.0\Server"
if (-not (Test-Path $tls10Path)) { New-Item -Path $tls10Path -Force | Out-Null }
Set-ItemProperty -Path $tls10Path -Name "Enabled" -Value 1 -Type DWord
Set-ItemProperty -Path $tls10Path -Name "DisabledByDefault" -Value 0 -Type DWord
Write-Host "[OK] TLS 1.0 Server enabled" -ForegroundColor Green

# TLS 1.0 Client (needed for loopback Gateway connections)
$tls10ClientPath = "HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.0\Client"
if (-not (Test-Path $tls10ClientPath)) { New-Item -Path $tls10ClientPath -Force | Out-Null }
Set-ItemProperty -Path $tls10ClientPath -Name "Enabled" -Value 1 -Type DWord
Set-ItemProperty -Path $tls10ClientPath -Name "DisabledByDefault" -Value 0 -Type DWord
Write-Host "[OK] TLS 1.0 Client enabled" -ForegroundColor Green

# TLS 1.1 Server
$tls11Path = "HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.1\Server"
if (-not (Test-Path $tls11Path)) { New-Item -Path $tls11Path -Force | Out-Null }
Set-ItemProperty -Path $tls11Path -Name "Enabled" -Value 1 -Type DWord
Set-ItemProperty -Path $tls11Path -Name "DisabledByDefault" -Value 0 -Type DWord
Write-Host "[OK] TLS 1.1 Server enabled" -ForegroundColor Green

Write-Host ""
Write-Host "TLS 1.0 and 1.1 enabled. A reboot is recommended for SCHANNEL changes to take full effect." -ForegroundColor Yellow