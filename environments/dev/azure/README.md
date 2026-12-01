# Azure Development Environment

Defines a development resource group and calls the Azure network module to describe a virtual network with isolated subnets.

`dev.example.tfvars` contains example values only. Choose a region before using this configuration. Do not put credentials or secrets in variable files.

For local validation, `tofu init -backend=false` installs the provider without configuring a state backend. It may download the provider and create `.terraform.lock.hcl`. `tofu validate -var-file=dev.example.tfvars` checks the configuration without calling Azure APIs.

Do not configure cloud credentials or run `tofu plan` or `tofu apply`. No cloud resources should be created in Sprint 1.
