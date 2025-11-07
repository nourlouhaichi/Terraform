# modules/public_ip/outputs.tf
output "id" {
  description = "ID of the public IP"
  value       = azurerm_public_ip.pip.id
}

output "ip_address" {
  description = "IP address of the public IP"
  value       = azurerm_public_ip.pip.ip_address
}

output "fqdn" {
  description = "FQDN of the public IP (only for DNS-enabled)"
  value       = azurerm_public_ip.pip.fqdn
}