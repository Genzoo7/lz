resource "random_integer" "suffix" {
  min = 10000
  max = 99999
}

resource "azurerm_service_plan" "asp" {
  name                = var.app_service_plan_name
  location            = var.location
  resource_group_name = var.resource_group_name
  os_type             = "Linux"
  sku_name            = var.app_service_plan_sku_name
}

resource "azurerm_linux_web_app" "app" {
  name                = "${var.app_service_name}${random_integer.suffix.result}"
  location            = var.location
  resource_group_name = var.resource_group_name
  service_plan_id     = azurerm_service_plan.asp.id
  enabled                                        = true
  ftp_publish_basic_authentication_enabled       = false
  https_only                                     = true
  key_vault_reference_identity_id                = var.key_vault_identity_id
  public_network_access_enabled                  = false
  virtual_network_subnet_id                      = var.regional_vnet_integration_subnet_id
  vnet_image_pull_enabled                        = false

  app_settings = {
    #"COSMOSDB_CONN_STRING" = azurerm_cosmosdb_account.cosmos.connection_strings[0]
    #"DATABASE_NAME"        = azurerm_cosmosdb_mongo_database.db.name
    #"COLLECTION_NAME"      = azurerm_cosmosdb_mongo_collection.collection.name
    #"WEBSITES_PORT"        = "8000"
  }

  site_config {
    application_stack {
      python_version           = var.python_version
      #docker_image_name        = var.docker_image_name
      #docker_registry_url      = var.docker_registry_url
      #docker_registry_username = var.docker_registry_username
      #docker_registry_password = var.docker_registry_password
    }
    ftps_state              = "Disabled"
    http2_enabled           = true
    local_mysql_enabled     = false
    minimum_tls_version     = "1.2"
    scm_minimum_tls_version = "1.2"
  }
  
  tags = var.tags
}


# czy keyvault przez assigned identity?