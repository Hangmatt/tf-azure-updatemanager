data "azurerm_windows_virtual_machine" "server_a" {
  name                = var.server_a_vm_name
  resource_group_name = var.vm_resource_group
}

data "azurerm_windows_virtual_machine" "server_b" {
  name                = var.server_b_vm_name
  resource_group_name = var.vm_resource_group
}

resource "azurerm_role_assignment" "aa_vm_contrib_a" {
  scope                = data.azurerm_windows_virtual_machine.server_a.id
  role_definition_name = "Virtual Machine Contributor"
  principal_id         = azurerm_automation_account.aa.identity[0].principal_id
}

resource "azurerm_role_assignment" "aa_vm_contrib_b" {
  scope                = data.azurerm_windows_virtual_machine.server_b.id
  role_definition_name = "Virtual Machine Contributor"
  principal_id         = azurerm_automation_account.aa.identity[0].principal_id
}

resource "azurerm_role_assignment" "aa_law_contrib" {
  scope                = azurerm_log_analytics_workspace.law.id
  role_definition_name = "Log Analytics Contributor"
  principal_id         = azurerm_automation_account.aa.identity[0].principal_id
}