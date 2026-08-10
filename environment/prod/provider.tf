terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.0.1"
    }
  }

  backend "azurerm" {
    resource_group_name  = "rg1"
    storage_account_name = "sky0710"
    container_name       = "sudhir0710"
    key                  = "terraform.tfstate"
  }
}

provider "azurerm" {
  features {}
}
