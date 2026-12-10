variable "environments" {
  type = map(object({
    location = string
    vm_size  = string
    admin_username = string
    admin_password = string
  }))
}

variable "address_space" {
  type = list(string)
}

variable "address_prefixes" {
  type = list(string)
}

