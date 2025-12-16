resource "azurerm_log_analytics_workspace" "law" {
  name                         = var.app_insights_law_name
  location                     = var.location
  resource_group_name          = var.resource_group_name
  sku                          = var.app_insights_law_sku
  retention_in_days            = var.app_insights_law_retention_in_days
  local_authentication_enabled = false
}

resource "azurerm_application_insights" "app-insights" {
  # Required resource properties
  name                = var.app_insights_name
  application_type    = var.app_insights_type
  location            = var.location
  resource_group_name = var.resource_group_name

  # Compliance requirements
  workspace_id                  = var.app_insights_law_id
  retention_in_days             = 90
  local_authentication_disabled = true
  internet_ingestion_enabled    = false
  internet_query_enabled        = false

  # Optional resource properties; default values provided
  daily_data_cap_in_gb                  = var.app_insights_daily_data_cap_in_gb
  daily_data_cap_notifications_disabled = var.app_insights_daily_data_cap_notifications_disabled
  sampling_percentage                   = var.app_insights_sampling_percentage
  disable_ip_masking                    = var.app_insights_disable_ip_masking
  force_customer_storage_for_profiler   = var.app_insights_force_customer_storage_for_profiler
}