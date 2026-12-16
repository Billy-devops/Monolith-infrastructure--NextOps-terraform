# resource "azurerm_linux_virtual_machine" "vm" {
#     for_each = var.virtual_machine
#     name                = each.value.vm_name
#     resource_group_name = each.value.rg_name
#     location            = each.value.location
#     size                = each.value.vm_size
#     admin_username      = data.azurerm_key_vault_secret.vm_username[each.key].value   # data source ka return ek object hai,
#     admin_password      = data.azurerm_key_vault_secret.vm_password[each.key].value     #jabki admin_username ko string chahiye hota hai.
#     #So, .value likhne se wo "string" mil jata hai ✅
#     disable_password_authentication = false    
    
#     network_interface_ids = [
#        data.azurerm_network_interface.nic[each.key].id
#     ]
    
#     os_disk {
#         caching              = "ReadWrite"
#         storage_account_type = "Standard_LRS"
#     }
    
#     source_image_reference {
#         publisher = "Canonical"
#         offer     = "UbuntuServer"
#         sku       = "18.04-LTS"
#         version   = "latest"
#     }  
# }