# GCP Network Module

Defines a custom-mode VPC network and private subnets in one region.

## Network behavior

The module disables automatic subnet creation, removes the default internet route when the network is created, and disables Private Google Access on its subnets. It does not create a Cloud Router, Cloud NAT, external IP, or compute resource.

## Inputs

- `project_id` — Google Cloud project ID.
- `name` — VPC network name.
- `region` — region for the subnets.
- `subnets` — map of subnet names to IPv4 CIDR blocks.

## Outputs

- `network_id`
- `network_self_link`
- `subnet_ids`

This module is source configuration only. Do not configure cloud credentials or run `tofu apply` in Sprint 1.
