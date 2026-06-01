output "name" {
  description = "The storage account name."
  value       = azurerm_storage_account.this.name
}

output "primary_endpoint" {
  description = "Primary endpoint for the storage account."
  value       = azurerm_storage_account.this.primary_blob_endpoint
}
