output "storage_account_name" {
  description = "The name of the Storage Account."
  value       = azurerm_storage_account.sample.name
}

output "storage_account_id" {
  description = "The ID of the Storage Account."
  value       = azurerm_storage_account.sample.id
}

output "storage_account_primary_blob_endpoint" {
  description = "The primary blob endpoint for the Storage Account."
  value       = azurerm_storage_account.sample.primary_blob_endpoint
}

output "storage_container_name" {
  description = "The name of the Storage Container."
  value       = azurerm_storage_container.example.name
}

output "storage_container_id" {
  description = "The ID of the Storage Container."
  value       = azurerm_storage_container.example.id
}
