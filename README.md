# UniFi Controller Cloud Migration (Redacted) ☁️🛡️

![Redacted / No Secrets](https://img.shields.io/badge/Redacted-No%20secrets%20or%20identifiers-brightgreen)
![Docs](https://img.shields.io/badge/Docs-Runbooks%20%2B%20Architecture-blue)
![Security](https://img.shields.io/badge/Security-Entra%20App%20Proxy%20%2B%20MFA%20%2B%20CA-purple)
![Ops](https://img.shields.io/badge/Ops-Backups%20%2B%20Rollback%20%2B%20Audit-orange)

## Redaction statement ✅
This repository is **intentionally redacted** and confirms:
- **No secrets** (no keys, tokens, passwords, certificates)
- **No tenant / organisation identifiers**
- **No real IPs, hostnames, domains, UPNs, subscription IDs, or resource IDs**
- All examples use neutral placeholders (e.g. `203.0.113.0/24`, `unifi-controller.example.com`, `example.com`)

---

## What this project is 📌
This repo documents a real-world migration of a self-hosted **UniFi Network Application (Controller)** from a **legacy VPS provider** to a **cloud VM** baseline (**Ubuntu 22.04 LTS**), using a **DNS-based cutover** to preserve device continuity.

It also documents a security uplift:
- Identity-backed admin access via **Entra ID Application Proxy** (pre-auth)
- **MFA + Conditional Access** for the admin surface
- Reduced management exposure (restrict `22/8443`)
- Operational controls for **SSH host key verification / PuTTY fingerprint evidence** to support auditability

---

## Lifecycle ♻️
| Plan | Build | Test | Deploy | Operate | Improve |
|---|---|---|---|---|---|
| Target design + risk assessment | VM + network + dependencies + pin | Restore + validate privately | DNS cutover | Runbook-driven ops | Reduce exposure + automate controls |

---

## Architecture at-a-glance 🗺️

```mermaid
flowchart LR
  subgraph Legacy["Legacy Hosting"]
    VPS["Legacy VPS - UniFi Controller"]
  end

  subgraph Sites["Customer Sites"]
    APs["UniFi APs / Switches / Gateways"]
  end

  subgraph Public["Public Internet"]
    DNS["Public DNS - unifi-controller.example.com"]
  end

  subgraph Cloud["Cloud VNet"]
    VPN["VPN / Private Access"]
    APX["Entra ID App Proxy Connector"]
    VM["Ubuntu 22.04 LTS VM | UniFi Network pinned | Java | MongoDB"]
  end

  VPS -->|"export backup"| VM
  APs -->|"inform :8080"| DNS
  DNS --> VM

  Admins["Admins"] -->|"MFA + Conditional Access"| APX
  APX -->|"internal :8443"| VM
  Admins -->|"SSH / 8443 via VPN"| VPN --> VM
```

---

## Why the migration was needed 🔍
The legacy VPS setup was functional, but it carried operational and security risks that become painful at scale:

### Security gaps (legacy)
- **Management plane exposed** with limited conditional access options
- Reliance on static allowlists without strong identity controls
- **No structured SSH host key / fingerprint evidence** captured for audit (PuTTY first-connect prompts accepted ad-hoc)
- Inconsistent hardening posture (drift over time)

### Operational gaps (legacy)
- Infrastructure lifecycle risk (provider constraints, scaling limits, patching consistency)
- Harder to integrate with enterprise identity and access workflows
- Less repeatable rollback controls (DNS + validated target controller simplifies rollback)

This migration introduces **repeatable controls**, improves the access model, and tightens auditability.

---

## Repository contents 📁
- `README.md` — overview + architecture diagram
- `RUNBOOK.md` — operational guide (backup/restore/cutover/rollback/audit)
- `docs/` — concise design docs and checklists
- `scripts/` — realistic placeholder scripts (PowerShell-first)
- `.gitignore` — cross-platform engineering defaults

---

## Start here 🧭
- `docs/OVERVIEW.md`
- `docs/ARCHITECTURE.md`
- `docs/CUTOVER_CHECKLIST.md`
- `docs/SECURITY.md`
- `docs/AUDIT.md`
- `RUNBOOK.md`

---

## License
Template repo content is provided under the included placeholder license. Replace with your preferred license text.
