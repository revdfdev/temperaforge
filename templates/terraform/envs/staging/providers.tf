variable "kubeconfig" {
  description = "Path to the kubeconfig for the cluster."
  type        = string
  default     = "~/.kube/config"
}

variable "kube_context" {
  description = "kubeconfig context to use."
  type        = string
}

provider "kubernetes" {
  config_path    = var.kubeconfig
  config_context = var.kube_context
}
