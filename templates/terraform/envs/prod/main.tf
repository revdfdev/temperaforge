module "app" {
  source = "../../modules/project-env"

  name      = "example-app"
  env       = "prod"
  namespace = "example-prod"
  repo_url  = "git@github.com:example-org/example-app.git"
  path      = "k8s/overlays/prod"
  prune     = false
}
