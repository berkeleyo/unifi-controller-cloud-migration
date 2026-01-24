# Audit & Evidence (SSH Host Keys / PuTTY Fingerprints) — Redacted

## Purpose
Ensure privileged SSH access includes:
- host key verification
- repeatable fingerprint capture
- evidence traceability (stored outside git)

## What to capture
- Target: `unifi-controller.example.com` (placeholder)
- Date/time (UTC)
- Key types: ED25519 (preferred), RSA (if enabled)
- Fingerprint format: SHA256

## Server-side capture (authoritative)
```bash
sudo ssh-keygen -l -f /etc/ssh/ssh_host_ed25519_key.pub
sudo ssh-keygen -l -f /etc/ssh/ssh_host_rsa_key.pub
```

## Workstation capture (repeatable)
Use:
- `scripts/audit/Get-SshHostKeyFingerprint.ps1`

## PuTTY operator guidance
- On first connect, compare PuTTY-displayed fingerprint to the approved fingerprint.
- Only accept if it matches.
- Record an evidence reference (ticket id / evidence id) for the change window.

## Host key rotation
Treat host key rotation as a controlled change:
- update approved fingerprints
- capture evidence reference
- communicate to operators
