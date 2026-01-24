# Cutover Checklist (Redacted)

## Build & pre-stage
- [ ] Target VM built to baseline (Ubuntu 22.04 LTS)
- [ ] UniFi pinned (no unplanned upgrades)
- [ ] Firewall/NSG rules applied (admin restricted; device ports as required)
- [ ] Latest backup exported from legacy controller
- [ ] Backup restored to target controller
- [ ] Target validated privately (UI, core settings, device inventory)

## Audit controls
- [ ] Capture SSH host key fingerprints (server-side and/or workstation)
- [ ] Record evidence reference (ticket/evidence store id)

## DNS cutover
- [ ] Set TTL low (if feasible)
- [ ] Update `unifi-controller.example.com` to target endpoint (placeholder `203.0.113.10`)
- [ ] Record timestamp (UTC)

## Post-cutover
- [ ] Confirm admin UI access
- [ ] Monitor device check-ins (trend-based)
- [ ] Export fresh post-cutover backup
- [ ] Remove temporary access rules and close change
