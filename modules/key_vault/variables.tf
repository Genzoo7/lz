variable "location" {
  description = "The Azure region where the Key Vault will be deployed."
  type        = string
}

variable "resource_group_name" {
  description = "The name of the resource group in which to create the Key Vault."
  type        = string
}

variable "tags" {
  description = "A mapping of tags to assign to the resource."
  type        = map(string)
}

variable "kv_name" {
  description = "The name of the Key Vault."
  type        = string
}

variable "kv_sku_name" {
  description = "The SKU name of the Key Vault."
  type        = string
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