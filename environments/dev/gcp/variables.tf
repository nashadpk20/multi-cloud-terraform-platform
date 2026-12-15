variable "project_id" {
  description = "Google Cloud project ID for the development environment."
  type        = string
}

variable "region" {
  description = "Region for the development subnets."
  type        = string
}

variable "network_name" {
  description = "Name of the development VPC network."
  type        = string
}

variable "subnets" {
  description = "Subnet CIDR blocks keyed by subnet name."
  type        = map(string)
}


variable "labels" {
  description = "Default cost and ownership labels for Google resources that support labels."
  type        = map(string)

  validation {
    condition = alltrue([
      for key in ["project", "environment", "managed_by", "owner", "cost_center", "expiration_date"] :
      contains(keys(var.labels), key) && length(trimspace(lookup(var.labels, key, ""))) > 0
    ]) && can(regex("^[0-9]{4}-[0-9]{2}-[0-9]{2}$", lookup(var.labels, "expiration_date", "")))
    error_message = "labels must include non-empty project, environment, managed_by, owner, cost_center, and expiration_date values; expiration_date must use YYYY-MM-DD."
  }
}
