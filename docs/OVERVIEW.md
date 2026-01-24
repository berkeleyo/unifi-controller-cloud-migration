# Overview (Redacted)

## Objective
Migrate the UniFi Network Application from a **legacy VPS provider** to a **cloud VM** baseline (Ubuntu 22.04 LTS), using **DNS cutover** to preserve device continuity, and uplift security controls for admin access.

## Success criteria
- Restore validated on target before cutover
- Devices inform via hostname
- DNS cutover completes with controlled rollback path
- Management plane restricted and identity-backed access available
- SSH host key fingerprints captured for audit evidence

## Scope
- Controller migration (backup/restore)
- DNS cutover and rollback
- Port exposure model (admin vs device)
- Optional Entra App Proxy path for admin access
- Audit controls for SSH host keys / PuTTY fingerprints

## Out of scope
- Multi-region active/active controller design
- Full SD-WAN / routing redesign
