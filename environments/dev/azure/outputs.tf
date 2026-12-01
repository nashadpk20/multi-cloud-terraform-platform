output "resource_group_name" {
  description = "Name of the development resource group."
  value       = azurerm_resource_group.dev.name
}

output "vnet_id" {
  description = "ID of the development virtual network."
  value       = module.network.vnet_id
}

output "subnet_ids" {
  description = "Subnet IDs keyed by subnet name."
  value       = module.network.subnet_ids
}
