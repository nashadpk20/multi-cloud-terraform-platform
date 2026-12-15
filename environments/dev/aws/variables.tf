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
  validation {
    condition = alltrue([
      for key in ["Project", "Environment", "ManagedBy", "Owner", "CostCenter", "ExpirationDate"] :
      contains(keys(var.tags), key) && length(trimspace(lookup(var.tags, key, ""))) > 0
    ]) && can(regex("^[0-9]{4}-[0-9]{2}-[0-9]{2}$", lookup(var.tags, "ExpirationDate", "")))
    error_message = "tags must include non-empty Project, Environment, ManagedBy, Owner, CostCenter, and ExpirationDate values; ExpirationDate must use YYYY-MM-DD."
  }
}
