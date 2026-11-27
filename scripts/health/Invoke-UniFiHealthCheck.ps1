<#
.SYNOPSIS
  UniFi controller reachability checks (redacted template).

.PARAMETER Hostname
  Controller hostname (example: unifi-controller.example.com)

.EXAMPLE
  .\Invoke-UniFiHealthCheck.ps1 -Hostname unifi-controller.example.com
#>

[CmdletBinding()]
param(
  [Parameter(Mandatory=$true)]
  [string]$Hostname,

  [int]$AdminPort = 8443,
  [int]$InformPort = 8080
)

$ErrorActionPreference = "Stop"

function Test-TcpPort {
  param([string]$TargetHost, [int]$Port)
  try {
    $r = Test-NetConnection -ComputerName $TargetHost -Port $Port -WarningAction SilentlyContinue
    [pscustomobject]@{ Host=$TargetHost; Port=$Port; TcpTestSucceeded=$r.TcpTestSucceeded; RemoteAddress=$r.RemoteAddress }
  } catch {
    [pscustomobject]@{ Host=$TargetHost; Port=$Port; TcpTestSucceeded=$false; RemoteAddress=$null }
  }
}

"== UniFi Health Check =="
Test-TcpPort -TargetHost $Hostname -Port $AdminPort
Test-TcpPort -TargetHost $Hostname -Port $InformPort
