# modules/dns/variables.tf
variable "dns_zone_name" {
  description = "Nom de la zone DNS (ex. : example.com)"
  type        = string
}

variable "resource_group_name" {
  description = "Nom du Resource Group contenant la zone DNS"
  type        = string
}

variable "a_records" {
  description = "Map des enregistrements A à créer"
  type = map(object({
    name    = string
    ttl     = number
    records = list(string)
  }))
  default = {}
}

variable "tags" {
  description = "Tags à appliquer aux ressources DNS"
  type        = map(string)
  default     = {}
}