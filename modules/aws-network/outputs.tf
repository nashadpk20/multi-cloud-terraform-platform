output "vpc_id" {
  description = "ID of the VPC."
  value       = aws_vpc.this.id
}

output "vpc_cidr" {
  description = "IPv4 CIDR block of the VPC."
  value       = aws_vpc.this.cidr_block
}

output "private_subnet_ids" {
  description = "Subnet IDs keyed by the names supplied in private_subnets."
  value       = { for key, subnet in aws_subnet.private : key => subnet.id }
}
