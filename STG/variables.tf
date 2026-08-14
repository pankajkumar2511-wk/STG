variable "sqlmi_name" {
  type = string
}

variable "sqlmi_resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "vnet_resource_group_name" {
  type = string
}

variable "vnet_name" {
  type = string
}

variable "subnet_name" {
  type = string
}

variable "license_type" {
  type = string
}

variable "sku_name" {
  type = string
}

variable "vcores" {
  type = number
}

variable "storage_size_in_gb" {
  type = number
}

variable "administrator_login" {
  type = string
}

variable "administrator_login_password" {
  type      = string
  sensitive = true
}