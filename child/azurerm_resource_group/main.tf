variable"rg-info"{
    type=map
    }

resource"azurerm_resource_group""RG"{
    for_each= var.rg-info
    name= each.value.name
    location=each.value.location
}
