# outputs.tf - Sorties principales
output "resource_group_name" {
  description = "Nom du Resource Group"
  value       = module.resource_group.name
}

output "aks_cluster_name" {
  description = "Nom du cluster AKS"
  value       = module.aks.cluster_name
}

output "aks_cluster_fqdn" {
  description = "FQDN du cluster AKS"
  value       = module.aks.cluster_fqdn
}

output "container_registry_login_server" {
  description = "Serveur de connexion du Container Registry"
  value       = module.container_registry.login_server
}

output "sql_server_fqdn" {
  description = "FQDN du serveur SQL"
  value       = module.sql_server.server_fqdn
}

output "application_gateway_public_ip" {
  description = "Adresse IP publique de l'Application Gateway"
  value       = module.public_ip.public_ips["agw"].ip_address
}

output "key_vault_uri" {
  description = "URI du Key Vault"
  value       = module.key_vault.vault_uri
}

output "dns_zone_name_servers" {
  description = "Serveurs de noms de la zone DNS"
  value       = module.dns.name_servers
}

output "log_analytics_workspace_id" {
  description = "ID du workspace Log Analytics"
  value       = module.monitoring.log_analytics_workspace_id
}

output "application_insights_instrumentation_key" {
  description = "Clé d'instrumentation Application Insights"
  value       = module.monitoring.application_insights_instrumentation_key
  sensitive   = true
}
