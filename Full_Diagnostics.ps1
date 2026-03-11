#Requires -Version 5.1
# ============================================================
# RDS Manager — Full RDS Diagnostics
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

Write-Host "=== RDS FULL DIAGNOSTICS ===" -ForegroundColor Cyan
Write-Host ""

Write-Host "--- NLA Status ---" -ForegroundColor White
$rdpKey = "HKLM:\SYSTEM\CurrentControlSet\Control\Terminal Server\WinStations\RDP-Tcp"
$nla = (Get-ItemProperty -Path $rdpKey -Name "UserAuthentication" -ErrorAction SilentlyContinue).UserAuthentication
Write-Host "UserAuthentication (NLA): $nla  (0=Disabled, 1=Enabled)"

Write-Host ""
Write-Host "--- Security Layer ---" -ForegroundColor White
$secLayer = (Get-ItemProperty -Path $rdpKey -Name "SecurityLayer" -ErrorAction SilentlyContinue).SecurityLayer
Write-Host "SecurityLayer: $secLayer  (0=RDP Classic, 1=Negotiate, 2=SSL)"

Write-Host ""
Write-Host "--- CredSSP Policy ---" -ForegroundColor White
$credSSPPath = "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System\CredSSP\Parameters"
try {
    $cs = (Get-ItemProperty -Path $credSSPPath -Name "AllowEncryptionOracle" -ErrorAction Stop).AllowEncryptionOracle
    Write-Host "AllowEncryptionOracle: $cs  (0=Force Updated, 1=Mitigated, 2=Vulnerable)"
} catch {
    Write-Host "CredSSP registry key not set (OS default applies = 0 Force Updated)"
}

Write-Host ""
Write-Host "--- RDP Port ---" -ForegroundColor White
$port = (Get-ItemProperty -Path $rdpKey -Name "PortNumber" -ErrorAction SilentlyContinue).PortNumber
Write-Host "RDP Port: $port"

Write-Host ""
Write-Host "--- TLS 1.0 Status ---" -ForegroundColor White
$tls10Path = "HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.0\Server"
try {
    $tls = (Get-ItemProperty -Path $tls10Path -Name "Enabled" -ErrorAction Stop).Enabled
    Write-Host "TLS 1.0 Server Enabled registry value: $tls"
} catch {
    Write-Host "TLS 1.0 Server key not present (OS default applies)"
}

Write-Host ""
Write-Host "--- RDS Services ---" -ForegroundColor White
$serviceNames = @("TermService","SessionEnv","UmRdpService","RpcSs","TScPubRPC","TSGateway")
foreach ($svcName in $serviceNames) {
    try {
        $svc = Get-Service -Name $svcName -ErrorAction Stop
        $colour = if ($svc.Status -eq "Running") { "Green" } else { "Red" }
        Write-Host "$($svc.Name): $($svc.Status)" -ForegroundColor $colour
    } catch {
        Write-Host "$svcName : Not found" -ForegroundColor Yellow
    }
}

Write-Host ""
Write-Host "--- Active RDP Sessions ---" -ForegroundColor White
query session 2>&1

Write-Host ""
Write-Host "--- Recent Auth Failures (last 20, past 1 hour) ---" -ForegroundColor White
$authFails = Get-WinEvent -LogName Security -FilterXPath "*[System[EventID=4625]][System[TimeCreated[timediff(@SystemTime) <= 3600000]]]" -MaxEvents 20 -ErrorAction SilentlyContinue
if ($authFails) {
    $authFails | Select-Object TimeCreated,
        @{N='User';E={$_.Properties[5].Value}},
        @{N='LogonType';E={$_.Properties[10].Value}},
        @{N='IP';E={$_.Properties[19].Value}} |
        Format-Table -AutoSize
} else {
    Write-Host "No auth failures found in last hour"
}

Write-Host ""
Write-Host "--- Gateway Event Log (last 10 entries) ---" -ForegroundColor White
$gwEvents = Get-WinEvent -LogName "Microsoft-Windows-TerminalServices-Gateway/Operational" -MaxEvents 10 -ErrorAction SilentlyContinue
if ($gwEvents) {
    $gwEvents | Select-Object TimeCreated, Id, @{N='Level';E={$_.LevelDisplayName}}, @{N='Message';E={$_.Message.Split([Environment]::NewLine)[0]}} | Format-Table -AutoSize
} else {
    Write-Host "Gateway log empty or not available"
}

Write-Host ""
Write-Host "=== END DIAGNOSTICS ===" -ForegroundColor Cyan