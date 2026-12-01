variable "name" {
  description = "Name prefix for the VPC and its private subnets."
  type        = string
}

variable "vpc_cidr" {
  description = "IPv4 CIDR block for the VPC."
  type        = string

  validation {
    condition     = can(cidrnetmask(var.vpc_cidr))
    error_message = "vpc_cidr must be a valid IPv4 CIDR block."
  }
}

variable "private_subnets" {
  description = "Private subnet definitions keyed by a stable subnet name."
  type = map(object({
    availability_zone = string
    cidr_block        = string
  }))

  validation {
    condition     = length(var.private_subnets) >= 2
    error_message = "Define at least two private subnets for multi-AZ development."
  }

  validation {
    condition = length(toset([
      for subnet in values(var.private_subnets) : subnet.availability_zone
    ])) == length(var.private_subnets)
    error_message = "Each private subnet must use a distinct availability zone."
  }

  validation {
    condition = alltrue([
      for subnet in values(var.private_subnets) : can(cidrnetmask(subnet.cidr_block))
    ])
    error_message = "Every private subnet cidr_block must be a valid IPv4 CIDR block."
  }
}

variable "tags" {
  description = "Common tags to apply to the VPC and private subnets."
  type        = map(string)
  default     = {}
}
