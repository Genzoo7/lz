variable "location" {
  description = "The Azure region where the Storage Account will be deployed."
  type        = string
}

variable "resource_group_name" {
  description = "The name of the resource group in which to create the Storage Account."
  type        = string
}

variable "tags" {
  description = "A mapping of tags to assign to the resource."
  type        = map(string)
}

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
