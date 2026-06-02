output "name" {
  description = "The storage account name."
  value       = azurerm_storage_account.this.name
}

output "id" {
  description = "The storage account resource ID."
  value       = azurerm_storage_account.this.id
}

output "primary_endpoint" {
  description = "Primary endpoint for the storage account."
  value       = azurerm_storage_account.this.primary_blob_endpoint
}
