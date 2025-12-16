#####################
# General variables #
#####################

variable "subscription_id" {
  description = "The subscription ID of Application Landing Zone."
  type        = string
}

variable "location" {
  description = "The Azure region where resources will be deployed."
  type        = string
}

variable "resource_group_name" {
  description = "The name of the resource group in which to create the Cosmos DB account."
  type        = string
}

variable "virtual_network_id" {
  description = "The ID of the virtual network."
  type        = string
}

variable "virtual_network_name" {
  description = "The name of the virtual network."
  type        = string
}

variable "tags" {
  description = "A map of tags to assign to the resources."
  type        = map(string)
}

#######################
# Cosmos DB variables #
#######################

variable "cosmosdb_account_name" {
  description = "The base name for the Cosmos DB account."
  type        = string
}

variable "cosmosdb_account_offer_type" {
  description = "The offer type for the Cosmos DB account."
  type        = string
}

variable "cosmosdb_account_capabilities" {
  description = "A list of capabilities to enable on the Cosmos DB account."
  type        = list(string)
}

variable "mongo_db_name" {
  description = "The name of the MongoDB database to create within the Cosmos DB account."
  type        = string
}

variable "mongo_db_collection_names" {
  description = "The name of the MongoDB collection to create within the database."
  type        = list(string)
  default     = ["defaultCollection"]
}

#######################
# Key Vault variables #
#######################

variable "kv_name" {
  description = "The name of the Key Vault."
  type        = string
}

variable "kv_sku_name" {
  description = "The SKU name of the Key Vault."
  type        = string
  default     = "standard"
}

variable "kv_network_acls_ip_rules" {
  description = "List of public IP or IP ranges in CIDR format to allow access to this Key Vault."
  type        = list(string)
  default     = []
}

variable "kv_network_acls_virtual_network_subnet_ids" {
  description = "List of resource IDs for subnets to allow access to this Key Vault."
  type        = list(string)
}

variable "kv_admin_principal_id" {
  description = "The principal ID of the Key Vault administrator."
  type        = string
}

##################################
# Application Insights variables #
##################################

variable "app_insights_name" {
  description = "The name of the Application Insights resource."
  type        = string
}

variable "app_insights_type" {
  description = "The type of Application Insights to create. Possible values include 'web', 'other', etc."
  type        = string
}

variable "app_insights_law_name" {
  description = "The name of the Log Analytics Workspace to be linked to Application Insights."
  type        = string
}

variable "app_insights_law_id" {
  description = "The ID of the Log Analytics Workspace to be linked to Application Insights."
  type        = string
}

variable "app_insights_law_sku" {
  description = "The SKU of the Log Analytics Workspace."
  type        = string
}

##########################
# SQL Database variables #
##########################

variable "key_vault_mysql_login_secret_name" {
  description = "The name of the Key Vault secret containing the MySQL login."
  type        = string
}

variable "key_vault_mysql_password_secret_name" {
  description = "The name of the Key Vault secret containing the MySQL password."
  type        = string
}

variable "mysql_subnet_name" {
  description = "The name of the subnet for MySQL."
  type        = string
}

variable "mysql_subnet_address_prefixes" {
  description = "The address prefixes for the MySQL subnet."
  type        = list(string)
}

variable "mysql_private_dns_zone_name" {
  description = "The name of the private DNS zone for MySQL."
  type        = string
}

variable "mysql_server_name" {
  description = "The name of the MySQL server."
  type        = string
}

variable "mysql_sku_name" {
  description = "The SKU name for the MySQL server."
  type        = string
}

variable "mysql_backup_retention_days" {
  description = "The number of days to retain backups for the MySQL server."
  type        = number
}

variable "mysql_version" {
  description = "The version of MySQL to use."
  type        = string
}

variable "mysql_storage_max_size_gb" {
  description = "The maximum storage size in GB for the MySQL server."
  type        = number
}

variable "mysql_database_name" {
  description = "The name of the MySQL database."
  type        = string
}

variable "mysql_database_charset" {
  description = "The character set for the MySQL database."
  type        = string
}

variable "mysql_database_collation" {
  description = "The collation for the MySQL database."
  type        = string
}

###############################
# Web Service Linux variables #
###############################

variable "app_service_plan_name" {
  description = "The name of the App Service Plan."
  type        = string
}

variable "app_service_plan_sku_name" {
  description = "The SKU name for the App Service Plan."
  type        = string
}

variable "app_service_name" {
  description = "The name of the App Service."
  type        = string
}

variable "key_vault_identity_id" {
  description = "The ID of the User Assigned Managed Identity for Key Vault access."
  type        = string
}

variable "regional_vnet_integration_subnet_id" {
  description = "The ID of the subnet for regional VNet integration."
  type        = string
}

variable "python_version" {
  description = "The version of Python to use for the App Service."
  type        = string
  default     = "3.13"
}

#############################
# Storage Account variables #
#############################

variable "storage_account_name" {
  description = "The name of the Storage Account."
  type        = string
}

variable "storage_account_tier" {
  description = "The performance tier of the Storage Account. Valid options are 'Standard' and 'Premium'."
  type        = string
}

variable "storage_account_replication_type" {
  description = "The replication type of the Storage Account. Valid options are 'LRS', 'GRS', 'RAGRS', 'ZRS', and 'GZRS'."
  type        = string
}

variable "storage_account_access_tier" {
  description = "The access tier of the Storage Account. Valid options are 'Hot' and 'Cool'."
  type        = string
}

variable "storage_account_network_subnet_ids" {
  description = "List of resource IDs for subnets to allow access to this Storage Account."
  type        = list(string)
  default     = []
}

variable "storage_container_name" {
  description = "The name of the Storage Container."
  type        = string
}

variable "blob_name" {
  description = "The name of the Blob."
  type        = string
}

variable "blob_type" {
  description = "The type of the Blob. Valid options are 'Block', 'Append', and 'Page'."
  type        = string
}

variable "blob_access_tier" {
  description = "The access tier of the Blob. Valid options are 'Hot', 'Cool', and 'Archive'."
  type        = string
}