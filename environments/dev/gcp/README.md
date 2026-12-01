# GCP Development Environment

Calls the GCP network module to define a custom-mode VPC with private subnets.

`dev.example.tfvars` contains example values only. Its project ID is not a real project ID. Do not put credentials or secrets in variable files.

For local validation, `tofu init -backend=false` installs the provider without configuring a state backend. It may download the provider and create `.terraform.lock.hcl`. `tofu validate -var-file=dev.example.tfvars` checks the configuration without calling Google Cloud APIs.

Do not configure cloud credentials or run `tofu plan` or `tofu apply`. No cloud resources should be created in Sprint 1.
