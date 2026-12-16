variable "resource_group" {
  type = map(object({
    rg_name    = string
    location   = string
    managed_by = optional(string)
    tags       = optional(map(string))
  }))

}

variable "virtual_network" {
  description = "Map of virtual networks with optional settings"
  type = map(object({
    vnet_name     = string
    location      = string
    rg_name  = string
    address_space = list(string)
    subnet = map(object({
      subnet_name      = string
      address_prefixes = list(string)
    }))
  }))
}

variable "public_ip" {
  description = "Public IP address configuration"
  type = map(object({
    pip_name = string
    rg_name  = string
    location = string
  }))
}

variable "network_nic" {
  description = "nic"
  type = map(object({
    nic_name = string
    rg_name  = string
    location = string
    ip_config_name = map(object({
      name            = string
      subnet_name     = string
      vnet_name       = string
      private_ip_meth = string
      primary         = bool
    }))
  }))
}

variable "network_nsg" {
  description = "NSG for inbound/ outbound rule "
  type = map(object({
    nsg_name                   = string
    nic_name                   = string
    location                   = string
    rg_name                    = string
    rule_name                  = string
    priority                   = number
    direction                  = string
    access                     = string
    protocol                   = string
    source_port_range          = string
    destination_port_range     = string
    source_address_prefix      = string
    destination_address_prefix = string
  }))
}

variable "virtual_machine" {

  type = map(object({
    vm_name        = string
    location       = string
    rg_name        = string
    vm_size        = string
    admin_username = string
    admin_password = string
    nic_name       = string
  }))

}