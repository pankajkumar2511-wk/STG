output "sqlmi_name" {
  value = azurerm_mssql_managed_instance.sqlmi.name
}

output "sqlmi_fqdn" {
  value = azurerm_mssql_managed_instance.sqlmi.fqdn
}

output "sqlmi_resource_group" {
  value = azurerm_mssql_managed_instance.sqlmi.resource_group_name
}