resource "azurerm_virtual_network" "this" {
  name                = var.name
  resource_group_name = var.resource_group_name
  location            = var.location
  address_space       = [var.vnet_cidr]

  tags = merge(var.tags, {
    Project = lookup(var.tags, "Project", "multi-cloud-terraform-platform")
  })
}

resource "azurerm_subnet" "private" {
  for_each = var.subnets

  name                            = each.key
  resource_group_name             = var.resource_group_name
  virtual_network_name            = azurerm_virtual_network.this.name
  address_prefixes                = [each.value.cidr_block]
  default_outbound_access_enabled = false
}

resource "azurerm_network_security_group" "private" {
  for_each = var.subnets

  name                = "${var.name}-${each.key}-nsg"
  location            = var.location
  resource_group_name = var.resource_group_name

  tags = merge(var.tags, {
    Project = lookup(var.tags, "Project", "multi-cloud-terraform-platform")
  })
}

resource "azurerm_subnet_network_security_group_association" "private" {
  for_each = var.subnets

  subnet_id                 = azurerm_subnet.private[each.key].id
  network_security_group_id = azurerm_network_security_group.private[each.key].id
}
