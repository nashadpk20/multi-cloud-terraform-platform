project_id   = "example-project-id"
region       = "us-central1"
network_name = "mctp-dev"

subnets = {
  private-a = "10.40.1.0/24"
  private-b = "10.40.2.0/24"
}


labels = {
  project         = "multi-cloud-terraform-platform"
  environment     = "dev"
  managed_by      = "opentofu"
  owner           = "portfolio-maintainer"
  cost_center     = "portfolio"
  expiration_date = "2027-12-01"
}
