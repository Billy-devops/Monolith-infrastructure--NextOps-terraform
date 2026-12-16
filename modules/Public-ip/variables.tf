variable "public_ip" {
  description = "Public IP address configuration"
  type        = map(object({
    pip_name  = string
    rg_name   = string
    location  = string
  }))
}