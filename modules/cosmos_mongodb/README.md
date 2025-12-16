# Description:
This module provision a simple CosmosDB account and Mongo Database.

# Usage:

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

# Docs:
- https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/cosmosdb_account

- https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/cosmosdb_mongo_database
