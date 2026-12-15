# CI Troubleshooting

Use this guide when a required GitHub Actions check fails. Fix the cause on your feature branch, then push the update and let the pull request checks run again.

These checks inspect repository files only. Do not add cloud credentials, run `tofu plan` or `tofu apply`, or create cloud resources to troubleshoot a failure.

## Formatting

The Formatting job runs `tofu fmt -check -recursive`.

If formatting fails, run `tofu fmt -recursive` from the repository root. Review the resulting changes, commit them on your feature branch, and push again.

## OpenTofu validation

Each development environment is initialized without a backend and validated using its committed example variable file.

To reproduce a failure, enter the affected environment directory and run:

- `tofu init -backend=false`
- `tofu validate -var-file=dev.example.tfvars`

Check the reported file and line. Fix the configuration or example inputs, then rerun validation. These commands do not provision resources or need cloud credentials.

## Checkov security scan

Checkov scans Terraform configuration for security issues. Review the failed check and the resource named in its output.

Fix the configuration when practical. If a finding is intentionally deferred, document a specific reason next to the affected resource. Flow-log checks are currently deferred because log ingestion and storage may incur charges; revisit those skips during a future cost review.

## GitHub Actions workflow audit

The security job runs zizmor against `.github/workflows/`. Review each finding in the job log and follow the linked audit guidance. Fix the workflow when practical instead of suppressing a finding.

For an `artipacked` finding, set `persist-credentials: false` on checkout steps when later steps do not need authenticated Git operations. Use a narrow, documented exception if a workflow truly needs persisted credentials.

## Gitleaks secret scan

Gitleaks scans repository history for credential-like values.

Never paste a detected value into an issue, chat, or pull request. If it is a real credential, revoke or rotate it promptly. Removing the value from the current file does not remove it from older Git history.

If the finding appears to be a false positive, review it carefully and use only a narrow, documented exception. Do not broadly disable secret scanning to make a check pass.

## FinOps metadata and expiration dates

The FinOps check requires the example configurations to include the required ownership metadata and a valid expiration date in `YYYY-MM-DD` format. The expiration date must be later than the current UTC date.

Update the example inputs when a value is missing or the expiration date has passed. The date check is a review reminder; it does not set a cloud budget or prevent spending.

## Network CIDR ranges

The network check reads the committed example variable files.

- AWS subnet ranges must fit inside the VPC range.
- Azure subnet ranges must fit inside the VNet range.
- Subnet ranges must be valid IPv4 networks and must not overlap.
- Google Cloud VPC networks do not have one parent CIDR in these examples, so the check verifies that their subnet ranges do not overlap.

Correct the example ranges if the check reports an error.

## After fixing a failure

Run the relevant local check, review the changed files, and push the fix to your feature branch. Merge only after all required pull request checks pass.
