# modules/key-vault/outputs.tf
output "vault_id" {
  description = "ID du Key Vault"
  value       = azurerm_key_vault.this.id
}

output "vault_uri" {
  description = "URI du Key Vault"
  value       = azurerm_key_vault.this.vault_uri
}

output "db_password" {
  description = "Mot de passe de la base de données stocké dans le secret"
  value       = azurerm_key_vault_secret.db_password.value
  sensitive   = true
}