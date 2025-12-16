resource "azurerm_storage_account" "sample" {
  name                             = var.storage_account_name
  resource_group_name              = var.resource_group_name
  location                         = var.location
  account_tier                     = var.storage_account_tier
  account_replication_type         = var.storage_account_replication_type
  access_tier                      = var.storage_account_access_tier
  account_kind                     = "StorageV2"
  https_traffic_only_enabled       = true
  cross_tenant_replication_enabled = false
  min_tls_version                  = "TLS1_2"
  allow_nested_items_to_be_public  = false
  shared_access_key_enabled        = false
  public_network_access_enabled    = false

  blob_properties {}

  identity {
    type = "SystemAssigned"
  }

  network_rules {
    default_action             = "Deny"
    bypass                     = ["AzureServices"]
    virtual_network_subnet_ids = var.storage_account_network_subnet_ids
  }

  routing {}

  tags = var.tags
}

resource "azurerm_storage_container" "example" {
  name                  = var.storage_container_name
  storage_account_id    = azurerm_storage_account.sample.id
  container_access_type = "private"
}

resource "azurerm_storage_blob" "example" {
  name                   = var.blob_name
  storage_account_name   = azurerm_storage_account.sample.name
  storage_container_name = azurerm_storage_container.example.name
  type                   = var.blob_type
  access_tier            = var.blob_access_tier
}