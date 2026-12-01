resource "azurerm_resource_group" "dev" {
  name     = var.resource_group_name
  location = var.location
  tags     = var.tags
}

module "network" {
  source = "../../../modules/azure-network"

  name                = var.vnet_name
  resource_group_name = azurerm_resource_group.dev.name
  location            = azurerm_resource_group.dev.location
  vnet_cidr           = var.vnet_cidr
  subnets             = var.subnets
  tags                = var.tags
}
