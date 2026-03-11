# 🖥️ RDS Manager

**Windows Server 2025 · Remote Desktop Services Management Tool**

A PowerShell 5.1 script library + AI-powered web interface for diagnosing,
configuring, and monitoring RDS deployments — with full legacy client support
down to Windows 7.

---

## ⚠️ Disclaimer

> **This tool modifies Windows Server security settings. Read [DISCLAIMER.md](DISCLAIMER.md)
> before use. All scripts are run entirely at your own risk.**
>
> Several scripts intentionally reduce authentication security (NLA, TLS, CredSSP)
> to support legacy clients. Never expose port 3389 directly to the internet.
> Always operate behind an RD Gateway.

---

## What Is This?

RDS Manager is a practical toolkit for sysadmins managing Windows Server 2025
Remote Desktop Services environments, especially those that must support a
wide range of client versions (Windows 7 through Windows 11).

It provides:

- **11 PowerShell 5.1 scripts** covering diagnostics, compatibility fixes, and log management
- **AI Log Analyser** — paste diagnostic output and get root cause analysis
- **RDS Assistant chatbot** — context-aware AI pre-loaded with your server configuration
- **Web UI** — React/JSX single-file application for easy access and script copying

---

## Target Environment

| Component | Value |
|-----------|-------|
| OS | Windows Server 2025 |
| Role | RDS All-in-One (Gateway + Session Host on same server) |
| PowerShell | **5.1 only** — not compatible with PS 7.x |
| Client range | Windows 7 (RDP 7.x) through Windows 11 |
| Access method | RD Gateway (HTTPS/443) — clients never hit raw RDP |
| Admin access | HPE iLO / IPMI console recommended |

---

## Quickstart

### Prerequisites

- Windows Server 2025 with Remote Desktop Services role installed
- PowerShell 5.1 (built-in on Server 2025 — do **not** use PowerShell 7)
- Administrator rights on the server
- Console access (iLO/iDRAC recommended — you may be locked out of RDP)

### Running the Web Interface

Open `RDS-Manager.jsx` as a React application (e.g. via Claude.ai artifacts,
CodeSandbox, or a local Vite/CRA setup). No backend required — all scripts
are copied to clipboard for manual execution.

### Running Scripts Directly

All scripts can be run standalone. Each script file header confirms PS 5.1 compatibility:

```powershell
#Requires -Version 5.1
```

If you attempt to run in PS 7, the `#Requires` directive will throw an error
and the script will not execute.

---

## Scripts

| Script | Purpose | Security Impact |
|--------|---------|----------------|
| **Full Diagnostics** | Complete health check — NLA, TLS, CredSSP, services, sessions, failures | Read-only |
| **Active Sessions** | View live RDP sessions and recent connection events | Read-only |
| **Auth Failures** | Last 2 hours of failed logins + Gateway errors | Read-only |
| **Win7 Compat Mode** | Apply all legacy settings in one go | ⚠️ Reduces security |
| **Disable NLA** | Turn off Network Level Authentication | ⚠️ Reduces security |
| **Enable NLA** | Restore NLA | Increases security |
| **Enable TLS 1.0/1.1** | Re-enable deprecated TLS for Win7 Gateway connections | ⚠️ Reduces security |
| **CredSSP Permissive** | Set AllowEncryptionOracle=2 for old clients | ⚠️ Reduces security |
| **RDP Classic Security** | Set SecurityLayer=0 (RDP, not SSL/Negotiate) | ⚠️ Reduces security |
| **Logging MAX** | Enable all RDS logs at max verbosity and size | Read-only |
| **Logging Standard** | Reduce log sizes back to normal | Read-only |

---

## Architecture Notes

### Why All-in-One Changes the Approach

When Gateway and Session Host are on the same server:
- Clients connect via **HTTPS/443** to the Gateway role
- The Gateway makes an **internal loopback RDP connection** to the Session Host role
- The outer TLS is handled by the Gateway's SSL certificate
- The inner RDP connection is local and already trusted

This means:
- Win7 clients need **the Gateway's SSL cert** to be trusted (check root CA compatibility)
- Win7's HTTPS stack uses **TLS 1.0** — hence why TLS 1.0 must be re-enabled on the server
- The Session Host's NLA/CredSSP settings affect the *inner loopback*, not the outer client connection

### DNS Cutover Strategy

To migrate from Server 2022 to Server 2025 with zero client reconfiguration:
1. Build and configure Server 2025 with identical FQDN and SSL certificate
2. Test connectivity
3. Update internal DNS A record to point FQDN → new server IP
4. Clients automatically connect to new server with no changes

---

## Troubleshooting

### I see Event 4625 (auth failure) but no 4624 (success)
→ NLA/CredSSP pre-authentication is failing before the session is created.
→ Run **Win7 Compat Mode** script, then retest.

### Gateway connects but session fails with credential error
→ Check the loopback: Gateway is connecting to itself as Session Host.
→ Verify `fDenyTSConnections = 0` and RD Gateway RAP allows the server's own name.

### Win7 client gets SSL/certificate error
→ Win7 has an older root certificate store. Let's Encrypt R10/R11 are NOT trusted by Win7.
→ Use a certificate from a CA with roots present in Win7's store (DigiCert, Sectigo, etc.)
→ Or push the root certificate to Win7 clients via GPO.

### Scripts work but changes don't persist after reboot
→ Ensure you're running as local Administrator, not a domain admin without local rights.
→ Registry writes to HKLM require elevation — confirm UAC prompt was accepted.

---

## Event IDs Reference

| Event ID | Log | Meaning |
|----------|-----|---------|
| 4624 | Security | Successful logon |
| 4625 | Security | Failed logon |
| 21 | TerminalServices-LocalSessionManager | Session logon succeeded |
| 23 | TerminalServices-LocalSessionManager | Session logoff |
| 6272 | TerminalServices-Gateway | User authorised by Gateway |
| 6273 | TerminalServices-Gateway | User denied by Gateway |
| 6274 | TerminalServices-Gateway | Policy evaluation |
| 131 | RdpCoreTS | RDP connection accepted |
| 140 | RdpCoreTS | Connection attempt failed |

---

## License

MIT — see [LICENSE](LICENSE)

## Disclaimer

See [DISCLAIMER.md](DISCLAIMER.md) — full liability waiver included.

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md)

## Security

See [SECURITY.md](SECURITY.md)