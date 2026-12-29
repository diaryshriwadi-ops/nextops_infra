rg-info={
    RG1={
        name="rg-dev"
        location="east-us"
    }
    RG2={
        name="rg-prod"
        location="east-us"
    }
}

vnet-info={
 VNET1={
  name                = "vnet-dev"
  address_space       = "10.1.0.0/16"
  location            = "east-us"
  resource_group_name = "rg-dev"
    }
}

snet-info={
 SNET1={
  name                = "snet-dev"
  resource_group_name = "rg-dev"
  virtual_network_name= "vnet-dev"
  address_prefixes    = ["10.1.1.0/24"]
  }
  }

vms = {
  vm-dev = {
    nic_name        = "dev-vm-nic"
    nic_location    = "east-us"
    nic_rg_name     = "rg-dev"
    nic_subnet_name = "snet-dev"
    nic_vnet_name   = "vnet-dev"
    nic_pip_name    = "pip_vm_frontend"
    vm_name         = "vm-dev"
    vm_size         = "Standard_D4_v5"
    admin_username  = "hellormnk"
    admin_password  = "Password@1234"
    network_security_group_name = "dev-vm-nsg"
    location        = "east-us"
  }
}