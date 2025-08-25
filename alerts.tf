resource "azurerm_monitor_action_group" "ag_email" {
  name                = "ag-update-emails"
  resource_group_name = azurerm_resource_group.rg.name
  short_name          = "updmail"

  email_receiver {
    name          = "beheerder"
    email_address = var.admin_email
  }
}

resource "azurerm_monitor_activity_log_alert" "alert_job_failed" {
  name                = "alert-automation-job-failed"
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  scopes              = [azurerm_automation_account.aa.id]
  description         = "Mail bij mislukte Automation runbook job"

  criteria {
    category       = "Administrative"
    operation_name = "Microsoft.Automation/automationAccounts/jobs/Write"
    level          = "Error"
  }

  action {
    action_group_id = azurerm_monitor_action_group.ag_email.id
  }
}

resource "azurerm_monitor_activity_log_alert" "alert_job_succeeded" {
  name                = "alert-automation-job-succeeded"
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  scopes              = [azurerm_automation_account.aa.id]
  description         = "Mail bij geslaagde Automation runbook job"

  criteria {
    category       = "Administrative"
    operation_name = "Microsoft.Automation/automationAccounts/jobs/Write"
    level          = "Informational"
  }

  action {
    action_group_id = azurerm_monitor_action_group.ag_email.id
  }
}