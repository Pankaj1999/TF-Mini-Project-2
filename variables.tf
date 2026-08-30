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

variable "vnet-peering1-name" {
  description = "The name of the first virtual network peering"
  type        = string
}

variable "vnet-peering2-name" {
  description = "The name of the second virtual network peering"
  type        = string
}

variable "vm_count"{
  description = "Count of VMs"
  type = number
  validation {
    condition     = var.vm_count > 0 && var.vm_count <= 10
    error_message = "VM count must be between 1 and 10."
  }
}

variable "vm_size" {
  description = "The size of the virtual machine"
  type = string
  validation {
    condition = contains(
      ["Standard_B1s", "Standard_B2s", "Standard_B1ms", "Standard_B2ms"],
      var.vm_size
    )
    error_message = "VM size must be one of: Standard_B1s, Standard_B2s, Standard_B1ms, Standard_B2ms."
  }
}

variable "admin_username" {
  description = "The admin username for the virtual machine"
  type        = string
}

variable "ssh_public_key" {
  description = "The SSH public key for the virtual machine"
  type        = string
}

variable "bastion_subnet_name" {
  description = "The name of the bastion subnet"
  type        = string
}

variable "bastion_address_prefix" {
  description = "The address prefix for the bastion host"
  type        = list(string)
}

variable "bastion_public_ip_name" {
  description = "The name of the bastion public IP"
  type        = string
}

variable "bastion_name" {
  description = "The name of the bastion host"
  type        = string
}