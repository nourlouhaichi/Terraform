# variables.tf - Variables pour BookMark Infrastructure

variable "subscription_id" {
  description = "ID de souscription Azure"
  type        = string
  default     = "12345678-1234-1234-1234-123456789012"
}

variable "db_password" {
  description = "Mot de passe de la base de données SQL Server"
  type        = string
  sensitive   = true
}

variable "kubernetes_version" {
  description = "Version de Kubernetes pour le cluster AKS"
  type        = string
  default     = "1.28.5"
}

variable "project_name" {
  description = "Nom du projet"
  type        = string
  default     = "BookMark"
}

variable "environment" {
  description = "Environnement de déploiement"
  type        = string
  default     = "Production"
  validation {
    condition     = contains(["Development", "Staging", "Production"], var.environment)
    error_message = "L'environnement doit être Development, Staging ou Production."
  }
}

variable "location" {
  description = "Région Azure pour les ressources"
  type        = string
  default     = "West Europe"
}

variable "aks_node_count" {
  description = "Nombre de nœuds dans le cluster AKS"
  type        = number
  default     = 1
  validation {
    condition     = var.aks_node_count >= 1 && var.aks_node_count <= 10
    error_message = "Le nombre de nœuds doit être entre 1 et 10."
  }
}

variable "aks_vm_size" {
  description = "Taille des VMs pour les nœuds AKS"
  type        = string
  default     = "Standard_D2_v3"
}

variable "sql_sku_name" {
  description = "SKU pour les bases de données SQL"
  type        = string
  default     = "S0"
}

variable "acr_sku" {
  description = "SKU pour Azure Container Registry"
  type        = string
  default     = "Premium"
  validation {
    condition     = contains(["Basic", "Standard", "Premium"], var.acr_sku)
    error_message = "Le SKU ACR doit être Basic, Standard ou Premium."
  }
}

variable "log_analytics_retention_days" {
  description = "Nombre de jours de rétention pour Log Analytics"
  type        = number
  default     = 30
  validation {
    condition     = var.log_analytics_retention_days >= 30 && var.log_analytics_retention_days <= 730
    error_message = "La rétention doit être entre 30 et 730 jours."
  }
}

variable "enable_private_cluster" {
  description = "Activer le cluster AKS privé"
  type        = bool
  default     = true
}

variable "enable_waf" {
  description = "Activer WAF sur Application Gateway"
  type        = bool
  default     = true
}

variable "dns_zone_name" {
  description = "Nom de la zone DNS"
  type        = string
  default     = "bookmark.tn"
}

variable "additional_tags" {
  description = "Tags additionnels à appliquer aux ressources"
  type        = map(string)
  default     = {}
}

variable "tenant_id" {
  description = "Tenant ID Azure"
  type        = string
}

variable "object_id" {
  description = "Object ID d’une identité Azure (utilisateur ou managed identity)"
  type        = string
}

