param(
  [Parameter(Mandatory=$true)]
  [string]$VmResourceId,

  [Parameter(Mandatory=$true)]
  [string]$VmName,

  [Parameter(Mandatory=$true)]
  [string]$WebhookUrlForB,

  [string]$OsType = "Windows"
)

. "${PSScriptRoot}/Update-Core.ps1"

Invoke-Update -VmResourceId $VmResourceId -VmName $VmName -OsType $OsType

Write-Output "Triggering Server B via webhook..."
Invoke-WebRequest -Method Post -Uri $WebhookUrlForB -UseBasicParsing -ContentType 'application/json' -Body (@{} | ConvertTo-Json)