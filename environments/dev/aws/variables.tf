variable "aws_region" {
  description = "AWS region for the development environment."
  type        = string
}

variable "network_name" {
  description = "Name prefix for the development network."
  type        = string
}

variable "vpc_cidr" {
  description = "IPv4 CIDR block for the development VPC."
  type        = string
}

variable "private_subnets" {
  description = "Private subnet definitions keyed by a stable subnet name."
  type = map(object({
    availability_zone = string
    cidr_block        = string
  }))
}

variable "tags" {
  description = "Common tags for cost ownership and resource management."
  type        = map(string)
  default     = {}
}
