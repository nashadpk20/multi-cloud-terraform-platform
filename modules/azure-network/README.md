# Azure Network Module

Defines an Azure virtual network and private subnets in an existing resource group.

## Network behavior

Subnet default outbound internet access is disabled. The module does not create a NAT gateway, public IP, or compute resource. It does not create the resource group.

## Inputs

- `name` — virtual network name.
- `resource_group_name` — existing resource group name.
- `location` — Azure region.
- `vnet_cidr` — IPv4 address space.
- `subnets` — map of subnet names to IPv4 CIDR blocks.
- `tags` — common tags applied to the virtual network.

## Outputs

- `vnet_id`
- `vnet_address_space`
- `subnet_ids`

This module is source configuration only. Do not configure cloud credentials or run `tofu apply` in Sprint 1.
