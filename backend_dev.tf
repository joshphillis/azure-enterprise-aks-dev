terraform {
  backend "azurerm" {
    resource_group_name  = "rg-tfstate-aks-dev"
    storage_account_name = "sttfstateaksdev01"
    container_name       = "tfstate"
    key                  = "aks-workload-dev.tfstate"
  }
}