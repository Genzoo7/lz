# Description
This module provides a simple application insighs with log analytics workspace assigned to it..

# Usage:

module "application_insights" {
  source              = "../../modules/application_insights"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name

  app_insights_name     = var.app_insights_name
  app_insights_type     = var.app_insights_type
  app_insights_law_id   = var.app_insights_law_id
  app_insights_law_sku  = var.app_insights_law_sku
  app_insights_law_name = var.app_insights_law_name
}

# Docs:
- https://registry.terraform.io/providers/hashicorp/azurerm/4.35.0/docs/resources/log_analytics_workspace.html
- https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/application_insights