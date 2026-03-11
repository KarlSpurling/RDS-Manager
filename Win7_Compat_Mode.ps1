#Requires -Version 5.1
# ============================================================
# RDS Manager — Win7 Compatibility Mode — ALL SETTINGS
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

Write-Host "=== APPLYING WIN7 COMPATIBILITY MODE ===" -ForegroundColor Yellow
Write-Host "This applies ALL legacy compatibility settings in sequence." -ForegroundColor Yellow
Write-Host ""

$rdpKey = "HKLM:\SYSTEM\CurrentControlSet\Control\Terminal Server\WinStations\RDP-Tcp"

# 1. Disable NLA
Set-ItemProperty -Path $rdpKey -Name "UserAuthentication" -Value 0
Write-Host "[OK] NLA Disabled (UserAuthentication=0)" -ForegroundColor Green

# 2. Set RDP Classic security layer
Set-ItemProperty -Path $rdpKey -Name "SecurityLayer" -Value 0
Write-Host "[OK] Security Layer set to RDP Classic (SecurityLayer=0)" -ForegroundColor Green

# 3. CredSSP permissive
$credSSPPath = "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System\CredSSP\Parameters"
if (-not (Test-Path $credSSPPath)) {
    New-Item -Path $credSSPPath -Force | Out-Null
}
Set-ItemProperty -Path $credSSPPath -Name "AllowEncryptionOracle" -Value 2 -Type DWord
Write-Host "[OK] CredSSP set to Vulnerable (AllowEncryptionOracle=2)" -ForegroundColor Green

# 4. Enable TLS 1.0 Server
$tls10Server = "HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.0\Server"
if (-not (Test-Path $tls10Server)) { New-Item -Path $tls10Server -Force | Out-Null }
Set-ItemProperty -Path $tls10Server -Name "Enabled" -Value 1 -Type DWord
Set-ItemProperty -Path $tls10Server -Name "DisabledByDefault" -Value 0 -Type DWord
Write-Host "[OK] TLS 1.0 Server enabled" -ForegroundColor Green

# 5. Enable TLS 1.0 Client (for loopback Gateway to SessionHost connection)
$tls10Client = "HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.0\Client"
if (-not (Test-Path $tls10Client)) { New-Item -Path $tls10Client -Force | Out-Null }
Set-ItemProperty -Path $tls10Client -Name "Enabled" -Value 1 -Type DWord
Set-ItemProperty -Path $tls10Client -Name "DisabledByDefault" -Value 0 -Type DWord
Write-Host "[OK] TLS 1.0 Client enabled (for internal Gateway loopback)" -ForegroundColor Green

# 6. Restart TermService
Restart-Service -Name TermService -Force
Write-Host "[OK] TermService restarted" -ForegroundColor Green

Write-Host ""
Write-Host "================================================" -ForegroundColor Cyan
Write-Host "  WIN7 COMPATIBILITY MODE ACTIVE" -ForegroundColor Green
Write-Host "  A full server REBOOT is recommended to ensure" -ForegroundColor Yellow
Write-Host "  all SCHANNEL/TLS changes take effect." -ForegroundColor Yellow
Write-Host "================================================" -ForegroundColor Cyan