variable "vms" {
    type = map(any)
}

data "azurerm_subnet" "subnet" {
  for_each             = var.vms
  name                 = each.value.nic_subnet_name
  virtual_network_name = each.value.nic_vnet_name
  resource_group_name  = each.value.nic_rg_name
}

resource "azurerm_network_interface" "nic" {
  for_each            = var.vms
  name                = each.value.nic_name
  location            = each.value.nic_location
  resource_group_name = each.value.nic_rg_name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = data.azurerm_subnet.subnet[each.key].id
    private_ip_address_allocation = "Dynamic"
  }
}

resource "azurerm_network_security_group" "nsg" {
  for_each            = var.vms
  name                = each.value.network_security_group_name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
}

resource "azurerm_network_interface_security_group_association" "nsg-association" {
  for_each                  = var.vms
  network_interface_id      = azurerm_network_interface.nic[each.key].id
  network_security_group_id = azurerm_network_security_group.nsg[each.key].id
}


resource "azurerm_linux_virtual_machine" "VM" {
  for_each = var.vms
  name                = each.value.vm_name
  resource_group_name = each.value.nic_rg_name
  location            = each.value.nic_location
  size                = each.value.vm_size
  admin_username      = each.value.admin_username
  admin_password       = each.value.admin_password
  disable_password_authentication = false
  network_interface_ids = [
    azurerm_network_interface.nic[each.key].id,
  ]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "24.04 LTS"
    version   = "latest"
  }
}