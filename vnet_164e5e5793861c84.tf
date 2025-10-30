# Terraform module to deploy a virtual network

# Define variables for the virtual network
variable "vnet_name" {
  description = "Name of the virtual network"
  type        = string
  default     = "my-virtual-network"
}

variable "vnet_address_space" {
  description = "Address space for the virtual network"
  type        = list(string)
  default     = ["10.0.0.0/16"]
}

variable "subnet_name" {
  description = "Name of the subnet"
  type        = string
  default     = "default-subnet"
}

variable "subnet_address_prefix" {
  description = "Address prefix for the subnet"
  type        = string
  default     = "10.0.1.0/24"
}

variable "resource_group_name" {
  description = "Resource group name"
  type        = string
  default     = "my-resource-group"
}

variable "location" {
  description = "Location of the resources"
  type        = string
  default     = "East US"
}

# Create a resource group
resource "azurerm_resource_group" "main" {
  name     = var.resource_group_name
  location = var.location
}

# Create a virtual network
resource "azurerm_virtual_network" "main" {
  name                = var.vnet_name
  address_space       = var.vnet_address_space
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name

  tags = {
    Environment = "dev"
    Project     = "terraform-vnet"
  }
}

# Create a subnet
resource "azurerm_subnet" "main" {
  name                 = var.subnet_name
  resource_group_name  = azurerm_resource_group.main.name
  virtual_network_name = azurerm_virtual_network.main.name
  address_prefixes     = [var.subnet_address_prefix]
}

# Output the virtual network ID
output "virtual_network_id" {
  description = "ID of the created virtual network"
  value       = azurerm_virtual_network.main.id
}

# Output the subnet ID
output "subnet_id" {
  description = "ID of the created subnet"
  value       = azurerm_subnet.main.id
}

# Output the resource group name
output "resource_group_name" {
  description = "Name of the resource group"
  value       = azurerm_resource_group.main.name
}