# modules/security/variables.tf

variable "resource_group_name" {
  description = "Nom du resource group"
  type        = string
}

variable "location" {
  description = "Région de déploiement"
  type        = string
}

variable "project_name" {
  description = "Nom du projet"
  type        = string
}

variable "tags" {
  description = "Tags communs"
  type        = map(string)
}

variable "nsg_rules" {
  description = "Liste des règles NSG"
  type = list(object({
    name                       = string
    priority                   = number
    direction                  = string
    access                     = string
    protocol                   = string
    source_port_range          = string
    destination_port_range     = string
    source_address_prefix      = string
    destination_address_prefix = string
  }))
}

variable "subnet_associations" {
  description = "Subnets associés au NSG"
  type        = map(string)
}

variable "defender_settings" {
  description = "Paramètres Azure Defender"
  type = object({
    sql_servers        = string
    kubernetes_service = string
    container_registry = string
  })
}