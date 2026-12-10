resource "azurerm_resource_group" "rg" {
  for_each = var.environments
  name     = "${each.key}-rg"
  location = each.value.location
}

resource "azurerm_virtual_network" "vnet" {
  for_each            = var.environments
  name                = "${each.key}-vnet"
  location            = each.value.location
  resource_group_name = azurerm_resource_group.rg[each.key].name
  address_space       = var.address_space
}

resource "azurerm_subnet" "subnet" {
  for_each             = var.environments
  name                 = "${each.key}-subnet"
  resource_group_name  = azurerm_resource_group.rg[each.key].name
  virtual_network_name = azurerm_virtual_network.vnet[each.key].name
  address_prefixes     = var.address_prefixes
}

resource "azurerm_public_ip" "pip" {
  for_each            = var.environments
  name                = "${each.key}-pip"
  location            = each.value.location
  resource_group_name = azurerm_resource_group.rg[each.key].name
  allocation_method   = "Static"
  sku                 = "Standard"
}

resource "azurerm_network_interface" "nic" {
  for_each            = var.environments
  name                = "${each.key}-nic"
  location            = each.value.location
  resource_group_name = azurerm_resource_group.rg[each.key].name
  ip_configuration {
    name                          = "${each.key}-internal"
    subnet_id                     = azurerm_subnet.subnet[each.key].id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.pip[each.key].id

  }
}

resource "azurerm_linux_virtual_machine" "vm" {
  for_each              = var.environments
  name                  = "${each.key}-vm"
  resource_group_name   = azurerm_resource_group.rg[each.key].name
  location              = each.value.location
  size                  = each.value.vm_size
  admin_username        = each.value.admin_username
  admin_password        = each.value.admin_password
  disable_password_authentication = false
  network_interface_ids = [azurerm_network_interface.nic[each.key].id]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "UbuntuServer"
    sku       = "18.04-LTS"
    version   = "latest"
  }

}