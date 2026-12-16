module "resource_group" {
  source         = "../../modules/resource-group"
  resource_group = var.resource_group
}

module "virtual_network" {
  depends_on      = [module.resource_group]
  source          = "../../modules/networking"
  virtual_network = var.virtual_network
}

module "public_ip" {
  depends_on = [module.resource_group]
  source     = "../../modules/Public-ip"
  public_ip  = var.public_ip
}

module "network_interface" {
  depends_on  = [module.resource_group, module.virtual_network]
  source      = "../../modules/network-interface"
  network_nic = var.network_nic
}

module "network_security_group" {
  depends_on  = [module.resource_group, module.network_interface]
  source      = "../../modules/nsg"
  network_nsg = var.network_nsg

}

module "virtual_machine" {
  depends_on      = [module.resource_group, module.network_interface]
  source          = "../../modules/virtual-machine"
  virtual_machine = var.virtual_machine
}