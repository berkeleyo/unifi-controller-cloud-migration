\
<#
.SYNOPSIS
  NSG rule template for UniFi ports (redacted).

.DESCRIPTION
  Outputs example Azure CLI commands you can adapt. Neutral placeholders only.
#>

[CmdletBinding()]
param(
  [string]$ResourceGroup = "rg-example-unifi-prod",
  [string]$NsgName = "nsg-example-unifi-01",
  [string]$AdminSource = "203.0.113.50/32",  # placeholder
  [string]$VpnSource = "203.0.113.0/28"      # placeholder
)

@"
az network nsg rule create -g $ResourceGroup --nsg-name $NsgName -n Allow-SSH-Admin `
  --priority 100 --direction Inbound --access Allow --protocol Tcp --source-address-prefixes $AdminSource `
  --destination-port-ranges 22

az network nsg rule create -g $ResourceGroup --nsg-name $NsgName -n Allow-UniFi-Admin `
  --priority 110 --direction Inbound --access Allow --protocol Tcp --source-address-prefixes $VpnSource $AdminSource `
  --destination-port-ranges 8443

az network nsg rule create -g $ResourceGroup --nsg-name $NsgName -n Allow-UniFi-Inform `
  --priority 120 --direction Inbound --access Allow --protocol Tcp --source-address-prefixes "*" `
  --destination-port-ranges 8080

az network nsg rule create -g $ResourceGroup --nsg-name $NsgName -n Allow-UniFi-STUN `
  --priority 130 --direction Inbound --access Allow --protocol Udp --source-address-prefixes "*" `
  --destination-port-ranges 3478
"@ | Write-Output
