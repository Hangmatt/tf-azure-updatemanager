resource "azurerm_automation_schedule" "sched_update_a" {
  name                    = "sched-Update-ServerA"
  resource_group_name     = azurerm_resource_group.rg.name
  automation_account_name = azurerm_automation_account.aa.name
  frequency               = "Day"
  interval                = 1
  start_time              = "2025-08-26T02:00:00Z"
  timezone                = "UTC"
}

resource "azurerm_automation_job_schedule" "job_a" {
  resource_group_name     = azurerm_resource_group.rg.name
  automation_account_name = azurerm_automation_account.aa.name
  schedule_name           = azurerm_automation_schedule.sched_update_a.name
  runbook_name            = azurerm_automation_runbook.rb_update_a.name
  parameters = {
    VmResourceId    = data.azurerm_windows_virtual_machine.server_a.id
    VmName          = data.azurerm_windows_virtual_machine.server_a.name
    WebhookUrlForB  = azurerm_automation_webhook.wh_update_b.uri
    OsType          = "Windows"
  }
}