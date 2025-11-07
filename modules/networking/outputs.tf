# modules/networking/outputs.tf
output "bookmark_vnet_id" {
  description = "ID du VNet principal"
  value       = azurerm_virtual_network.bookmark_vnet.id
}

output "agw_vnet_id" {
  description = "ID du VNet pour l’Application Gateway"
  value       = azurerm_virtual_network.agw_vnet.id
}

output "aks_subnet_id" {
  description = "ID du subnet AKS"
  value       = azurerm_subnet.aks.id
}

output "sql_subnet_id" {
  description = "ID du subnet SQL"
  value       = azurerm_subnet.sql.id
}

output "agw_subnet_id" {
  description = "ID du subnet Application Gateway"
  value       = azurerm_subnet.agw.id
}

output "nsg_id" {
  description = "ID du Network Security Group"
  value       = azurerm_network_security_group.bookmark_nsg.id
}