variable "location" {
  description = "Azure region"
  type        = string
  default     = "westeurope"
}

variable "rg_name" {
  description = "Resource group name"
  type        = string
  default     = "rg-update-chain"
}

variable "admin_email" {
  description = "E-mail address for notifications"
  type        = string
}

variable "subscription_id" {
  description = "Subscription ID where the resources & VMs live"
  type        = string
}

variable "server_a_vm_name" {
  description = "Name of Server A VM (Windows)"
  type        = string
}

variable "server_b_vm_name" {
  description = "Name of Server B VM (Windows)"
  type        = string
}

variable "vm_resource_group" {
  description = "Resource group containing the two VMs"
  type        = string
}