
Azure Update Manager – Chained A→B with E-mail Notification

**Terraform end-to-end example (best-practice, heavily commented)**

## What this deploys

- **Resource Group**
- **Log Analytics Workspace** (linked to Automation Account for classic Update Management)
- **Automation Account** (with system-assigned identity)
- **Required Az.* modules** for Update Management in the Automation Account
- **Three Runbooks:**
	1. `Update-ServerA`: starts updates on Server A, waits for completion; if success → triggers Webhook for B
	2. `Update-ServerB`: starts updates on Server B, waits for completion
	3. `Update-Core`: shared code
- **Webhook** bound to Runbook for Server B (invoked by A when A succeeds)
- **Azure Monitor Action Group** to e-mail the admin
- **Activity Log Alerts** for Automation Job Succeeded/Failed to notify via e-mail (fires for both A & B)

## Assumptions / Notes

- You have two *Azure* Windows VMs (Server A & B) in the same subscription. Provide names via variables.
- This solution uses **Azure Automation Update Management (classic)** backed by Log Analytics. The new Azure Update Manager (2023+) APIs are still catching up in Terraform; classic is the most reproducible today.
- E-mail is sent by Azure Monitor Activity Log alerts on Automation Job status – no SMTP credentials needed.
- Chaining (A → B) is done by Runbook A calling the **Automation Webhook** for Runbook B on success.
- Least-privilege: Automation Account uses system-assigned identity; we grant it VM + Log Analytics permissions.

> ⚠ If you already run the new Azure Update Manager without Automation/Log Analytics, adapt accordingly.