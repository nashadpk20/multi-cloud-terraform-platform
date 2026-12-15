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
  validation {
    condition = alltrue([
      for key in ["Project", "Environment", "ManagedBy", "Owner", "CostCenter", "ExpirationDate"] :
      contains(keys(var.tags), key) && length(trimspace(lookup(var.tags, key, ""))) > 0
    ]) && can(regex("^[0-9]{4}-[0-9]{2}-[0-9]{2}$", lookup(var.tags, "ExpirationDate", "")))
    error_message = "tags must include non-empty Project, Environment, ManagedBy, Owner, CostCenter, and ExpirationDate values; ExpirationDate must use YYYY-MM-DD."
  }
}
