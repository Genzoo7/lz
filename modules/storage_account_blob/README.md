# Description
This module provides a simple Storage Acocunt.

# Usage:
module "storage_account_blob" {
  source = "../../modules/storage_account_blob"

  storage_account_name             = var.storage_account_name
  storage_account_tier             = var.storage_account_tier
  storage_account_replication_type = var.storage_account_replication_type
  storage_account_access_tier      = var.storage_account_access_tier
  storage_container_name           = var.storage_container_name
  blob_name                        = var.blob_name
  blob_type                        = var.blob_type
  blob_access_tier                 = var.blob_access_tier
  location                         = azurerm_resource_group.rg.location
  resource_group_name              = azurerm_resource_group.rg.name
  tags                             = var.tags
}

# Docs 
- https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/storage_account
- https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/data-sources/storage_container
- https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/data-sources/storage_blob