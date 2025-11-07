# modules/sql-server/outputs.tf
output "server_id" {
  description = "ID du serveur SQL"
  value       = azurerm_mssql_server.this.id
}

output "server_name" {
  description = "Nom du serveur SQL"
  value       = azurerm_mssql_server.this.name
}

output "server_fqdn" {
  description = "FQDN du serveur SQL"
  value       = azurerm_mssql_server.this.fully_qualified_domain_name
}

output "book_database_id" {
  description = "ID de la base de données Book"
  value       = azurerm_mssql_database.book_db.id
}

output "review_database_id" {
  description = "ID de la base de données Review"
  value       = azurerm_mssql_database.review_db.id
}