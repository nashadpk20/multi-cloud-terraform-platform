module "network" {
  source = "../../../modules/aws-network"

  name            = var.network_name
  vpc_cidr        = var.vpc_cidr
  private_subnets = var.private_subnets
  tags            = var.tags
}
