resource "random_integer" "suffix" {
  min = 10000
  max = 99999
}

# Cosmos Database Account
resource "azurerm_cosmosdb_account" "cosmos" {
  name                          = "${var.cosmosdb_account_name}${random_integer.suffix.result}"
  location                      = var.location
  resource_group_name           = var.resource_group_name
  offer_type                    = var.cosmosdb_account_offer_type
  kind                          = var.cosmosdb_account_kind
  minimal_tls_version           = "Tls12"
  public_network_access_enabled = false

  dynamic "capabilities" {
    for_each = var.cosmosdb_account_capabilities
    content {
      name = capabilities.value
    }
  }

  capacity {
    total_throughput_limit = var.cosmosdb_account_throughput
  }

  consistency_policy {
    consistency_level = "Session"
  }

  geo_location {
    location          = var.location
    failover_priority = 0    # Primary location
    zone_redundant    = true # Required
  }

  backup {
    type               = "Continuous"       # Required
    tier               = "Continuous30Days" # Continuous7Days is an option
    storage_redundancy = "Zone"
  }

  tags = var.tags
}


# Mongo Database
resource "azurerm_cosmosdb_mongo_database" "mongo_database" {
  name                = var.mongo_db_name
  resource_group_name = var.resource_group_name
  account_name        = azurerm_cosmosdb_account.cosmos.name
  throughput          = var.mongo_db_throughput

  dynamic "autoscale_settings" {
    for_each = var.mongo_db_scale_enabled ? [1] : []
    content {
      max_throughput = var.mongo_db_throughput * 10
    }
  }
}

# Mongo Collections - dynamic for each name
resource "azurerm_cosmosdb_mongo_collection" "mongo_collection" {
  for_each            = toset(var.mongo_db_collection_names)
  name                = each.value
  resource_group_name = var.resource_group_name
  account_name        = azurerm_cosmosdb_account.cosmos.name
  database_name       = azurerm_cosmosdb_mongo_database.mongo_database.name
  throughput          = var.mongo_db_collection_throughput

  dynamic "autoscale_settings" {
    for_each = var.mongo_db_collection_scale_enabled ? [1] : []
    content {
      max_throughput = var.mongo_db_collection_throughput * 10
    }
  }
}

