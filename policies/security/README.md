# Security Checks

The GitHub Actions security job runs Checkov against the Terraform configuration and Gitleaks against the repository's Git history. It also runs zizmor against the GitHub Actions workflows.

Gitleaks helps detect credentials accidentally committed to the repository. It does not guarantee that no secrets exist. Do not commit cloud credentials, API keys, tokens, or private keys.

If a real credential is detected, revoke or rotate it promptly. Removing it from the current files does not remove it from earlier Git history.

These checks inspect repository content only. They do not require cloud credentials or create cloud resources.
