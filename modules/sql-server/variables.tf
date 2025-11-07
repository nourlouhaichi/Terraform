# modules/sql-server/variables.tf
variable "resource_group_name" {
  description = "Nom du Resource Group"
  type        = string
}

variable "location" {
  description = "Région Azure"
  type        = string
}

variable "suffix" {
  description = "Suffixe pour rendre le nom unique"
  type        = string
}

variable "admin_login" {
  description = "Login administrateur SQL"
  type        = string
  default     = "sqladminuser"
}

variable "admin_password" {
  description = "Mot de passe administrateur SQL"
  type        = string
  sensitive   = true
}

variable "database_size_gb" {
  description = "Taille des bases de données en GB"
  type        = number
  default     = 5
}

variable "database_sku" {
  description = "SKU des bases de données"
  type        = string
  default     = "S0"
}

variable "tags" {
  description = "Tags à appliquer aux ressources"
  type        = map(string)
  default     = {}
}