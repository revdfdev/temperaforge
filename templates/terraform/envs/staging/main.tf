module "app" {
  source = "../../modules/project-env"

  name      = "example-app"
  env       = "staging"
  namespace = "example-staging"
  repo_url  = "git@github.com:example-org/example-app.git"
  path      = "k8s/overlays/staging"
  prune     = true
}
