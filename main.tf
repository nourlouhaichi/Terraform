terraform {
  required_version = ">= 1.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~>3.0"
    }
    helm = {
      source  = "hashicorp/helm"
      version = "~> 2.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.0"
    }
  }
}

provider "azurerm" {
  subscription_id = var.subscription_id
  features {
    key_vault {
      purge_soft_delete_on_destroy    = true
      recover_soft_deleted_key_vaults = true
    }
  }
}

data "azurerm_client_config" "current" {}

resource "random_string" "suffix" {
  length  = 8
  special = false
  upper   = false
}

locals {
  common_tags = merge({
    Environment = var.environment
    Project     = var.project_name
    ManagedBy   = "Terraform"
  }, var.additional_tags)

  main_vnet_cidr = "10.0.0.0/16"
  agw_vnet_cidr  = "10.1.0.0/16"
  aks_subnet_cidr = "10.0.1.0/24"
  sql_subnet_cidr = "10.0.2.0/24"
  agw_subnet_cidr = "10.1.1.0/24"
}

module "resource_group" {
  source              = "./modules/resource-group"
  resource_group_name = var.project_name  
  location            = var.location
  tags                = local.common_tags
}

module "networking" {
  source = "./modules/networking"
  resource_group_name = module.resource_group.name
  location            = module.resource_group.location
  project_name        = var.project_name
  main_vnet_name      = "vnet-bookmark-app"
  main_vnet_cidr      = local.main_vnet_cidr
  agw_vnet_name       = "agw-vnet"
  agw_vnet_cidr       = local.agw_vnet_cidr
  subnets = {
    aks = {
      name             = "aks-subnet"
      address_prefixes = [local.aks_subnet_cidr]
      vnet_name        = "main"
    }
    sql = {
      name             = "sql-subnet"
      address_prefixes = [local.sql_subnet_cidr]
      vnet_name        = "main"
    }
    agw = {
      name             = "agw-subnet"
      address_prefixes = [local.agw_subnet_cidr]
      vnet_name        = "agw"
    }
  }
  tags = local.common_tags
}

module "security" {
  source              = "./modules/security"
  resource_group_name = module.resource_group.name
  location            = module.resource_group.location
  project_name        = var.project_name
  tags                = local.common_tags

  nsg_rules = [
    {
      name                       = "allow-http"
      priority                   = 100
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_range     = "80"
      source_address_prefix      = "*"
      destination_address_prefix = "*"
    },
    {
      name                       = "allow-https"
      priority                   = 110
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_range     = "443"
      source_address_prefix      = "*"
      destination_address_prefix = "*"
    },
    {
      name                       = "allow-sql"
      priority                   = 120
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_range     = "1433"
      source_address_prefix      = local.aks_subnet_cidr
      destination_address_prefix = local.sql_subnet_cidr
    }
  ]

  subnet_associations = {
    aks = module.networking.subnets["aks"].id
    sql = module.networking.subnets["sql"].id
  }

  defender_settings = {
    sql_servers        = "Standard"
    kubernetes_service = "Standard"
    container_registry = "Standard"
  }
}

module "public_ip" {
  source              = "./modules/public_ip"
  name                = "agw-pip"
  location            = module.resource_group.location
  resource_group_name = module.resource_group.name
  allocation_method   = "Static"
  sku                 = "Standard"
  tags                = local.common_tags
}

module "container_registry" {
  source = "./modules/acr"

  name                = "bookmarkacr${random_string.suffix.result}"  # concatène un suffixe si besoin
  resource_group_name  = module.resource_group.name
  location            = module.resource_group.location

  sku                 = "Basic"     # ou une variable si tu préfères
  admin_enabled       = true
  tags                = local.common_tags
}


module "sql_server" {
  source              = "./modules/sql-server"
  resource_group_name  = module.resource_group.name
  location             = module.resource_group.location
  suffix               = random_string.suffix.result
  admin_login          = "sqladminuser"  # Optionnel, car tu as une valeur par défaut dans variables.tf
  admin_password       = module.key_vault.secrets["db-password"]
  tags                 = local.common_tags
  # Supprime la variable 'databases' car elle n'existe pas dans le module
}

module "key-vault" {
  source              = "./modules/key-vault"
  resource_group_name = module.resource_group.name
  location            = module.resource_group.location
  tenant_id           = var.tenant_id
  object_id           = var.object_id
  suffix              = "dev01"
  db_password         = var.db_password
  tags                = local.common_tags
}



module "monitoring" {
  source = "./modules/monitoring"
  resource_group_name  = module.resource_group.name
  location             = module.resource_group.location
  log_analytics_name   = "bookmark-loganalytics"         # Obligatoire
  application_insights_name = "bookmark-appinsights"      # Obligatoire
  log_analytics_sku    = "PerGB2018"
  retention_in_days    = var.log_analytics_retention_days # ou un nombre direct (ex: 30)
  application_type     = "web"
  tags                 = local.common_tags
}


module "aks" {
  source = "./modules/aks"
  
  resource_group_name = module.resource_group.name
  location            = module.resource_group.location
  name                = "bookmark-aks"
  dns_prefix          = "bookmarkaks"
  private_cluster_enabled = var.enable_private_cluster

  default_node_pool = {
    name           = "default"
    node_count     = var.aks_node_count
    vm_size        = var.aks_vm_size
    vnet_subnet_id = module.networking.subnets["aks"].id
  }

  network_plugin            = "azure"
  load_balancer_sku         = "standard"
  log_analytics_workspace_id = module.monitoring.log_analytics_workspace_id

  container_registry_id     = module.container_registry.id  # <-- à ajouter

  tags = local.common_tags
}

module "application_gateway" {
  source              = "./modules/application_gateway"
  resource_group_name  = module.resource_group.name
  location             = module.resource_group.location
  name                 = "bookmark-agw"
  sku_name             = "WAF_v2"
  sku_tier             = "WAF_v2"
  sku_capacity         = 2
  subnet_id            = module.networking.subnets["agw"].id
  public_ip_id         = module.public_ip.public_ips["agw"].id  # <-- CORRECTION ICI
  waf_enabled          = var.enable_waf                        # booléen, ex: true
  waf_mode             = "Prevention"                         # correspond à var.waf_mode
  depends_on           = [module.networking]
  tags                 = local.common_tags
}


module "dns" {
  source = "./modules/dns"
  resource_group_name = module.resource_group.name
  dns_zone_name       = var.dns_zone_name
  a_records = {
    "@" = {
      ttl     = 300
      records = [module.public_ip.public_ips["agw"].ip_address]
    }
  }
  tags = local.common_tags
}

module "role_assignments" {
  source = "./modules/role_assignments"
  assignments = [
    {
      principal_id         = module.aks.kubelet_identity_object_id
      role_definition_name = "AcrPull"
      scope                = module.container_registry.registry_id
    },
    {
      principal_id         = module.aks.kubelet_identity_object_id
      role_definition_name = "Contributor"
      scope                = module.application_gateway.application_gateway_id
    }
  ]
}

provider "helm" {
  kubernetes {
    host                   = module.aks.kube_config.0.host
    client_certificate     = base64decode(module.aks.kube_config.0.client_certificate)
    client_key             = base64decode(module.aks.kube_config.0.client_key)
    cluster_ca_certificate = base64decode(module.aks.kube_config.0.cluster_ca_certificate)
  }
}

module "helm" {
  source = "./modules/helm"

  subscription_id            = data.azurerm_client_config.current.subscription_id
  resource_group_name        = module.resource_group.name
  application_gateway_name   = module.application_gateway.name
  aks_identity_resource_id   = module.aks.kubelet_identity_resource_id
  aks_identity_client_id     = module.aks.kubelet_identity_client_id

  # Optionnel, si tu veux changer le namespace ou la version chart
  # namespace               = "kube-system"
  # chart_version           = "1.6.1"

  depends_on = [module.aks, module.application_gateway, module.role_assignments]
}

