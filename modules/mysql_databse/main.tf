data "azurerm_client_config" "current" {}

data "azurerm_key_vault_secret" "mysql_admin_password" {
  name         = var.key_vault_password_secret_name
  key_vault_id = var.key_vault_id
}

data "azurerm_key_vault_secret" "mysql_admin_login" {
  name         = var.key_vault_login_secret_name
  key_vault_id = var.key_vault_id
}

resource "azurerm_subnet" "mysql-sn" {
  name                 = var.mysql_subnet_name
  resource_group_name  = var.resource_group_name
  virtual_network_name = var.virtual_network_name
  address_prefixes     = var.mysql_subnet_address_prefixes
  service_endpoints    = ["Microsoft.Storage"]
  delegation {
    name = "fs"
    service_delegation {
      name = "Microsoft.DBforMySQL/flexibleServers"
      actions = [
        "Microsoft.Network/virtualNetworks/subnets/join/action",
      ]
    }
  }
}

resource "azurerm_private_dns_zone" "mysql-dns-zone" {
  name                = var.mysql_private_dns_zone_name
  resource_group_name = var.resource_group_name
}

resource "azurerm_private_dns_zone_virtual_network_link" "mysql-link" {
  name                  = "exampleVnetZone.com"
  private_dns_zone_name = azurerm_private_dns_zone.mysql-dns-zone.name
  virtual_network_id    = var.virtual_network_id
  resource_group_name   = var.resource_group_name
}

resource "azurerm_mysql_flexible_server" "mysql-server" {
  name                         = var.mysql_server_name
  resource_group_name          = var.resource_group_name
  location                     = var.location
  administrator_login          = data.azurerm_key_vault_secret.mysql_admin_login.value
  administrator_password       = data.azurerm_key_vault_secret.mysql_admin_password.value
  backup_retention_days        = var.mysql_backup_retention_days
  create_mode                  = "Default"
  delegated_subnet_id          = azurerm_subnet.mysql-sn.id
  geo_redundant_backup_enabled = true

  private_dns_zone_id   = azurerm_private_dns_zone.mysql-dns-zone.id
  public_network_access = "Disabled"
  sku_name              = var.mysql_sku_name
  version               = var.mysql_version
  tags                  = var.tags

  high_availability {
    mode = "ZoneRedundant"
  }

  storage {
    auto_grow_enabled = true
    size_gb           = var.mysql_storage_max_size_gb
  }

  depends_on = [azurerm_private_dns_zone_virtual_network_link.mysql-link]
}

resource "azurerm_mysql_flexible_server_configuration" "ssl-enforcement" {
  name                = "require_secure_transport"
  resource_group_name = var.resource_group_name
  server_name         = azurerm_mysql_flexible_server.mysql-server.name
  value               = "ON"
}

resource "azurerm_mysql_flexible_server_configuration" "tls-version" {
  name                = "tls_version"
  resource_group_name = var.resource_group_name
  server_name         = azurerm_mysql_flexible_server.mysql-server.name
  value               = "TLS1_2"
}

resource "azurerm_mysql_flexible_server_active_directory_administrator" "mysql-ad-admin" {
  server_id   = azurerm_mysql_flexible_server.mysql-server.id
  identity_id = data.azurerm_client_config.current.object_id
  login       = "mysqladadmin"
  object_id   = data.azurerm_client_config.current.object_id
  tenant_id   = data.azurerm_client_config.current.tenant_id
}

resource "azurerm_mysql_flexible_database" "mysql-db" {
  name                = var.mysql_database_name
  resource_group_name = var.resource_group_name
  server_name         = azurerm_mysql_flexible_server.mysql-server.name
  charset             = var.mysql_database_charset
  collation           = var.mysql_database_collation
}
