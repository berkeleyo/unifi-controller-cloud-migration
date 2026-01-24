# Security (Redacted)

## Key risks observed in legacy operations
### 1) Management-plane exposure without strong identity controls
Legacy VPS setups often rely on static allowlists only. This lacks:
- strong identity enforcement (MFA/CA)
- centralized access policy management
- consistent session controls

### 2) Weak audit trail for SSH verification
Without a defined process for SSH host key verification:
- first-connect prompts are accepted ad-hoc
- host key changes are harder to detect
- audit evidence is missing or inconsistent

### 3) Configuration drift over time
Long-lived servers trend toward drift:
- patch cadence varies
- hardening varies
- operational assumptions become tribal knowledge

## Controls introduced
- Restrict `22/8443` to VPN / allowlisted sources
- Optional Entra App Proxy for admin UI with pre-auth + MFA/CA
- SSH host key fingerprints captured and referenced in evidence store
- Version pinning for UniFi to prevent surprise upgrades
- Runbooks for validation and rollback

## Evidence handling
Do not commit evidence outputs to git. Store fingerprints and access evidence in an approved evidence store.
