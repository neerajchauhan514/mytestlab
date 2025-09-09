variable "prefix" {
    default = "day13"
}

data "azurerm_resource_group" "rg" {
    name = "Shared-Rg"
}

data "azurerm_virtual_network" "vnet001" {
    name = "shared_vnet"
 resource_group_name = data.azurerm_resource_group.rg.name
}

data "azurerm_subnet" "subnetA" {
    name = "shared_subnet_Prod"
  resource_group_name = data.azurerm_resource_group.rg.name
  virtual_network_name = data.azurerm_virtual_network.vnet001.name
}

resource "azurerm_resource_group" "rg" {
    name = "${var.prefix}-rg"
  location = data.azurerm_resource_group.rg.location
}

resource "azurerm_network_interface" "nic" {
  for_each = toset(local.vm_name)
  name = "${each.key}-nic"
  resource_group_name = azurerm_resource_group.rg.name
  location = data.azurerm_resource_group.rg.location
  ip_configuration {
    name = "private_ip"
    subnet_id = data.azurerm_subnet.subnetA.id
    private_ip_address_allocation = "Dynamic"
  }  
}

resource "azurerm_windows_virtual_machine" "vm001" {
  for_each = toset(local.vm_name)
  name                = each.key
  resource_group_name = azurerm_resource_group.rg.name
  location            = data.azurerm_resource_group.rg.location
  size                = "Standard_F2"
  admin_username      = "adminuser"
  admin_password      = "P@$$w0rd1234!"
  network_interface_ids = [azurerm_network_interface.nic[each.key].id]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "MicrosoftWindowsServer"
    offer     = "WindowsServer"
    sku       = "2016-Datacenter"
    version   = "latest"
  }
}