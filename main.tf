resource "azurerm_resource_group" "rgs" {
    for_each = var.rg
  name     = each.value.rg_name
  location = each.value.location
}
resource "azurerm_virtual_network" "vnets" {
    depends_on = [ azurerm_resource_group.rgs ]
    for_each = var.vnet
  name                = each.value.vnet_name
  address_space       = ["10.0.0.0/16"]
  location            = each.value.location
  resource_group_name = each.value.rg_name
}

resource "azurerm_subnet" "subnets" {
    depends_on = [ azurerm_virtual_network.vnets ]
    for_each = var.subnet
  name                 = each.value.sub_name
  resource_group_name  = each.value.rg_name
  virtual_network_name = each.value.vnet_name
  address_prefixes     = ["10.0.2.0/24"]
}

resource "azurerm_network_interface" "nics" {
    depends_on = [ azurerm_subnet.subnets ]
    for_each = var.nic
  name                = each.value.nic_name
  location            = each.value.location
  resource_group_name = each.value.rg_name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = azurerm_subnet.subnets[each.key].id
    private_ip_address_allocation = "Dynamic"
  }
}
resource "azurerm_public_ip" "pips" {
    depends_on = [ azurerm_network_interface.nics ]
    for_each = var.pip
  name                = each.value.pip_name
  resource_group_name = each.value.rg_name
  location            = each.value.location
  allocation_method   = "Static"
}

resource "azurerm_linux_virtual_machine" "vms" {
    depends_on = [ azurerm_public_ip.pips ]
    for_each = var.vm
  name                = each.value.vm_name
  resource_group_name = each.value.rg_name
  location            = each.value.location
  size                = "Standard_F2"
  admin_username      = each.value.admin_username
  admin_password = each.value.admin_password
  network_interface_ids = [
    azurerm_network_interface.nics[each.key].id,
  ]

  

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }
}