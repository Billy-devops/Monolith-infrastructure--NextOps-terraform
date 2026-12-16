variable "network_nic"{
    description = "nic"
    type = map(object({
        nic_name        = string
        rg_name         = string
        location        = string
        ip_config_name  = map(object({
            name               = string
            subnet_name        = string
            vnet_name          = string
            private_ip_meth    = string
            primary            = bool
        }))
    }))
}