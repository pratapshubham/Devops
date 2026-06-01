terraform {
  required_providers {
    azurerm = {
      version = "~> 4.0"
      source  = "hashicorp/azurerm"
    }
  }
}

provider "azurerm" {
  subscription_id = "4b90405d-d1a2-4204-9f53-3ecf881a4785"

  features {}
}

resource "azurerm_resource_group" "shubham_rg" {
  name     = "shubham_rg"
  location = "West Europe"
}
resource "azurerm_storage_account" "shubham_storage" {
  name                     = "shubhamstacc001"
  resource_group_name      = azurerm_resource_group.shubham_rg.name
  location                 = azurerm_resource_group.shubham_rg.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
  account_kind             = "StorageV2"
  access_tier              = "Hot"

  allow_blob_public_access = false
  enable_https_traffic_only = true
}

resource "azurerm_storage_container" "shubham_container" {
  name                  = "tfstate"
  storage_account_name  = azurerm_storage_account.shubham_storage.name
  container_access_type = "private"
}
resource "azurerm_resource_group" "shubham_rg_net" {
  name     = "shubham_rg_vnet"
  location = "West Europe"
}