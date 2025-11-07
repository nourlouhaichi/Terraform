# modules/helm/main.tf
terraform {
  required_providers {
    helm = {
      source  = "hashicorp/helm"
      version = "~> 2.0"
    }
  }
}

resource "helm_release" "agic" {
  name       = "agic"
  repository = "https://appgwingress.blob.core.windows.net/ingress-azure-helm-package/"
  chart      = "ingress-azure"
  version    = var.chart_version

  namespace        = var.namespace
  create_namespace = false

  set {
    name  = "appgw.subscriptionId"
    value = var.subscription_id
  }

  set {
    name  = "appgw.resourceGroup"
    value = var.resource_group_name
  }

  set {
    name  = "appgw.name"
    value = var.application_gateway_name
  }

  set {
    name  = "appgw.usePrivateIP"
    value = tostring(var.use_private_ip)
  }

  set {
    name  = "armAuth.type"
    value = "msi"
  }

  set {
    name  = "armAuth.identityResourceID"
    value = var.aks_identity_resource_id
  }

  set {
    name  = "armAuth.identityClientID"
    value = var.aks_identity_client_id
  }
}