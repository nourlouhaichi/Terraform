# modules/networking/main.tf
# VNet principal pour AKS + SQL
resource "azurerm_virtual_network" "bookmark_vnet" {
  name                = "vnet-bookmark-app"
  location            = var.location
  resource_group_name = var.resource_group_name
  address_space       = ["10.0.0.0/16"]
  tags                = var.tags
}

# Subnet AKS
resource "azurerm_subnet" "aks" {
  name                 = "aks-subnet"
  resource_group_name  = var.resource_group_name
  virtual_network_name = azurerm_virtual_network.bookmark_vnet.name
  address_prefixes     = ["10.0.1.0/24"]
}

# Subnet SQL
resource "azurerm_subnet" "sql" {
  name                 = "sql-subnet"
  resource_group_name  = var.resource_group_name
  virtual_network_name = azurerm_virtual_network.bookmark_vnet.name
  address_prefixes     = ["10.0.2.0/24"]
}

# VNet séparé pour Application Gateway
resource "azurerm_virtual_network" "agw_vnet" {
  name                = "agw-vnet"
  location            = var.location
  resource_group_name = var.resource_group_name
  address_space       = ["10.1.0.0/16"]
  tags                = var.tags
}

# Subnet Application Gateway
resource "azurerm_subnet" "agw" {
  name                 = "agw-subnet"
  resource_group_name  = var.resource_group_name
  virtual_network_name = azurerm_virtual_network.agw_vnet.name
  address_prefixes     = ["10.1.1.0/24"]
}

# Peering AGW → AKS
resource "azurerm_virtual_network_peering" "agw_to_aks" {
  name                      = "agw-to-aks-peering"
  resource_group_name       = var.resource_group_name
  virtual_network_name      = azurerm_virtual_network.agw_vnet.name
  remote_virtual_network_id = azurerm_virtual_network.bookmark_vnet.id

  allow_virtual_network_access = true
  allow_forwarded_traffic      = true
}

# Peering AKS → AGW
resource "azurerm_virtual_network_peering" "aks_to_agw" {
  name                      = "aks-to-agw-peering"
  resource_group_name       = var.resource_group_name
  virtual_network_name      = azurerm_virtual_network.bookmark_vnet.name
  remote_virtual_network_id = azurerm_virtual_network.agw_vnet.id

  allow_virtual_network_access = true
  allow_forwarded_traffic      = true
}

# NSG
resource "azurerm_network_security_group" "bookmark_nsg" {
  name                = "bookmark-nsg"
  location            = var.location
  resource_group_name = var.resource_group_name

  security_rule {
    name                       = "allow-http"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "80"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }

  security_rule {
    name                       = "allow-https"
    priority                   = 110
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "443"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }

  security_rule {
    name                       = "allow-sql"
    priority                   = 120
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "1433"
    source_address_prefix      = "10.0.1.0/24"
    destination_address_prefix = "10.0.2.0/24"
  }

  tags = var.tags
}

# Association NSG → subnet SQL
resource "azurerm_subnet_network_security_group_association" "sql_nsg_assoc" {
  subnet_id                 = azurerm_subnet.sql.id
  network_security_group_id = azurerm_network_security_group.bookmark_nsg.id
}

# Association NSG → subnet AKS
resource "azurerm_subnet_network_security_group_association" "aks_nsg_assoc" {
  subnet_id                 = azurerm_subnet.aks.id
  network_security_group_id = azurerm_network_security_group.bookmark_nsg.id
}