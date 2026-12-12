variable "name" {
  description = "Application name, e.g. example-app."
  type        = string
}

variable "env" {
  description = "Environment name: staging or prod."
  type        = string
}

variable "namespace" {
  description = "Kubernetes namespace for this environment."
  type        = string
}

variable "repo_url" {
  description = "Git repo ArgoCD reads manifests from (service repo or central GitOps repo)."
  type        = string
}

variable "path" {
  description = "Folder in repo_url, e.g. k8s/overlays/staging or apps/<service>/overlays/staging."
  type        = string
}

variable "target_revision" {
  description = "Branch, tag or commit ArgoCD follows."
  type        = string
  default     = "main"
}

variable "prune" {
  description = "Delete cluster resources that were removed from git."
  type        = bool
  default     = true
}

variable "argocd_namespace" {
  description = "Namespace ArgoCD runs in."
  type        = string
  default     = "argocd"
}

variable "argocd_project" {
  description = "ArgoCD project the Application belongs to."
  type        = string
  default     = "default"
}
