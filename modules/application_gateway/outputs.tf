# modules/application_gateway/outputs.tf
output "id" {
  description = "ID of the Application Gateway"
  value       = azurerm_application_gateway.agw.id
}

output "name" {
  description = "Name of the Application Gateway"
  value       = azurerm_application_gateway.agw.name
}

output "application_gateway_id" {
  description = "ID de l'Application Gateway (pour les dépendances externes)"
  value       = azurerm_application_gateway.agw.id
}

output "public_ip_address" {
  description = "Adresse IP publique de l'Application Gateway"
  value       = azurerm_application_gateway.agw.frontend_ip_configuration[0].public_ip_address
}
