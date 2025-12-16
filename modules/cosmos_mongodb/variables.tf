variable "resource_group_name" {
  description = "The name of the resource group in which to create the Cosmos DB account."
  type        = string
}

variable "location" {
  description = "The Azure region where the Cosmos DB account will be created."
  type        = string
}

variable "tags" {
  description = "A map of tags to assign to the resources."
  type        = map(string)
}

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

variable "cosmosdb_account_kind" {
  description = "The kind of the Cosmos DB account."
  type        = string
  default     = "MongoDB"
}

variable "cosmosdb_account_throughput" {
  description = "The total throughput limit imposed on this Cosmos DB account (RU/s)"
  type        = string
  default     = "400"
}

variable "mongo_db_name" {
  description = "The name of the MongoDB database to create within the Cosmos DB account."
  type        = string
}

variable "mongo_db_throughput" {
  description = "The throughput (RU/s) for the MongoDB database."
  type        = number
  default     = 400
}

variable "mongo_db_collection_names" {
  description = "The name of the MongoDB collection to create within the database."
  type        = list(string)
  default     = ["defaultCollection"]
}

variable "mongo_db_collection_throughput" {
  description = "The throughput (RU/s) for the MongoDB collection."
  type        = number
  default     = 400
}

variable "mongo_db_collection_scale_enabled" {
  description = "Whether autoscale is enabled for the MongoDB collection."
  type        = bool
  default     = false
}

variable "mongo_db_scale_enabled" {
  description = "Whether autoscale is enabled for the MongoDB database."
  type        = bool
  default     = false
}