# modules/networking/variables.tf
variable "resource_group_name" {
  description = "Nom du Resource Group"
  type        = string
}

variable "location" {
  description = "Région Azure"
  type        = string
}

variable "tags" {
  description = "Tags à appliquer aux ressources"
  type        = map(string)
  default     = {}
}
variable "project_name" {
  description = "Nom du projet"
  type        = string
}

variable "main_vnet_name" {
  description = "Nom du VNet principal"
  type        = string
}

variable "main_vnet_cidr" {
  description = "CIDR du VNet principal"
  type        = string
}

variable "agw_vnet_name" {
  description = "Nom du VNet pour Application Gateway"
  type        = string
}

variable "agw_vnet_cidr" {
  description = "CIDR du VNet pour Application Gateway"
  type        = string
}

variable "subnets" {
  description = "Configuration des sous-réseaux"
  type = map(object({
    name             = string
    address_prefixes = list(string)
    vnet_name        = string
  }))
}

