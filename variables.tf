variable "rg-name" {
  description = "The name of the resource group"
  type        = string

}

variable "rg-location" {
  description = "The location of the resource group"
  type        = string
}

variable "vnet1-name" {
  description = "The name of the first virtual network"
  type        = string
}

variable "vnet1-address-space" {
  description = "The address space of the first virtual network"
  type        = list(string)
}

variable "vnet1-subnet-name" {
  description = "The name of the first subnet in the first virtual network"
  type        = string
}

variable "vnet1-subnet-address-prefixes" {
  description = "The address prefixes of the first subnet in the first virtual network"
  type        = list(string)
}

variable "vnet2-name" {
  description = "The name of the second virtual network"
  type        = string
}

variable "vnet2-address-space" {
  description = "The address space of the second virtual network"
  type        = list(string)
}

variable "vnet2-subnet-name" {
  description = "The name of the first subnet in the second virtual network"
  type        = string
}

variable "vnet2-subnet-address-prefixes" {
  description = "The address prefixes of the first subnet in the second virtual network"
  type        = list(string)
}

variable "network-sec-group-1" {
  description = "The name of the first network security group"
  type        = string
}

variable "network-sec-group-2" {
  description = "The name of the second network security group"
  type        = string
}