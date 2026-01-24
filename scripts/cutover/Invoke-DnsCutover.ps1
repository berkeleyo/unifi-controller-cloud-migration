\
<#
.SYNOPSIS
  DNS cutover planning helper (redacted).

.DESCRIPTION
  This script does not call a DNS provider. It prints the intended change set.
  Replace with automation for your DNS provider (Azure DNS / Route53 / Cloudflare / etc.)

.EXAMPLE
  .\Invoke-DnsCutover.ps1 -RecordName unifi-controller -ZoneName example.com -NewIp 203.0.113.10
#>

[CmdletBinding()]
param(
  [Parameter(Mandatory=$true)]
  [string]$RecordName,

  [Parameter(Mandatory=$true)]
  [string]$ZoneName,

  [Parameter(Mandatory=$true)]
  [string]$NewIp,

  [int]$TtlSeconds = 300
)

$change = [pscustomobject]@{
  Zone        = $ZoneName
  Record      = "$RecordName.$ZoneName"
  Type        = "A"
  NewValue    = $NewIp
  TtlSeconds  = $TtlSeconds
  TimestampUtc= (Get-Date).ToUniversalTime().ToString("s") + "Z"
}

"Planned DNS change (template):"
$change | Format-List
