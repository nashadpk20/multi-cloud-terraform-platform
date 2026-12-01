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
