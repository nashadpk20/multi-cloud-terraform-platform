# Multi-Cloud Terraform Platform

A portfolio project demonstrating multi-cloud infrastructure as code, security scanning, and cost-aware practices with OpenTofu. The AWS, Azure, and Google Cloud examples are designed for local validation and CI; they do not require cloud credentials.

## What it demonstrates

- Reusable network modules for AWS, Azure, and Google Cloud.
- Provider-specific network security controls and private subnet configuration.
- Required FinOps ownership metadata and future expiration dates.
- Automated checks for CIDR validity, subnet containment, and overlap in the committed examples.
- A protected-branch workflow using pull requests and required CI checks.

## Automated checks

GitHub Actions runs these checks on pull requests and pushes to `master`:

- OpenTofu formatting and validation of each development environment.
- Checkov scanning of Terraform configuration.
- Gitleaks scanning of repository history for accidentally committed secrets.
- zizmor auditing GitHub Actions workflows for security risks.
- FinOps metadata and expiration-date validation.
- Network CIDR validation for the example environments.

GitHub Actions are pinned to commit SHAs, and Dependabot checks weekly for dependency updates.

## Repository layout

- `environments/dev/` — example configurations for each cloud.
- `modules/` — reusable AWS, Azure, and Google Cloud network modules.
- `policies/finops/` — cost ownership and expiration-date requirements.
- `policies/security/` — security check documentation.
- `scripts/` — local FinOps and network CIDR checks.
- `docs/` — architecture notes and runbooks.
- `.github/workflows/` — formatting, validation, and security workflow.

## Run local checks

From the repository root, run `bash scripts/validate-local.sh`. It checks FinOps metadata, network CIDR ranges, OpenTofu formatting, and validates all three development environments using the committed example variable files. OpenTofu may download provider plugins during initialization. The script does not use a backend, cloud credentials, `tofu plan`, or `tofu apply`.

## Cost and security guardrails

Do not run `tofu plan` or `tofu apply`, create cloud resources, or add cloud credentials as part of this portfolio project. Keep real secrets, state files, and real `.tfvars` files out of Git; commit only reviewed example inputs.

The checks inspect repository configuration only. No cloud resources have been provisioned.
