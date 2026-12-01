variable "name" {
  description = "Name of the virtual network."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the existing resource group for the network."
  type        = string
}

variable "location" {
  description = "Azure region for the virtual network."
  type        = string
}

variable "vnet_cidr" {
  description = "IPv4 CIDR block for the virtual network."
  type        = string

  validation {
    condition     = can(cidrnetmask(var.vnet_cidr))
    error_message = "vnet_cidr must be a valid IPv4 CIDR block."
  }
}

variable "subnets" {
  description = "Subnet definitions keyed by subnet name."
  type = map(object({
    cidr_block = string
  }))

  validation {
    condition     = length(var.subnets) >= 2
    error_message = "Define at least two subnets for the development network."
  }

  validation {
    condition = alltrue([
      for subnet in values(var.subnets) : can(cidrnetmask(subnet.cidr_block))
    ])
    error_message = "Every subnet cidr_block must be a valid IPv4 CIDR block."
  }
}

variable "tags" {
  description = "Common tags to apply to the virtual network."
  type        = map(string)
  default     = {}
}
