resource "azurerm_resource_group" "rg" {
    name     = "mini-project2-rg"  
    location = "East US"
}

resource "azurerm_virtual_network" "vnet1" {
    name                = "vnet1"
    address_space       = ["10.0.0.0/16"]
    location            = azurerm_resource_group.rg.location
    resource_group_name = azurerm_resource_group.rg.name

    subnet {
        name           = "subnet1"
        address_prefixes = ["10.0.1.0/24"]
    }
}

resource "azurerm_virtual_network" "vnet2" {
    name                = "vnet2"
    address_space       = ["10.1.0.0/16"]
    location            = azurerm_resource_group.rg.location
    resource_group_name = azurerm_resource_group.rg.name

    subnet {
        name           = "subnet1"
        address_prefixes = ["10.1.1.0/24"]
    }
}
