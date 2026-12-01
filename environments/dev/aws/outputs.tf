output "vpc_id" {
  description = "ID of the development VPC."
  value       = module.network.vpc_id
}

output "private_subnet_ids" {
  description = "Private subnet IDs keyed by subnet name."
  value       = module.network.private_subnet_ids
}
