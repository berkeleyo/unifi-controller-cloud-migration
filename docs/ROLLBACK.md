# Rollback (Redacted)

## Primary rollback lever
**DNS revert** for `unifi-controller.example.com`.

## Procedure
1. Repoint DNS to previous controller endpoint (placeholder `198.51.100.20`)
2. Validate admin UI on legacy controller
3. Monitor device recovery trend
4. Preserve logs and export backups for analysis

## Validation
- UI reachable on legacy controller
- Device check-in trend returns to baseline
- No unmanaged exposure left in place (revert temporary rules)
