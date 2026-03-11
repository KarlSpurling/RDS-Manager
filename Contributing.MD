# Contributing to RDS Manager

Thank you for considering a contribution! This is a practical sysadmin tool —
contributions that improve reliability, compatibility, or coverage are very welcome.

---

## Ground Rules

1. **PowerShell 5.1 only.** No PS 7 syntax, no `?? ` null-coalescing, no ternary operators,
   no `ForEach-Object -Parallel`. If it doesn't run clean on PS 5.1, it won't be merged.

2. **Test on Windows Server 2025** before submitting. State your test environment in the PR.

3. **No breaking changes to existing script behaviour** without a major version bump and
   discussion in an issue first.

4. **Security-impacting changes** (anything that reduces the security surface) must include
   explicit warnings in the script comments and in the PR description.

---

## How to Contribute

### Reporting Bugs
Open an issue with:
- Your Windows Server version and build number
- PowerShell version (`$PSVersionTable`)
- The script that failed
- Full error output
- What you expected to happen

### Suggesting Scripts
Open an issue tagged `script-request` describing:
- What the script should do
- Which RDS component it targets
- Whether it makes any security trade-offs

### Pull Requests
1. Fork the repository
2. Create a feature branch: `git checkout -b feature/my-script-name`
3. Add your script to `PS_SCRIPTS` in `RDS-Manager.jsx` and the `MENU` array
4. Include the PS 5.1 compatibility header (see below)
5. Update `CHANGELOG.md` under `[Unreleased]`
6. Open a PR with a clear description

---

## PowerShell 5.1 Compatibility Header

Every script must start with this block:

```powershell
#Requires -Version 5.1
# ============================================================
# RDS Manager — [Script Name]
# Compatible: PowerShell 5.1 | Windows Server 2025
# Run as:     Administrator
# ============================================================
# DISCLAIMER: See DISCLAIMER.md. Run at your own risk.
# ============================================================
```

---

## PS 5.1 Compatibility Checklist

Before submitting a script, verify:

- [ ] No `??` null-coalescing operator (PS 7+ only)
- [ ] No ternary `? :` operator (PS 7+ only)
- [ ] No `ForEach-Object -Parallel` (PS 7+ only)
- [ ] `-in` operator used correctly (supported in PS 5.1 but avoid in filter chains — use `Where-Object { $_ -eq ... }`)
- [ ] No `&&` or `||` pipeline chain operators (PS 7+ only)
- [ ] String splitting uses `[Environment]::NewLine` or `.Split()` not `` `n `` where possible
- [ ] `Get-WinEvent` with `-ErrorAction SilentlyContinue` for logs that may not exist
- [ ] All registry paths use double-escaped backslashes in here-strings

---

## Code of Conduct

Be respectful. This is a tool built by sysadmins for sysadmins. Critique the code,
not the person. Pull requests that solve real problems are always welcome regardless
of contributor experience level.