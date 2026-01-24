# Architecture (Redacted)

## Baseline
- OS: Ubuntu 22.04 LTS
- UniFi Network Application: pinned to approved release
- Dependencies: Java + MongoDB versions aligned to UniFi release (validate vendor compatibility)

## Components
- Legacy controller (legacy VPS provider)
- Target controller (cloud VM in a VNet)
- NSG/firewall rules (least privilege)
- VPN/private access for admins (preferred)
- Entra ID Application Proxy (optional external admin access)

## Ports
| Port | Protocol | Purpose | Exposure |
|---:|---|---|---|
| 8443 | TCP | Admin UI/API | Restricted (VPN / allowlist) |
| 22 | TCP | SSH | Restricted (VPN / allowlist) |
| 8080 | TCP | Device inform | Open as required |
| 3478 | UDP | STUN | Open as required |

## Data flows
1. Legacy controller backup exported and imported to target.
2. Devices inform to hostname (`unifi-controller.example.com`) — DNS becomes the cutover mechanism.
3. Admin access:
   - private via VPN, and/or
   - external via Entra App Proxy with pre-auth + MFA/CA.

## Mermaid diagram (GitHub compatible)
See README diagram (same model).
