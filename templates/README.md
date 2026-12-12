# Project templates

TemperaForge ships templates as starting points. They are examples, not production defaults.

| Directory | Purpose |
|---|---|
| `common/` | Project facts in `AGENTS.md`, Claude entry point and optional `.agents/` knowledge layout |
| `go/` | Go HTTP service scaffold, module/bootstrap separation and layering check |
| `rust/` | Cargo workspace with app/core crate separation and dependency check |
| `flutter/` | Flutter analysis configuration, import-boundary check and optional hooks |
| `react/` | React/TypeScript deployment and ESLint boundary configuration |
| `android/base/` | Shared Android Gradle configuration and app structure |
| `android/compose/` | Jetpack Compose UI variant |
| `android/views/` | Android Views UI variant |
| `gitops/` | Kustomize base and staging/production overlays with example CI and secret-sealing workflow |
| `terraform/` | Separate staging/production roots and a reusable environment module |

## Generate

Use `bin/new-project`. Android requires an explicit UI choice:

```sh
bin/new-project android ./my-app --ui compose
bin/new-project android ./my-app --ui views
```

Use `--deploy` to add `k8s/` and `terraform/` scaffolds. The generator does not provision infrastructure or configure external services.

## Before use

- Replace example module/package/project names and placeholder domains.
- Configure your own registry, CI secrets, GitOps repository, state backend and Kubernetes contexts.
- Review resource requests, security settings, network exposure and secret handling.
- Pin and update dependencies according to your project's policy.
- Run each stack's formatter, linter, tests and build.
- Never commit real credentials, private keys, Terraform state or populated secret files.

Some deployment examples reflect common Kustomize, ArgoCD, S3-compatible Terraform state and Woodpecker CI patterns. Adapt them to your environment rather than assuming those services are present.
