resource "azurerm_automation_module" "az_accounts" {
  name                    = "Az.Accounts"
  resource_group_name     = azurerm_resource_group.rg.name
  automation_account_name = azurerm_automation_account.aa.name
  module_link {
    uri = "https://www.powershellgallery.com/api/v2/package/Az.Accounts/2.16.0"
  }
}

resource "azurerm_automation_module" "az_automation" {
  name                    = "Az.Automation"
  resource_group_name     = azurerm_resource_group.rg.name
  automation_account_name = azurerm_automation_account.aa.name
  module_link {
    uri = "https://www.powershellgallery.com/api/v2/package/Az.Automation/1.9.2"
  }
  depends_on = [azurerm_automation_module.az_accounts]
}

resource "azurerm_automation_module" "az_compute" {
  name                    = "Az.Compute"
  resource_group_name     = azurerm_resource_group.rg.name
  automation_account_name = azurerm_automation_account.aa.name
  module_link {
    uri = "https://www.powershellgallery.com/api/v2/package/Az.Compute/6.5.0"
  }
  depends_on = [azurerm_automation_module.az_accounts]
}