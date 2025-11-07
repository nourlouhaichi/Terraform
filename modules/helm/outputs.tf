# modules/helm/outputs.tf
output "agic_release_name" {
  description = "Name of the AGIC Helm release"
  value       = helm_release.agic.name
}

output "agic_namespace" {
  description = "Namespace of the AGIC Helm release"
  value       = helm_release.agic.namespace
}