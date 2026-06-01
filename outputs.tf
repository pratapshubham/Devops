output "resource_group_name" {
  description = "The Azure resource group name."
  value       = module.resource_group.name
}

output "storage_account_name" {
  description = "The Azure storage account name."
  value       = module.storage_account.name
}
