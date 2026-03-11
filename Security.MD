# Security Policy

## Supported Versions

| Version | Supported |
|---------|-----------|
| 1.0.x   | ✅ Yes    |

---

## Reporting a Vulnerability

If you discover a security issue in RDS Manager — particularly in the scripts
themselves (e.g. a script that could be used maliciously, or one that creates
an unintended security hole beyond its stated purpose) — please open a GitHub
issue tagged `security`.

For sensitive disclosures, describe the issue privately before publishing.

---

## Intentional Security Trade-offs

Several scripts in this project **deliberately reduce the security posture**
of a Windows Server 2025 RDS deployment. This is intentional and necessary
to support legacy clients (Windows 7 and above). These trade-offs are:

| Script | Trade-off | Mitigation Recommended |
|--------|-----------|----------------------|
| Disable NLA | Pre-auth bypass; login prompt shown before auth | Restrict port 3389 at firewall; use RD Gateway |
| Enable TLS 1.0/1.1 | Enables deprecated protocols vulnerable to POODLE/BEAST | Accept only if legacy clients require it |
| CredSSP Permissive | Allows old CredSSP handshake (CVE-2018-0886 mitigations relaxed) | Use only behind RD Gateway, never expose raw RDP to internet |
| RDP Classic Security | Disables SSL/TLS for RDP session encryption | Acceptable only when behind Gateway handling outer TLS |

**These scripts should never be applied to a server with port 3389 directly
exposed to the internet.** Always operate behind:
- An RD Gateway (HTTPS/443) with CAP and RAP policies
- A firewall restricting 3389 to internal/trusted networks only

---

## General Hardening Recommendations

Even when running in legacy compatibility mode, you should:

1. **Keep Windows Server 2025 fully patched** — security updates are separate from protocol settings
2. **Enable Windows Defender** or equivalent AV on the RDS host
3. **Use strong passwords** and enforce lockout policies
4. **Monitor Event ID 4625** (auth failures) regularly — use the Auth Failures script
5. **Restrict RD Gateway CAP policies** to known user groups only
6. **Rotate the RD Gateway SSL certificate** before expiry — expired certs silently break Win7 clients
7. **Log retention** — keep RDS operational logs enabled and regularly archived