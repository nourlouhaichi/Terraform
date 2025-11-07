# modules/resource-group/outputs.tf
output "name" {
  description = "Nom du Resource Group"
  value       = azurerm_resource_group.this.name
}

output "location" {
  description = "Localisation du Resource Group"
  value       = azurerm_resource_group.this.location
}

output "id" {
  description = "ID du Resource Group"
  value       = azurerm_resource_group.this.id
}