# UniFi Controller Cloud Migration (Redacted)

This repository documents a migration pattern for moving a self-hosted UniFi controller from legacy hosting to a cloud VM with controlled DNS cutover, rollback planning, and access hardening.

All values are intentionally redacted. No tenant identifiers, real hostnames, real IPs, credentials, or customer data are included.

## What is implemented

- migration runbook with staged cutover and rollback procedures
- architecture and security documentation for VPN-based administration and optional Entra App Proxy
- PowerShell helper scripts for:
  - DNS cutover planning output
  - controller reachability checks
  - SSH host key fingerprint evidence capture
  - NSG rule template generation

## Boundaries

- scripts are operational templates and verification helpers
- DNS provider mutations are not executed automatically
- no live infrastructure changes are performed by this repository without explicit operator action

## Validation

PowerShell syntax validation:

```powershell
Get-ChildItem ./scripts -Recurse -Filter *.ps1 |
  ForEach-Object {
    $errs = $null
    [void][System.Management.Automation.Language.Parser]::ParseFile($_.FullName, [ref]$null, [ref]$errs)
    if ($errs) { throw "Parse failure in $($_.FullName): $($errs[0].Message)" }
  }
```

Recommended operational references:

- RUNBOOK.md
- docs/OVERVIEW.md
- docs/ARCHITECTURE.md
- docs/CUTOVER_CHECKLIST.md
- docs/ROLLBACK.md
- docs/SECURITY.md
- docs/AUDIT.md

## Redaction policy

Public examples use documentation-only values such as example domains and RFC 5737 IP ranges.
