# modules/security/main.tf
resource "azurerm_security_center_subscription_pricing" "sql_defender" {
  tier          = var.defender_settings.sql_servers
  resource_type = "SqlServers"
}

resource "azurerm_security_center_subscription_pricing" "k8s_defender" {
  tier          = var.defender_settings.kubernetes_service
  resource_type = "KubernetesService"
}

resource "azurerm_security_center_subscription_pricing" "acr_defender" {
  tier          = var.defender_settings.container_registry
  resource_type = "ContainerRegistry"
}

resource "azurerm_network_security_group" "nsg" {
  name                = "${var.project_name}-nsg"
  location            = var.location
  resource_group_name = var.resource_group_name
  tags                = var.tags
}

resource "azurerm_network_security_rule" "rules" {
  for_each = { for rule in var.nsg_rules : rule.name => rule }

  name                        = each.value.name
  priority                    = each.value.priority
  direction                   = each.value.direction
  access                      = each.value.access
  protocol                    = each.value.protocol
  source_port_range           = each.value.source_port_range
  destination_port_range      = each.value.destination_port_range
  source_address_prefix       = each.value.source_address_prefix
  destination_address_prefix  = each.value.destination_address_prefix
  resource_group_name         = var.resource_group_name
  network_security_group_name = azurerm_network_security_group.nsg.name
}

resource "azurerm_subnet_network_security_group_association" "assoc" {
  for_each = var.subnet_associations

  subnet_id                 = each.value
  network_security_group_id = azurerm_network_security_group.nsg.id
}
