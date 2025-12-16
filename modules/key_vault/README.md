# Description
This module provides a simple KeyVault.

# Usage:
module "key_vault" {
  source = "../../modules/key_vault"

  kv_name                                    = var.kv_name
  kv_sku_name                                = var.kv_sku_name
  kv_network_acls_virtual_network_subnet_ids = var.kv_network_acls_virtual_network_subnet_ids
  kv_admin_principal_id                      = var.kv_admin_principal_id
  
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  tags                = var.tags
}

# Docs 
- https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/key_vault
