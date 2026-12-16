resource "azurerm_virtual_network" "vnet" {
for_each = var.virtual_network
name = each.value.vnet_name
location = each.value.location
resource_group_name = each.value.rg_name
address_space = each.value.address_space

dynamic "subnet" {
    for_each = lookup(each.value, "subnet", {})
    content {
      name             = subnet.value.subnet_name
      address_prefixes = subnet.value.address_prefixes
    } 
  }
}
