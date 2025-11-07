# modules/public_ip/variables.tf
variable "name" {
  description = "Name of the Public IP"
  type        = string
}

variable "resource_group_name" {
  description = "Name of the Resource Group"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "allocation_method" {
  description = "Allocation method for the Public IP (Static or Dynamic)"
  type        = string
  default     = "Static"
}

variable "sku" {
  description = "SKU of the Public IP (Basic or Standard)"
  type        = string
  default     = "Standard"
}

variable "tags" {
  description = "Tags to apply to the Public IP"
  type        = map(string)
  default     = {}
}