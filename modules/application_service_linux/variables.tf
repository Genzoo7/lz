variable "resource_group_name" {
  description = "The name of the resource group in which to create the Cosmos DB account."
  type        = string
}

variable "tags" {
  description = "A map of tags to assign to the resources."
  type        = map(string)
}

variable "location" {
  description = "The Azure region where the Cosmos DB account will be created."
  type        = string
}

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



