module "network" {
  source = "../../../modules/gcp-network"

  project_id = var.project_id
  name       = var.network_name
  region     = var.region
  subnets    = var.subnets
}
