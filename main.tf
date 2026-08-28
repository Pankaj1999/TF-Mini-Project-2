resource "azurerm_resource_group" "rg" {
  name     = var.rg-name
  location = var.rg-location
}

resource "azurerm_virtual_network" "vnet1" {
  name                = var.vnet1-name
  address_space       = var.vnet1-address-space
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name

  subnet {
    name             = var.vnet1-subnet-name
    address_prefixes = var.vnet1-subnet-address-prefixes
  }
}

resource "azurerm_virtual_network" "vnet2" {
  name                = var.vnet2-name
  address_space       = var.vnet2-address-space
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name

  subnet {
    name             = var.vnet2-subnet-name
    address_prefixes = var.vnet2-subnet-address-prefixes
  }
}

resource "azurerm_network_security_group" "nsg1" {
  name                = var.network-sec-group-1
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name

    security_rule {
        name                       = "AllowICMP"
        priority                   = 100
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Icmp"
        source_port_range          = "*"
        destination_port_range     = "*"
        source_address_prefix      = var.vnet2-address-space[0]
    }  
}

resource "azurerm_network_security_group" "nsg2" {
  name                = var.network-sec-group-2
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name

    security_rule {
        name                       = "AllowICMP"
        priority                   = 100
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Icmp"
        source_port_range          = "*"
        destination_port_range     = "*"
        source_address_prefix      = var.vnet1-address-space[0]
    }  
}

resource "azurerm_subnet_network_security_group_association" "subnet1_nsg_association" {
  subnet_id                 = one(azurerm_virtual_network.vnet1.subnet[*].id)
  network_security_group_id = azurerm_network_security_group.nsg1.id
}

resource "azurerm_subnet_network_security_group_association" "subnet2_nsg_association" {
  subnet_id                 = one(azurerm_virtual_network.vnet2.subnet[*].id)
  network_security_group_id = azurerm_network_security_group.nsg2.id
}