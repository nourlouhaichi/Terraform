# modules/aks/outputs.tf
output "cluster_id" {
  description = "ID du cluster AKS"
  value       = azurerm_kubernetes_cluster.this.id
}

output "cluster_name" {
  description = "Nom du cluster AKS"
  value       = azurerm_kubernetes_cluster.this.name
}

output "cluster_fqdn" {
  description = "FQDN du cluster AKS"
  value       = azurerm_kubernetes_cluster.this.fqdn
}

output "kubelet_identity_object_id" {
  description = "Object ID de l'identité kubelet"
  value       = azurerm_kubernetes_cluster.this.kubelet_identity[0].object_id
}

output "kubelet_identity_client_id" {
  description = "Client ID de l'identité kubelet"
  value       = azurerm_kubernetes_cluster.this.kubelet_identity[0].client_id
}

output "kubelet_identity_resource_id" {
  description = "Resource ID de l'identité kubelet"
  value       = azurerm_kubernetes_cluster.this.kubelet_identity[0].user_assigned_identity_id
}

output "kube_config" {
  description = "Configuration Kubernetes (raw)"
  value       = [
    {
      host                   = azurerm_kubernetes_cluster.this.kube_config[0].host
      client_certificate     = azurerm_kubernetes_cluster.this.kube_config[0].client_certificate
      client_key             = azurerm_kubernetes_cluster.this.kube_config[0].client_key
      cluster_ca_certificate = azurerm_kubernetes_cluster.this.kube_config[0].cluster_ca_certificate
    }
  ]
  sensitive = true
}