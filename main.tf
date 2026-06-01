module "resource_group" {
  source   = "./modules/resource_group"
  name     = var.resource_group_name
  location = var.location
}

module "storage_account" {
  source              = "./modules/storage_account"
  name                = var.storage_account_name
  resource_group_name = module.resource_group.name
  location            = module.resource_group.location
}

module "storage_container" {
  source               = "./modules/storage_container"
  name                 = var.storage_container_name
  storage_account_name = module.storage_account.name
}
