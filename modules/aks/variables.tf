# modules/aks/variables.tf
variable "name" {
  description = "Nom du cluster AKS"
  type        = string
}

variable "dns_prefix" {
  description = "Préfixe DNS pour le cluster AKS"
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

variable "private_cluster_enabled" {
  description = "Activer le cluster privé"
  type        = bool
  default     = true
}

variable "default_node_pool" {
  description = "Configuration du node pool AKS"
  type = object({
    name           = string
    node_count     = number
    vm_size        = string
    vnet_subnet_id = string
  })
}

variable "network_plugin" {
  description = "Plugin réseau AKS"
  type        = string
  default     = "azure"
}

variable "load_balancer_sku" {
  description = "SKU du load balancer"
  type        = string
  default     = "standard"
}

variable "log_analytics_workspace_id" {
  description = "ID du workspace Log Analytics"
  type        = string
}

variable "container_registry_id" {
  description = "ID du Container Registry"
  type        = string
}

variable "tags" {
  description = "Tags à appliquer aux ressources"
  type        = map(string)
  default     = {}
}
