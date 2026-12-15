# Platform Architecture

## Purpose

This portfolio demonstrates multi-cloud infrastructure as code, CI checks, security practices, and FinOps controls with OpenTofu. It uses example development configurations for AWS, Azure, and Google Cloud.

## Repository structure

- `environments/dev/{aws,azure,gcp}/` contains the example environment configurations.
- `modules/` contains reusable cloud network modules.
- `policies/` documents FinOps and security requirements.
- `scripts/` contains local validation helpers.
- `.github/workflows/` contains repository automation.
- `docs/` contains architecture notes and runbooks.

## Validation and delivery flow

```mermaid
flowchart LR
    subgraph Repo["Repository"]
        AWS["AWS dev configuration"] --> AWSMod["AWS network module"]
        Azure["Azure dev configuration"] --> AzureMod["Azure network module"]
        GCP["GCP dev configuration"] --> GCPMod["GCP network module"]
        Local["scripts/validate-local.sh"]
    end

    subgraph LocalChecks["Local checks"]
        FinOpsLocal["FinOps metadata and expiry"]
        CIDRLocal["CIDR containment and overlap"]
        FormatLocal["OpenTofu formatting"]
        ValidateLocal["Backend-free validation for each cloud"]
    end

    subgraph Actions["GitHub Actions"]
        FormatJob["Formatting job<br/>Formatting, FinOps, and CIDR checks"]
        ValidateJobs["Validation jobs<br/>AWS, Azure, and GCP"]
        SecurityJob["Security job<br/>Checkov and Gitleaks"]
    end

    PRGate["Required pull request checks"]

    Local --> FinOpsLocal
    Local --> CIDRLocal
    Local --> FormatLocal
    Local --> ValidateLocal

    Repo --> Actions
    Actions --> FormatJob
    Actions --> ValidateJobs
    Actions --> SecurityJob

    FormatJob --> PRGate
    ValidateJobs --> PRGate
    SecurityJob --> PRGate
```

The local helper runs FinOps, CIDR, formatting, and OpenTofu validation checks. GitHub Actions runs the corresponding checks for pull requests and pushes to `master`. Required checks must pass before a pull request can merge.

## Security and FinOps controls

- AWS and Azure example inputs require ownership metadata and a future expiration date.
- Google Cloud example inputs use provider-supported default labels.
- Network checks verify that AWS and Azure subnets fit inside their parent network ranges, and that example subnets do not overlap.
- Checkov scans Terraform configuration; Gitleaks scans repository history for credential-like values.
- Flow-log checks are deferred until ingestion and storage costs can be reviewed.

## Operating boundary

This project remains local and CI-only. Do not add cloud credentials, run `tofu plan` or `tofu apply`, or create cloud resources. OpenTofu validation initializes without a backend and uses only the committed example variable files. No cloud resources have been provisioned.
