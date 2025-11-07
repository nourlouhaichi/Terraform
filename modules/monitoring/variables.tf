# modules/monitoring/variables.tf
variable "log_analytics_name" {
  description = "Nom du Log Analytics Workspace"
  type        = string
}

variable "application_insights_name" {
  description = "Nom de l'Application Insights"
  type        = string
}

variable "resource_group_name" {
  description = "Nom du Resource Group"
  type        = string
}

variable "location" {
  description = "Région Azure"
  type        = string
}

variable "log_analytics_sku" {
  description = "SKU du Log Analytics Workspace"
  type        = string
  default     = "PerGB2018"
}

variable "retention_in_days" {
  description = "Durée de rétention des logs (en jours)"
  type        = number
  default     = 30

  validation {
    condition     = var.retention_in_days >= 30 && var.retention_in_days <= 730
    error_message = "La rétention doit être comprise entre 30 et 730 jours."
  }
}

variable "application_type" {
  description = "Type de l'Application Insights (web, other, etc.)"
  type        = string
  default     = "web"
}

variable "tags" {
  description = "Tags à appliquer aux ressources"
  type        = map(string)
  default     = {}
}