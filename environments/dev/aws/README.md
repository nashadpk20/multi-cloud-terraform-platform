# AWS Development Environment

Calls the reusable AWS network module to define a VPC with isolated private subnets.

`dev.example.tfvars` contains example values only. Choose a region and matching availability zones before using this configuration. Do not put credentials or secrets in variable files.

## Local validation

From this directory, `tofu init -backend=false` installs the required provider without configuring a state backend. It may download the provider and create `.terraform.lock.hcl`. `tofu validate -var-file=dev.example.tfvars` checks the configuration without calling AWS APIs.

Do not configure cloud credentials or run `tofu plan` or `tofu apply`. No cloud resources should be created in Sprint 1.
