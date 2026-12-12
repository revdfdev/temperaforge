resource "kubernetes_namespace_v1" "this" {
  metadata {
    name = var.namespace
    labels = {
      "app.kubernetes.io/part-of" = var.name
      "environment"               = var.env
    }
  }
}

resource "kubernetes_manifest" "application" {
  manifest = {
    apiVersion = "argoproj.io/v1alpha1"
    kind       = "Application"
    metadata = {
      name       = "${var.name}-${var.env}"
      namespace  = var.argocd_namespace
      finalizers = ["resources-finalizer.argocd.argoproj.io"]
    }
    spec = {
      project = var.argocd_project
      source = {
        repoURL        = var.repo_url
        targetRevision = var.target_revision
        path           = var.path
      }
      destination = {
        server    = "https://kubernetes.default.svc"
        namespace = var.namespace
      }
      syncPolicy = {
        automated = {
          prune    = var.prune
          selfHeal = true
        }
      }
    }
  }

  depends_on = [kubernetes_namespace_v1.this]
}
