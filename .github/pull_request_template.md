## Summary

Describe the change and why it is needed.

## Review checklist

- [ ] No cloud credentials, secrets, state files, or real `.tfvars` files are included.
- [ ] `tofu fmt -check -recursive` passes.
- [ ] `tofu validate -var-file=dev.example.tfvars` passes for each changed cloud environment.
- [ ] No cloud resources were created for this local-only project change.
- [ ] Cost ownership and cleanup are documented if billable resources are proposed.
- [ ] Related documentation is updated.
