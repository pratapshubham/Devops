variable "subscription_id" {
  description = "Azure subscription ID used to deploy resources."
  type        = string
}

variable "location" {
  description = "Azure region where resources will be created."
  type        = string
  default     = "West Europe"
}

variable "resource_group_name" {
  description = "Name of the Azure resource group."
  type        = string
  default     = "shubham_rg"
}

variable "storage_account_name" {
  description = "Name of the Azure storage account used for Terraform state."
  type        = string
  default     = "shubhamstacc001"
}

variable "storage_container_name" {
  description = "Name of the storage container used for Terraform state."
  type        = string
  default     = "tfstate"
}
