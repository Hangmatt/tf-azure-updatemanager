resource "azurerm_automation_runbook" "rb_update_b" {
  name                    = "Update-ServerB"
  location                = azurerm_resource_group.rg.location
  resource_group_name     = azurerm_resource_group.rg.name
  automation_account_name = azurerm_automation_account.aa.name
  log_verbose             = true
  log_progress            = true
  description             = "Installeert updates op Server B"
  runbook_type            = "PowerShell"
  content                 = file("${path.module}/scripts/Update-ServerB.ps1")
}

resource "azurerm_automation_webhook" "wh_update_b" {
  name                    = "wh-Update-ServerB"
  resource_group_name     = azurerm_resource_group.rg.name
  automation_account_name = azurerm_automation_account.aa.name
  runbook_name            = azurerm_automation_runbook.rb_update_b.name
  expiry_time             = timeadd(timestamp(), "8760h")
  parameters = {
    VmResourceId = data.azurerm_windows_virtual_machine.server_b.id
    VmName       = data.azurerm_windows_virtual_machine.server_b.name
    OsType       = "Windows"
  }
}

resource "azurerm_automation_runbook" "rb_update_a" {
  name                    = "Update-ServerA"
  location                = azurerm_resource_group.rg.location
  resource_group_name     = azurerm_resource_group.rg.name
  automation_account_name = azurerm_automation_account.aa.name
  log_verbose             = true
  log_progress            = true
  description             = "Installeert updates op Server A en triggert Server B"
  runbook_type            = "PowerShell"
  content                 = file("${path.module}/scripts/Update-ServerA.ps1")
}