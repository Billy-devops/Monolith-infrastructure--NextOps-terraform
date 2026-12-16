resource "azurerm_resource_group" "rg" {   
    for_each = var.resource_group
    name = each.value.rg_name
    location = each.value.location
    managed_by = lookup(each.value, "managed_by", "Azure" )
    tags = lookup(each.value, "tags" , {}) 
}