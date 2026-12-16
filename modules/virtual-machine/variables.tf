variable "virtual_machine" {

    type = map(object({
        vm_name         = string
        location        = string
        rg_name         = string
        vm_size         = string
        admin_username  = string
        admin_password  = string
        nic_name        = string
        # pip_name       = string
    }))
  
}