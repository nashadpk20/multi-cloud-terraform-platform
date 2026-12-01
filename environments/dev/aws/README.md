# AWS Development Environment

Calls the reusable AWS network module to define a VPC with isolated private subnets.

`dev.example.tfvars` contains example values only. Choose a region and matching availability zones before using this configuration. Do not put credentials or secrets in variable files.

This configuration is not deployed. Sprint 1 remains local-only: do not configure cloud credentials or run `tofu init`, `tofu plan`, or `tofu apply`.
