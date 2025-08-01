output "argocd_namespace" {
  description = "ArgoCD namespace"
  value       = helm_release.argocd.namespace
}

output "argocd_release_name" {
  description = "ArgoCD Helm release name"
  value       = helm_release.argocd.name
}

output "argocd_version" {
  description = "Deployed ArgoCD version"
  value       = helm_release.argocd.version
}

output "argocd_status" {
  description = "ArgoCD deployment status"
  value       = helm_release.argocd.status
}

output "access_instructions" {
  description = "Instructions to access ArgoCD"
  value = <<EOF
To access ArgoCD:

1. Port forward the ArgoCD server:
   kubectl port-forward svc/argocd-server -n ${helm_release.argocd.namespace} 8080:80

2. Get the initial admin password:
   kubectl -n ${helm_release.argocd.namespace} get secret argocd-initial-admin-secret -o jsonpath="{.data.password}" | base64 -d

3. Access ArgoCD at: http://localhost:8080
   Username: admin
   Password: (from step 2)

EOF
}
