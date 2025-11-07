# modules/dns/outputs.tf
output "dns_zone_id" {
  description = "ID de la zone DNS"
  value       = azurerm_dns_zone.this.id
}

output "dns_zone_name" {
  description = "Nom de la zone DNS"
  value       = azurerm_dns_zone.this.name
}

output "name_servers" {
  description = "Serveurs de noms associés à la zone DNS"
  value       = azurerm_dns_zone.this.name_servers
}