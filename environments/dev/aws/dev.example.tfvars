aws_region   = "us-east-1"
network_name = "mctp-dev"
vpc_cidr     = "10.20.0.0/16"

private_subnets = {
  subnet_a = {
    availability_zone = "us-east-1a"
    cidr_block        = "10.20.1.0/24"
  }
  subnet_b = {
    availability_zone = "us-east-1b"
    cidr_block        = "10.20.2.0/24"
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
