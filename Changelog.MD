# CHANGELOG

All notable changes to RDS Manager are documented in this file.
Format follows [Keep a Changelog](https://keepachangelog.com/en/1.0.0/).

---

## [1.0.0] — 2026-03-11

### Added
- Initial public release
- PowerShell 5.1-compatible script library (11 scripts)
- Full RDS Diagnostics script (NLA, TLS, CredSSP, services, sessions, auth failures)
- Win7 Compatibility Mode — one-command legacy client enablement
- NLA enable/disable scripts
- TLS 1.0 / 1.1 re-enablement for legacy HTTPS/Gateway connections
- CredSSP permissive mode script
- RDP Classic Security Layer script
- Active Sessions viewer
- Auth Failures viewer (last 2 hours, Security log + Gateway log)
- Logging MAX / Standard toggle scripts
- AI Log Analyser — paste diagnostic output, get root cause analysis via Claude API
- RDS Assistant chatbot — context-aware chat pre-loaded with your server configuration
- React/JSX single-file web application interface
- MIT License
- DISCLAIMER with full liability waiver
- README with quickstart, prerequisites, and security guidance
- CONTRIBUTING guidelines
- SECURITY policy

### Technical Notes
- All PowerShell scripts target PS 5.1 only — not compatible with PS 7.x
- Tested against Windows Server 2025 with RDS role (all-in-one Gateway + Session Host)
- Scripts use `#Requires -Version 5.1` and version guard at top of each script
- `Where-Object { $_.Id -in @(...) }` syntax used instead of `-in` with pipeline for PS 5.1 compatibility
- `[Environment]::NewLine` used in place of `` `n `` for string splitting in PS 5.1