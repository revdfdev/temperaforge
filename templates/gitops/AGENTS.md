# Kubernetes manifests (ArgoCD)

ArgoCD deploys whatever this folder says. Git is the only way to deploy.

## Layout
- `base/` holds what every environment shares: Deployment, Service, Ingress.
- `overlays/<env>/` holds what differs: namespace, image tag, config, sealed secret, host, replicas.
- The ArgoCD Application for each environment is created by the project's Terraform
  (`terraform/modules/project-env`), never by hand in the ArgoCD UI.

## Rules
- Deploy by committing. Never run `kubectl apply`, `rollout restart` or `set image` against an
  environment ArgoCD manages; ArgoCD reverts it.
- Images are tagged with the commit SHA. CI writes the tag into `overlays/staging`; prod moves
  only through `./promote.sh`, which is a commit you make.
- Config goes in `overlays/<env>/config.env`. Secrets go in `overlays/<env>/secret.env`
  (gitignored), sealed with `./seal.sh <env>`; only `sealed-secret.yaml` is committed.
- One host per `tls` entry in an Ingress, each with its own `secretName`: a host failing its
  certificate challenge blocks every host sharing the entry.
- Check a change renders before committing: `kubectl kustomize overlays/<env>`.
