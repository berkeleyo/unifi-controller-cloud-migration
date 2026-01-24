\
<#
.SYNOPSIS
  Retrieves SSH host key fingerprints for audit (redacted template).

.DESCRIPTION
  Uses ssh-keyscan to fetch host keys, then ssh-keygen to compute fingerprints.
  Store output in an evidence system (NOT source control).

.REQUIREMENTS
  - OpenSSH client tools (ssh-keyscan, ssh-keygen)

.EXAMPLE
  .\Get-SshHostKeyFingerprint.ps1 -Hostname unifi-controller.example.com -Port 22
#>

[CmdletBinding()]
param(
  [Parameter(Mandatory=$true)]
  [string]$Hostname,

  [int]$Port = 22
)

$ErrorActionPreference = "Stop"

$sshKeyscan = Get-Command ssh-keyscan -ErrorAction SilentlyContinue
if (-not $sshKeyscan) { throw "ssh-keyscan not found. Install OpenSSH client tools." }

$sshKeygen = Get-Command ssh-keygen -ErrorAction SilentlyContinue
if (-not $sshKeygen) { throw "ssh-keygen not found. Install OpenSSH client tools." }

$keys = & ssh-keyscan -p $Port $Hostname 2>$null
if (-not $keys) { throw "No keys returned. Check reachability and port." }

$tmp = New-TemporaryFile
try {
  $keys | Set-Content -Path $tmp.FullName -Encoding ascii

  "== SSH Host Key Fingerprints =="
  "Host: $Hostname"
  "Port: $Port"
  "CapturedUtc: $((Get-Date).ToUniversalTime().ToString('s'))Z"
  ""
  & ssh-keygen -lf $tmp.FullName
}
finally {
  Remove-Item $tmp.FullName -Force -ErrorAction SilentlyContinue
}
