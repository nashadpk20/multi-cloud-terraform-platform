variable "location" {
  description = "Azure region for the development environment."
  type        = string
}

variable "resource_group_name" {
  description = "Name for the development resource group."
  type        = string
}

variable "vnet_name" {
  description = "Name for the development virtual network."
  type        = string
}

variable "vnet_cidr" {
  description = "IPv4 CIDR block for the development virtual network."
  type        = string
}

variable "subnets" {
  description = "Subnet definitions keyed by subnet name."
  type = map(object({
    cidr_block = string
  }))
}

variable "tags" {
  description = "Common tags for cost ownership and resource management."
  type        = map(string)
  default     = {}
}
