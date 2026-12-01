variable "project_id" {
  description = "Google Cloud project ID for the network."
  type        = string
}

variable "name" {
  description = "Name of the VPC network."
  type        = string
}

variable "region" {
  description = "Region for the private subnets."
  type        = string
}

variable "subnets" {
  description = "Subnet CIDR blocks keyed by subnet name."
  type        = map(string)

  validation {
    condition     = length(var.subnets) >= 2
    error_message = "Define at least two subnets for the development network."
  }

  validation {
    condition = alltrue([
      for cidr_block in values(var.subnets) : can(cidrnetmask(cidr_block))
    ])
    error_message = "Every subnet value must be a valid IPv4 CIDR block."
  }
}
