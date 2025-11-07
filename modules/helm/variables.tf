# modules/helm/variables.tf
variable "subscription_id" {
  description = "Azure subscription ID"
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "application_gateway_name" {
  description = "Name of the Application Gateway"
  type        = string
}

variable "aks_identity_resource_id" {
  description = "Resource ID of the AKS managed identity"
  type        = string
}

variable "aks_identity_client_id" {
  description = "Client ID of the AKS managed identity"
  type        = string
}

variable "use_private_ip" {
  description = "Use private IP for Application Gateway"
  type        = bool
  default     = false
}

variable "chart_version" {
  description = "Version of the AGIC Helm chart"
  type        = string
  default     = "1.6.1"
}

variable "namespace" {
  description = "Kubernetes namespace for AGIC"
  type        = string
  default     = "kube-system"
}