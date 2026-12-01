output "network_id" {
  description = "ID of the development VPC network."
  value       = module.network.network_id
}

output "network_self_link" {
  description = "Self link of the development VPC network."
  value       = module.network.network_self_link
}

output "subnet_ids" {
  description = "Subnet IDs keyed by subnet name."
  value       = module.network.subnet_ids
}
