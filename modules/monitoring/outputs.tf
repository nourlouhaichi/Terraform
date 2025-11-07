# modules/monitoring/outputs.tf
output "log_analytics_workspace_id" {
  description = "ID du Log Analytics Workspace"
  value       = azurerm_log_analytics_workspace.logs.id
}

output "log_analytics_workspace_name" {
  description = "Nom du Log Analytics Workspace"
  value       = azurerm_log_analytics_workspace.logs.name
}

output "application_insights_id" {
  description = "ID de l'Application Insights"
  value       = azurerm_application_insights.insights.id
}

output "application_insights_name" {
  description = "Nom de l'Application Insights"
  value       = azurerm_application_insights.insights.name
}

output "application_insights_connection_string" {
  description = "Chaîne de connexion à l'Application Insights"
  value       = azurerm_application_insights.insights.connection_string
  sensitive   = true
}

output "application_insights_instrumentation_key" {
  description = "Clé d'instrumentation Application Insights"
  value       = azurerm_application_insights.insights.instrumentation_key
  sensitive   = true
}