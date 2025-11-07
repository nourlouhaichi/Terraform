# modules/key-vault/variables.tf
variable "resource_group_name" {
  description = "Nom du Resource Group"
  type        = string
}

variable "location" {
  description = "Région Azure"
  type        = string
}

variable "tenant_id" {
  description = "Tenant ID Azure"
  type        = string
}

variable "object_id" {
  description = "Object ID de l'utilisateur ou de l'identité managée"
  type        = string
}

variable "suffix" {
  description = "Suffixe aléatoire pour nommer le Key Vault de façon unique"
  type        = string
}

variable "db_password" {
  description = "Mot de passe de la base de données à stocker dans Key Vault"
  type        = string
  sensitive   = true
}

variable "tags" {
  description = "Tags à appliquer aux ressources"
  type        = map(string)
  default     = {}
}