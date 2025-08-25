function Invoke-Update {
  param(
    [Parameter(Mandatory=$true)]
    [string]$VmResourceId,

    [Parameter(Mandatory=$true)]
    [string]$VmName,

    [string]$OsType = "Windows",
    [int]$TimeoutMinutes = 120
  )

  Connect-AzAccount -Identity | Out-Null
  $subId = "${var.subscription_id}" # Terraform injectie
  Select-AzSubscription -SubscriptionId $subId | Out-Null

  $rg = "${var.rg_name}"
  $aa = "${azurerm_automation_account.aa.name}"

  $deploymentName = "UM-$VmName-$(Get-Date -Format 'yyyyMMdd-HHmmss')"
  Write-Output "Starting Update deployment '$deploymentName' for $VmName"

  $job = Start-AzAutomationUpdateDeployment \
    -AutomationAccountName $aa \
    -ResourceGroupName $rg \
    -AzureVMResourceId $VmResourceId \
    -IncludedUpdateClassification Critical,Security \
    -Duration (New-TimeSpan -Minutes 120) \
    -Windows

  $jobId = $job.JobId
  Write-Output "Job started. Id: $jobId"

  $deadline = (Get-Date).AddMinutes($TimeoutMinutes)
  while ((Get-Date) -lt $deadline) {
    $j = Get-AzAutomationJob -AutomationAccountName $aa -ResourceGroupName $rg -Id $jobId
    if ($j.Status -in @("Completed","Failed","Stopped","Suspended")) { break }
    Start-Sleep -Seconds 15
  }

  $j = Get-AzAutomationJob -AutomationAccountName $aa -ResourceGroupName $rg -Id $jobId
  Write-Output "Final job status: $($j.Status)"

  if ($j.Status -ne "Completed") {
    throw "Update deployment for $VmName finished with status '$($j.Status)'"
  }

  Write-Output "SUCCESS: Updates installed on $VmName"
}