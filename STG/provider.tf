terraform {
  required_version = ">= 1.5.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.81.0"
    }
  }

  backend "azurerm" {
    resource_group_name  = "znlwe-d005-b211-rgp-s1-ppcp-storage"
    storage_account_name = "helmchartstore"
    container_name       = "ppcp-eu-tf-new"
    key                  = "sqlmi-stg.tfstate"
  }
}

provider "azurerm" {
  features {}
}