param(
  [Parameter(Mandatory=$true)]
  [string]$VmResourceId,

  [Parameter(Mandatory=$true)]
  [string]$VmName,

  [string]$OsType = "Windows"
)

. "${PSScriptRoot}/Update-Core.ps1"

Invoke-Update -VmResourceId $VmResourceId -VmName $VmName -OsType $OsType