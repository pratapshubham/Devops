terraform {
  backend "azurerm" {
    resource_group_name  = "shubham_rg"
    storage_account_name = "shubhamstacc001"
    container_name       = "tfstate"
    key                  = "terraform.tfstate"
  }
}
