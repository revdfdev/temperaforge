# Terraform

Terraform owns each environment's place in the cluster: its namespace and the ArgoCD
Application that deploys `k8s/overlays/<env>`. ArgoCD owns everything inside the namespace.

## Layout
- `modules/project-env/` creates one environment: namespace + ArgoCD Application.
- `envs/<env>/` is one root per environment, each with its own state file, so a staging
  change can never touch prod.
- State lives in the S3-compatible bucket named in `envs/<env>/backend.tf`, with lockfile locking.
  Credentials come from `AWS_ACCESS_KEY_ID` / `AWS_SECRET_ACCESS_KEY`, never from files.

## Rules
- `terraform fmt -check`, `terraform validate` and `terraform plan` run in CI. `apply` runs only
  by hand, after the plan is shown and approved.
- Change infrastructure only through Terraform. If something was changed by hand, import it
  or revert it; never let state and reality drift.
- Commit `.terraform.lock.hcl`. Never commit state, `*.tfvars` with real values, or credentials.
- Pin provider versions in `versions.tf`; upgrade them as a change of their own.
- The servers themselves are not managed here yet. Adding them (Hostinger provider) is a
  separate, planned change.
