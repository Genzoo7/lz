variable "location" {
  description = "The Azure region where the resource will be created."
  type        = string
}

variable "resource_group_name" {
  description = "The name of the resource group in which to create the Application Insights resource."
  type        = string
}

variable "app_insights_name" {
  description = "The name of the Application Insights resource."
  type        = string
}

variable "app_insights_type" {
  description = "The type of Application Insights to create. Possible values include 'web', 'other', etc."
  type        = string
}

variable "app_insights_law_name" {
  description = "The name of the Log Analytics Workspace to be linked to Application Insights."
  type        = string
}

variable "app_insights_law_id" {
  description = "The ID of the Log Analytics Workspace to be linked to Application Insights."
  type        = string
}

variable "app_insights_law_sku" {
  description = "The SKU of the Log Analytics Workspace."
  type        = string
}

variable "app_insights_law_retention_in_days" {
  description = "The retention period (in days) for the Log Analytics Workspace."
  type        = number
  default     = 30
}

variable "app_insights_daily_data_cap_in_gb" {
  description = "The daily data volume cap in GB."
  type        = number
  default     = 100
}

variable "app_insights_daily_data_cap_notifications_disabled" {
  description = "Disable daily data cap notifications."
  type        = bool
  default     = false
}

variable "app_insights_sampling_percentage" {
  description = "Percentage of data sampled. Value between 0 and 100."
  type        = number
  default     = 100
}

variable "app_insights_disable_ip_masking" {
  description = "Disable IP masking for Application Insights."
  type        = bool
  default     = false
}

variable "app_insights_force_customer_storage_for_profiler" {
  description = "Force customer storage for profiler."
  type        = bool
  default     = false
}