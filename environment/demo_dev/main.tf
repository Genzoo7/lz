# Resource Group
resource "azurerm_resource_group" "rg" {
  name     = var.resource_group_name
  location = var.location
}

# application insights - done
module "application_insights" {
  source              = "../../modules/application_insights"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name

  app_insights_name     = var.app_insights_name
  app_insights_type     = var.app_insights_type
  app_insights_law_id   = var.app_insights_law_id
  app_insights_law_sku  = var.app_insights_law_sku
  app_insights_law_name = var.app_insights_law_name
}

# Cosmos DB MongoDB - done
module "cosmos_mongodb" {
  source = "../../modules/cosmos_mongodb"

  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name

  cosmosdb_account_name         = var.cosmosdb_account_name
  cosmosdb_account_offer_type   = var.cosmosdb_account_offer_type
  cosmosdb_account_capabilities = var.cosmosdb_account_capabilities
  mongo_db_name                 = var.mongo_db_name
  mongo_db_collection_names     = var.mongo_db_collection_names
  tags                          = var.tags
}

# App Service Linux 
module "application_service_linux" {
  source = "../../modules/application_service_linux"

  app_service_plan_name = var.app_service_plan_name
  app_service_plan_sku_name = var.app_service_plan_sku_name
  app_service_name = var.app_service_name
  key_vault_identity_id = var.key_vault_identity_id
  regional_vnet_integration_subnet_id = var.regional_vnet_integration_subnet_id
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  tags                = var.tags
}

# Key Vault 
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


# MySQL Database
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

# Storage Account + container + blob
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