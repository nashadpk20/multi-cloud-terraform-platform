# Platform Architecture

## Purpose

Build a portfolio platform that demonstrates multi-cloud infrastructure as code, delivery automation, security practices, and FinOps controls using OpenTofu.

## Repository boundaries

- `environments/dev/{aws,azure,gcp}/` holds development environment configuration.
- `environments/prod/{aws,azure,gcp}/` is reserved for future production examples.
- `modules/` holds reusable cloud-specific and shared components.
- `policies/` holds security and policy definitions.
- `scripts/` holds local workflow helpers.
- `.github/workflows/` is reserved for repository automation.

## Initial operating model

1. Make and review changes locally.
2. Keep credentials, state, and real variable files out of Git.
3. Use OpenTofu formatting and configuration checks during development.
4. Require explicit cost and security review before any deployment workflow is introduced.

## Zero-budget boundary

Sprint 1 is local-only. It does not require cloud credentials and must not create cloud resources. Do not run `tofu apply`. Cloud deployment, remote state, and provider authentication remain out of scope for this scaffold.

## FinOps direction

Future examples should make cost ownership visible through consistent tags or labels, document cost drivers, and include a review step before deployment. No cost estimate is a deployment approval.

## Architecture diagram

```mermaid
flowchart LR
    subgraph Repo["Portfolio repository"]
        AWS["AWS dev configuration"] --> AWSModule["AWS network module"]
        AZ["Azure dev configuration"] --> AZModule["Azure network module"]
        GCP["GCP dev configuration"] --> GCPModule["GCP network module"]
    end

    subgraph Checks["GitHub Actions"]
        Format["OpenTofu formatting check"]
        Validate["OpenTofu validation for AWS, Azure, and GCP"]
    end

    Repo --> Format
    Repo --> Validate

```
