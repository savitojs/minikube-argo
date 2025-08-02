variable "argocd_namespace" {
  description = "Namespace for ArgoCD installation"
  type        = string
  default     = "argocd"
}

variable "argocd_version" {
  description = "ArgoCD Helm chart version"
  type        = string
  default     = "8.2.5"
}

variable "argocd_timeout" {
  description = "Timeout for ArgoCD Helm installation in seconds"
  type        = number
  default     = 600
}

variable "server_insecure" {
  description = "Run ArgoCD server in insecure mode (for local development)"
  type        = bool
  default     = true
}
