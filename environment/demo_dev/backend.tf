terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.56.0"
    }
  }
  backend "azurerm" {
    resource_group_name  = "demo-dev-rg"
    storage_account_name = "demodevtfstate"
    container_name       = "tfstate"
    key                  = "demo-dev.terraform.tfstate"
  }
}
