output "webhook_b_url" {
  description = "Webhook URL (keep secret) that A calls to trigger B"
  value       = azurerm_automation_webhook.wh_update_b.uri
  sensitive   = true
}

output "automation_account_id" {
  value = azurerm_automation_account.aa.id
}

output "action_group_id" {
  value = azurerm_monitor_action_group.ag_email.id
}