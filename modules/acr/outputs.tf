# modules/acr/outputs.tf
output "registry_id" {
  description = "ID of the Container Registry"
  value       = azurerm_container_registry.acr.id
}

output "name" {
  description = "Name of the Container Registry"
  value       = azurerm_container_registry.acr.name
}

output "login_server" {
  description = "Login server of the Container Registry"
  value       = azurerm_container_registry.acr.login_server
}

output "admin_username" {
  description = "Admin username of the Container Registry"
  value       = azurerm_container_registry.acr.admin_username
}

output "admin_password" {
  description = "Admin password of the Container Registry"
  value       = azurerm_container_registry.acr.admin_password
  sensitive   = true
}