data "azurerm_virtual_network" "existing" {
  name                = var.vnet_name
  resource_group_name = var.vnet_resource_group_name
}

data "azurerm_subnet" "existing" {
  name                 = var.subnet_name
  virtual_network_name = data.azurerm_virtual_network.existing.name
  resource_group_name  = var.vnet_resource_group_name
}

resource "azurerm_mssql_managed_instance" "sqlmi" {
  name                = var.sqlmi_name
  resource_group_name = var.sqlmi_resource_group_name
  location            = var.location

  license_type       = var.license_type
  sku_name           = var.sku_name
  vcores             = var.vcores
  storage_size_in_gb = var.storage_size_in_gb

  subnet_id = data.azurerm_subnet.existing.id

  administrator_login          = var.administrator_login
  administrator_login_password = var.administrator_login_password
}