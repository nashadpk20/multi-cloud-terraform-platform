# AWS Network Module

Creates a VPC and isolated private subnets across distinct availability zones.

## Network behavior

The module does not create an internet gateway, NAT gateway, route table rules, public IPs, or compute resources. The subnets have only the VPC's local route, so workloads placed in them do not get internet access through this module.

## Inputs

- `name` — name prefix for the VPC and subnets.
- `vpc_cidr` — IPv4 CIDR block for the VPC.
- `private_subnets` — map of subnet names to availability zone and CIDR block.
- `tags` — common AWS tags, including the FinOps fields where applicable.

## Outputs

- `vpc_id`
- `vpc_cidr`
- `private_subnet_ids`

This module is source configuration only. Sprint 1 is local-only: do not configure cloud credentials or run `tofu apply`.
