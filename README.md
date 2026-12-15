# Multi-Cloud Terraform Platform

A portfolio project for practicing multi-cloud infrastructure as code, security checks, and FinOps workflows with OpenTofu.

## Goals

- Organize reusable infrastructure modules for AWS, Azure, and Google Cloud.
- Add local formatting and validation workflows.
- Document security and cost controls before any deployment workflow is considered.

## Repository layout

- `environments/` — environment-specific configuration, organized by cloud.
- `modules/` — reusable cloud and shared modules.
- `policies/` — security and policy checks.
- `scripts/` — local helper scripts.
- `tests/validation/` — configuration validation checks.
- `docs/` — architecture decisions, runbooks, and project documentation.
- `.github/workflows/` — future CI workflows.

## Cost and security guardrails

This repository is for local development and validation. Do not run `tofu apply` or create cloud resources as part of this portfolio setup. Do not store cloud credentials, secrets, Terraform/OpenTofu state, or real `.tfvars` files in Git. Commit only reviewed example configuration files.

## Status

AWS, Azure, and Google Cloud development network examples are configured. GitHub Actions checks formatting, validates configurations, and scans Terraform with Checkov. FinOps metadata is required in example inputs. No cloud resources have been provisioned.
