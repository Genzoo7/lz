# Description
This module provides a simple SQL Database.

# Usage:

module "mysql_database" {
  source                         = "../../modules/mysql_databse"
  resource_group_name            = azurerm_resource_group.rg.name
  location                       = azurerm_resource_group.rg.location
  key_vault_id                   = module.key_vault.kv_id
  key_vault_login_secret_name    = var.key_vault_mysql_login_secret_name
  key_vault_password_secret_name = var.key_vault_mysql_password_secret_name
  virtual_network_id             = var.virtual_network_id
  virtual_network_name           = var.virtual_network_name
  mysql_subnet_name              = var.mysql_subnet_name
  mysql_subnet_address_prefixes  = var.mysql_subnet_address_prefixes
  mysql_private_dns_zone_name    = var.mysql_private_dns_zone_name
  mysql_server_name              = var.mysql_server_name
  mysql_sku_name                 = var.mysql_sku_name
  mysql_backup_retention_days    = var.mysql_backup_retention_days
  mysql_version                  = var.mysql_version
  mysql_storage_max_size_gb      = var.mysql_storage_max_size_gb
  mysql_database_name            = var.mysql_database_name
  mysql_database_charset         = var.mysql_database_charset
  mysql_database_collation       = var.mysql_database_collation
  tags                           = var.tags
}

# Docs:
- https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/mysql_flexible_server
- https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/mysql_flexible_database