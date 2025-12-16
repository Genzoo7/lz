# General variables
subscription_id      = ""
virtual_network_id   = "/subscriptions/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/resourceGroups/demo-dev-rg/providers/Microsoft.Network/virtualNetworks/demo-dev-vnet"
virtual_network_name = "demo-dev-vnet"
resource_group_name  = "demo-dev-rg"
location             = "eastus"
tags = {
  ProductName        = "Demo"
  OwnerEmail         = "owner@example.com"
  DataClassification = "Confidential"
  EnvironmentType    = "Production"
}

# Cosmodb module variables
cosmosdb_account_name         = "demodevcosmosdb"
cosmosdb_account_offer_type   = "Standard"
cosmosdb_account_capabilities = ["EnableMongo"]
mongo_db_name                 = "demodevdb"
mongo_db_collection_names     = ["items", "orders"]

# Key Vault module variables
kv_name     = "kv-demodev"
kv_sku_name = "standard"
kv_network_acls_virtual_network_subnet_ids = ["/subscriptions/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/resourceGroups/demo-dev-rg/providers/Microsoft.Network/virtualNetworks/demo-dev-vnet/subnets/mysql-subnet"]
kv_admin_principal_id = "xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx" # Object ID of the admin user or service principal

# Application Insights module variables
app_insights_name    = "appi-demodev"
app_insights_type    = "web"
app_insights_law_id  = "/subscriptions/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/resourceGroups/demo-dev-rg/providers/Microsoft.Insights/components/appi-demodev"
app_insights_law_sku = "PerGB2018"

# MySQL Database module variables
key_vault_login_secret_name    = "mysql-admin-login"
key_vault_password_secret_name = "mysql-admin-password"

mysql_subnet_name             = "mysql-subnet"
mysql_subnet_address_prefixes = ["10.0.2.0/28"]
mysql_private_dns_zone_name   = "privatelink.mysql.database.azure.com"
mysql_server_name             = "demodev-mysql-server"
mysql_sku_name                = "GP_Standard_D4s_v3"
mysql_backup_retention_days   = 35
mysql_version                 = "8.0.21"
mysql_storage_max_size_gb     = 100
mysql_database_name           = "demodevdb"
mysql_database_charset        = "utf8"
mysql_database_collation      = "utf8_general_ci"

# Application Service Linux module variables
app_service_plan_name = "asp-demodev"
app_service_plan_sku_name = "I2v2"
app_service_name = "as-demodev"
key_vault_identity_id = "/subscriptions/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/resourceGroups/demo-dev-rg/providers/Microsoft.ManagedIdentity/userAssignedIdentities/asp-demodev-identity"
regional_vnet_integration_subnet_id = "/subscriptions/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx/resourceGroups/demo-dev-rg/providers/Microsoft.Network/virtualNetworks/demo-dev-vnet/subnets/appservice-subnet"

# Storage Account module variables
storage_account_name             = "stdemodev001"
storage_account_tier             = "Standard"
storage_account_replication_type = "ZRS" # LRS disallowed
storage_account_access_tier      = "Hot"
storage_container_name           = "demodevcontainer"
blob_name                        = "demodevblob"
blob_type                        = "Block"
blob_access_tier                 = "Hot"