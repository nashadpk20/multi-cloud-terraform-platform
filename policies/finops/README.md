# FinOps Policy

## Scope

This policy sets cost visibility requirements for future infrastructure examples. Sprint 1 remains local-only: do not create cloud resources or use cloud credentials.

## Resource ownership metadata

Future billable resources should carry provider-appropriate equivalents of these fields:

| Field | Purpose | Example |
|---|---|---|
| `Project` | Portfolio project ownership | `multi-cloud-terraform-platform` |
| `Environment` | Lifecycle and cost grouping | `dev` or `prod` |
| `ManagedBy` | Identifies the infrastructure tool | `opentofu` |
| `Owner` | Identifies the responsible team or role | `portfolio-maintainer` |
| `CostCenter` | Groups costs for reporting | `portfolio` |
| `ExpirationDate` | Marks temporary resources for cleanup | `YYYY-MM-DD` |

Provider naming and capitalization can differ. Keep the meaning consistent across AWS tags, Azure tags, and Google Cloud labels.

## Cost review requirements

Before any future deployment is considered:

1. Identify the resources that could incur charges.
2. Record the estimate source and date.
3. Set a budget or alert where the provider supports it.
4. Include an owner and cleanup plan for temporary resources.
5. Review the plan and expected cost before deployment.

An estimate or budget alert does not guarantee that spending will stay within a limit. Deployment remains outside the current zero-budget scope.

## Automated checks

- AWS and Azure development configurations require non-empty `Project`, `Environment`, `ManagedBy`, `Owner`, `CostCenter`, and `ExpirationDate` tags.
- `ExpirationDate` must be a real date in `YYYY-MM-DD` format and later than the current UTC date. The CI FinOps check enforces both rules; a reviewer must confirm the chosen date is appropriate.
- Google Cloud uses lowercase equivalents: `project`, `environment`, `managed_by`, `owner`, `cost_center`, and `expiration_date`. The provider applies these as default labels to resource types that support labels.
- The CI validation jobs check these requirements using the committed example variable files.
- Checkov scans Terraform in CI. Its AWS and Google Cloud flow-log findings are skipped with reasons in the resource definitions because log ingestion and telemetry can incur charges. Revisit those exceptions after estimating cost and setting a budget.

These checks inspect configuration only. They do not create cloud resources or require cloud credentials.
