resource "aws_vpc" "this" {
  # checkov:skip=CKV2_AWS_11: Defer VPC Flow Logs until log ingestion and storage costs are reviewed.
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = merge(var.tags, {
    Name = var.name
  })
}

resource "aws_subnet" "private" {
  for_each = var.private_subnets

  vpc_id                  = aws_vpc.this.id
  cidr_block              = each.value.cidr_block
  availability_zone       = each.value.availability_zone
  map_public_ip_on_launch = false

  tags = merge(var.tags, {
    Name    = "${var.name}-${each.key}-private"
    Network = "private"
  })
}

resource "aws_default_security_group" "this" {
  vpc_id = aws_vpc.this.id
}
