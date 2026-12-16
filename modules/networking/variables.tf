variable "virtual_network" {
  description = "Map of virtual networks with optional settings"
  type = map(object({
    vnet_name     = string
    rg_name  = string
    location      = string
    address_space = list(string)
    subnet        = map(object({
      subnet_name      = string
      address_prefixes = list(string)
    }))
  }))
}