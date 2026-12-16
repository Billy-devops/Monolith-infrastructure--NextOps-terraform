data "azurerm_subnet" "subnet" {
  for_each = var.network_nic
  name                 = each.value.ip_config_name.ipconfig1.subnet_name    # Option 1 (nested for_each) use karo
  virtual_network_name = each.value.ip_config_name.ipconfig1.vnet_name      # Option 2 (move subnet/vnet to root) use karo
  resource_group_name  = each.value.rg_name
  }
  
