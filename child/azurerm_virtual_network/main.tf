variable"vnet-info"{
    type=map (any)
    }
resource "azurerm_virtual_network" "Vnet"{
  for_each=var.vnet-info
  name                = each.value.name
  address_space       = each.value.address_space
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
}