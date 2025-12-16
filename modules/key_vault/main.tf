data "azurerm_client_config" "current" {}

resource "azurerm_key_vault" "kv" {
  # Required resource properties
  tenant_id           = data.azurerm_client_config.current.tenant_id
  location            = var.location
  resource_group_name = var.resource_group_name
  name                = var.kv_name
  sku_name            = var.kv_sku_name

  # Compliance requirements
  enabled_for_disk_encryption     = true
  enabled_for_deployment          = false
  enabled_for_template_deployment = false
  rbac_authorization_enabled      = true
  soft_delete_retention_days      = 90
  purge_protection_enabled        = true
  public_network_access_enabled   = false
  tags                            = var.tags

  #network_acls {
  #  bypass                     = "AzureServices"
  #  default_action             = "Deny"
  #  ip_rules                   = var.kv_network_acls_ip_rules
  #  virtual_network_subnet_ids = var.kv_network_acls_virtual_network_subnet_ids
  #}
}

resource "azurerm_role_assignment" "kv_admin" { # Check
  scope                = azurerm_key_vault.kv.id
  role_definition_name = "Key Vault Administrator" 
  principal_id         = var.kv_admin_principal_id
}