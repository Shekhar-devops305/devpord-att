rg = {
  prod_rg_ci = "central india"
}

vnet = {
  ci_vnet = {
    location            = "central india"
    resource_group_name = "prod_rg_ci"
    address_space       = ["10.2.0.0/20"]
  }
}

subnet = {
  fe_ci_subnet = {
    virtual_network_name = "ci_vnet"
    resource_group_name  = "prod_rg_ci"
    address_prefixes     = ["10.2.3.0/24"]
  }
  be_ci_subnet = {
    virtual_network_name = "ci_vnet"
    resource_group_name  = "prod_rg_ci"
    address_prefixes     = ["10.2.5.0/24"]
  }
  be_ci_subnet = {
    virtual_network_name = "AzureBastionSubnet"
    resource_group_name  = "prod_rg_ci"
    address_prefixes     = ["10.2.7.0/26"]
  }
}

nic = {
  fe_ci_nic = {
    location            = "central india"
    resource_group_name = "prod_rg_ci"

    ip_configuration = {
      name                          = "internal"
      private_ip_address_allocation = "Dynamic"
    }

    subnet_name          = "fe_ci_subnet"
    virtual_network_name = "ci_vnet"

  }
  be_ci_nic = {
    location            = "central india"
    resource_group_name = "prod_rg_ci"

    ip_configuration = {
      name                          = "internal"
      private_ip_address_allocation = "Dynamic"
    }

    subnet_name          = "be_ci_subnet"
    virtual_network_name = "ci_vnet"

  }
}

vm = {
  fe_ci_vm = {
    location            = "central india"
    resource_group_name = "prod_rg_ci"
    vm_size             = "Standard_DS1_v2"
    nic_name            = "fe_ci_nic"


    storage_image_reference = {
      publisher = "Canonical"
      offer     = "0001-com-ubuntu-server-jammy"
      sku       = "22_04-lts"
      version   = "latest"
    }
    storage_os_disk = {
      name              = "myosdisk1"
      caching           = "ReadWrite"
      create_option     = "FromImage"
      managed_disk_type = "Standard_LRS"
    }
    os_profile = {
      computer_name  = "hostname"
      admin_username = "testadmin"
      admin_password = "Password1234!"
    }
    os_profile_linux_config = {
      disable_password_authentication = false
    }

  }
  be_ci_vm = {
    location            = "central india"
    resource_group_name = "prod_rg_ci"
    vm_size             = "Standard_DS1_v2"
    nic_name            = "be_ci_nic"


    storage_image_reference = {
      publisher = "Canonical"
      offer     = "0001-com-ubuntu-server-jammy"
      sku       = "22_04-lts"
      version   = "latest"
    }
    storage_os_disk = {
      name              = "myosdisk1"
      caching           = "ReadWrite"
      create_option     = "FromImage"
      managed_disk_type = "Standard_LRS"
    }
    os_profile = {
      computer_name  = "hostname"
      admin_username = "testadmin"
      admin_password = "Password1234!"
    }
    os_profile_linux_config = {
      disable_password_authentication = false
    }

  }

}

pip_bastion = {
  bastion_pip = {
    resource_group_name  = "prod_rg_ci"
    location             = "central india"
    allocation_method    = "Static"
    bastion_name         = "fe_bestion"
    virtual_network_name = "ci_vnet"
    subnet_name          = "fe_ci_subnet"

    ip_configuration = {
      name = "configuration"
    }
  }
}

nsg = {
  fe_ci_nsg = {
    location            = "central india"
    resource_group_name = "prod_rg_ci"

    security_rule = {
      name                       = "AllowSSH"
      priority                   = 100
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_range     = "22"
      source_address_prefix      = "*"
      destination_address_prefix = "*"
    }
  }
  be_ci_nsg = {
    location            = "central india"
    resource_group_name = "prod_rg_ci"

    security_rule = {
      name                       = "AllowSSH"
      priority                   = 100
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_range     = "22"
      source_address_prefix      = "*"
      destination_address_prefix = "*"
    }
  }
}
