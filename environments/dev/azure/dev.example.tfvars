location            = "East US"
resource_group_name = "mctp-dev-rg"
vnet_name           = "mctp-dev-vnet"
vnet_cidr           = "10.30.0.0/16"

subnets = {
  private_a = {
    cidr_block = "10.30.1.0/24"
  }
  private_b = {
    cidr_block = "10.30.2.0/24"
  }
}

tags = {
  Project        = "multi-cloud-terraform-platform"
  Environment    = "dev"
  ManagedBy      = "opentofu"
  Owner          = "portfolio-maintainer"
  CostCenter     = "portfolio"
  ExpirationDate = "2027-12-01"
}
