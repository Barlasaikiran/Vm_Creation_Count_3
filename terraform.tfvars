environments = {
  dev = {
    location       = "Canada Central"
    vm_size        = "Standard_D2s_v3"
    admin_username = "adminuser"
    admin_password = "Kiran@123"
  }

  qa = {
    location       = "Canada Central"
    vm_size        = "Standard_D2s_v3"
    admin_username = "adminuser"
    admin_password = "Kiran@123"
  }

  prod = {
    location       = "Canada Central"
    vm_size        = "Standard_D2s_v3"
    admin_username = "adminuser"
    admin_password = "Kiran@123"

  }
}


address_space    = ["192.168.0.0/16"]
address_prefixes = ["192.168.1.0/24"]
