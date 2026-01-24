# RUNBOOK — UniFi Controller Cloud Migration (Redacted)

> Scope: operate a UniFi Network Application hosted on a cloud VM, including migration from legacy VPS, DNS cutover, validation, rollback, and audit controls.

---

## 0) Baseline and assumptions
- **OS baseline:** Ubuntu 22.04 LTS
- **Controller:** UniFi Network Application (pinned to an approved version)
- **Admin access:** Prefer private access (VPN). Optional Entra App Proxy for secure external admin access.
- **Device access:** `8080/tcp` inform and `3478/udp` STUN exposed only as required.
- **Audit:** SSH host key fingerprints are captured and referenced in an evidence store (not committed to git).

---

## 1) Routine health checks (cloud VM)
### 1.1 OS and service status
```bash
lsb_release -a || cat /etc/os-release
uname -a
sudo systemctl status unifi --no-pager
sudo ss -lntup | egrep ':(8443|8080)\b' || true
sudo ss -lnup  | egrep ':(3478)\b' || true
```

### 1.2 Application access
- Private path: `https://unifi-controller.example.com:8443` (via VPN / allowlist)
- External path (if used): Entra App Proxy external URL (pre-auth)

### 1.3 Device continuity checks
- Confirm devices are informing to **hostname** (not raw IP)
- Check online/offline trend after changes (expect gradual reconciliation)

---

## 2) Backup and restore
### 2.1 Backup policy
- Daily controller backup configured in UniFi
- Weekly off-host export to approved secure storage

### 2.2 Export backup (operator)
- Export backup from UniFi UI (System / Backups)
- Record:
  - Controller version
  - Backup timestamp (UTC)

### 2.3 Restore on target controller
- Import backup into target controller
- Validate:
  - Sites and devices present
  - WLANs and networks present
  - Admin roles/groups as expected

---

## 3) Migration from legacy VPS → cloud VM
### 3.1 Legacy risks addressed (summary)
- Management plane exposure reduced
- Identity-backed admin access introduced
- Auditability improved via SSH host key fingerprint evidence

### 3.2 Steps
1. **Pre-stage target** (build VM + networking + dependencies + pin)
2. Export latest backup from legacy controller
3. Restore on target controller
4. Validate target privately (no DNS changes yet)
5. Capture SSH host key fingerprints (audit)
6. Execute DNS cutover
7. Post-cutover validation and closeout

---

## 4) DNS cutover
### 4.1 Pre-cutover validation
Run:
- `scripts/health/Invoke-UniFiHealthCheck.ps1 -Hostname unifi-controller.example.com`

Expected:
- `8443/tcp` reachable from admin network
- `8080/tcp` reachable for device inform

### 4.2 Execute DNS update
- Update `unifi-controller.example.com` to the new public endpoint (placeholder `203.0.113.10`)
- Keep TTL low during the window (e.g., 60–300s) if feasible

Use the planning helper:
- `scripts/cutover/Invoke-DnsCutover.ps1`

### 4.3 Post-cutover validation
- Admin UI reachable
- Devices begin checking in (allow for device refresh intervals)
- Export a fresh backup from the new controller after stabilization

---

## 5) Entra ID Application Proxy operations (optional)
- External URL (example): `https://unifi-admin.example.com`
- Internal URL: `https://unifi-controller.example.com:8443`
- Pre-auth: Entra ID
- Conditional Access:
  - Require MFA
  - Restrict to admin group
  - Add trusted locations / compliant devices as required
- Keep URL translation **disabled** unless a specific validated need exists

Config example:
- `scripts/app-proxy/app-proxy-config.example.json`

---

## 6) SSH host key / PuTTY fingerprint audit controls
### 6.1 Why this matters
Legacy operations often accept first-connect fingerprints ad-hoc. This creates a gap:
- increased MITM risk during first connect
- no evidence trail for privileged access validation

### 6.2 Capture on server (authoritative)
```bash
sudo ssh-keygen -l -f /etc/ssh/ssh_host_ed25519_key.pub || true
sudo ssh-keygen -l -f /etc/ssh/ssh_host_rsa_key.pub || true
```

### 6.3 Capture from workstation (repeatable)
Run:
- `scripts/audit/Get-SshHostKeyFingerprint.ps1 -Hostname unifi-controller.example.com -Port 22`

Store outputs in your evidence store (ticket/evidence system), not in git.

---

## 7) Rollback
### 7.1 Rollback trigger examples
- Controller UI is unavailable
- Device adoption fails broadly
- Security control regression (unexpected exposure)

### 7.2 DNS rollback procedure
1. Repoint DNS back to previous endpoint (placeholder `198.51.100.20`)
2. Validate admin UI on previous controller
3. Confirm devices resume check-ins
4. Preserve logs and export backups from both sides for analysis

See: `docs/ROLLBACK.md`

---

## 8) Upgrades and version pinning
- Keep controller pinned to an approved version
- Upgrade only in planned windows after validation
- Always take a backup before change

See: `scripts/install/*`
