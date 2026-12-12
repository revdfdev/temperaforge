module "app" {
  source = "../../modules/project-env"

  name      = "example-app"
  env       = "prod"
  namespace = "example-prod"
  repo_url  = "git@github.com:your-org/your-repo.git"
  path      = "k8s/overlays/prod"
  prune     = false
}
