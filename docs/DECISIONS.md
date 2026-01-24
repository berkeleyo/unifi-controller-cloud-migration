# Decisions (ADR-style summary) — Redacted

## ADR-001 — DNS cutover as the primary migration lever
**Decision:** Use hostname-based inform and switch DNS during cutover.  
**Why:** Enables rollback by DNS revert, reduces per-device reconfiguration, and supports pre-staging.  
**Tradeoffs:** Requires DNS governance and careful TTL management.

## ADR-002 — Version pinning for UniFi Network Application
**Decision:** Pin controller to an approved version.  
**Why:** Prevents unexpected upgrades that can break adoption or admin access patterns.  
**Tradeoffs:** Requires planned upgrade windows and compatibility validation.

## ADR-003 — Entra App Proxy for admin UI (optional)
**Decision:** Publish admin UI with Entra pre-auth + MFA/CA.  
**Why:** Strong identity controls without exposing management plane broadly.  
**Tradeoffs:** Adds connector dependency and requires careful URL translation settings.

## ADR-004 — SSH host key fingerprint evidence
**Decision:** Capture and reference SSH host key fingerprints as evidence.  
**Why:** Improves auditability and reduces MITM risk at first connect.  
**Tradeoffs:** Requires operator process and evidence storage.
