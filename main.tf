module "rg" {
  source = "../child_module/resource_group"
  rg     = var.rg
}

module "vnet" {
  source     = "../child_module/vnets"
  vnet       = var.vnet
  depends_on = [module.rg]
}

module "subnet" {
  source     = "../child_module/subnets"
  subnet     = var.subnet
  depends_on = [module.vnet]
}

module "nic" {
  source     = "../child_module/nic"
  nic        = var.nic
  depends_on = [module.subnet]
}

module "vm" {
  source     = "../child_module/vm"
  vm         = var.vm
  depends_on = [module.nic]

}

module "nsg" {
  source = "../child_module/azurerm_nsg"
  nsg    = var.nsg

}

module "pip" {
  source      = "../child_module/azure_beation"
  pip_bastion = var.pip_bastion
  depends_on  = [module.subnet]

}

module "azure_beation" {
  source      = "../child_module/azure_beation"
  pip_bastion = var.pip_bastion
  depends_on  = [module.pip]

}

