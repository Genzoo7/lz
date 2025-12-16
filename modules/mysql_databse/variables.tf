variable "resource_group_name" {
  description = "The name of the resource group."
  type        = string
}

variable "location" {
  description = "The Azure region for resources."
  type        = string
}

variable "key_vault_id" {
  description = "The ID of the Azure Key Vault."
  type        = string
}

variable "key_vault_login_secret_name" {
  description = "The name of the Key Vault secret containing the MySQL admin login."
  type        = string
}

variable "key_vault_password_secret_name" {
  description = "The name of the Key Vault secret containing the MySQL admin password."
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
  description = "The name of the MySQL flexible server."
  type        = string
}

variable "mysql_sku_name" {
  description = "The SKU name for the MySQL flexible server."
  type        = string
}

variable "mysql_backup_retention_days" {
  description = "Number of days to retain backups for MySQL."
  type        = number
}

variable "mysql_version" {
  description = "The version of MySQL to use."
  type        = string
}

variable "mysql_storage_max_size_gb" {
  description = "The maximum storage size in GB for MySQL."
  type        = number
}

variable "mysql_database_name" {
  description = "The name of the MySQL database."
  type        = string
}

variable "mysql_database_charset" {
  description = "The charset for the MySQL database."
  type        = string
}

variable "mysql_database_collation" {
  description = "The collation for the MySQL database."
  type        = string
}

variable "tags" {
  description = "A map of tags to assign to resources."
  type        = map(string)
  default     = {}
}