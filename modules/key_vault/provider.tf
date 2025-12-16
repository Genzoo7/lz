provider "azurerm" {
  features {
    key_vault {
      purge_soft_delete_on_destroy    = false # defualt
      recover_soft_deleted_key_vaults = false # defualt
    }
  }
}