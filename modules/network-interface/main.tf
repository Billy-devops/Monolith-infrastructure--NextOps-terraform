resource "azurerm_network_interface" "example" {
  for_each            = var.network_nic
  name                = each.value.nic_name
  location            = each.value.location
  resource_group_name = each.value.rg_name

  dynamic "ip_configuration" {
    for_each = each.value.ip_config_name
    content {
      name                          = ip_configuration.value.name
      subnet_id                     = data.azurerm_subnet.subnet[each.key].id
      private_ip_address_allocation = ip_configuration.value.private_ip_meth
      primary                       = ip_configuration.value.primary
    }
  }
}



  