# modules/application_gateway/variables.tf
variable "name" {
  description = "Nom de l'Application Gateway"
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

variable "subnet_id" {
  description = "ID du subnet où déployer l'Application Gateway"
  type        = string
}

variable "public_ip_id" {
  description = "ID de l'IP publique associée à l'Application Gateway"
  type        = string
}

variable "sku_name" {
  description = "Nom du SKU (WAF_v2 recommandé)"
  type        = string
  default     = "WAF_v2"
}

variable "sku_tier" {
  description = "Tier du SKU (WAF_v2 recommandé)"
  type        = string
  default     = "WAF_v2"
}

variable "sku_capacity" {
  description = "Capacité du SKU (nombre d'instances)"
  type        = number
  default     = 2
}

variable "waf_enabled" {
  description = "Activer le WAF (Web Application Firewall)"
  type        = bool
  default     = true
}

variable "waf_mode" {
  description = "Mode du WAF (Detection ou Prevention)"
  type        = string
  default     = "Prevention"
}

variable "tags" {
  description = "Tags à appliquer à l'Application Gateway"
  type        = map(string)
  default     = {}
}