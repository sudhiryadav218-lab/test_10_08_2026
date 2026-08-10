terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.0.1"
    }
  }

  backend "azurerm" {
    resource_group_name  = "rg-terraform-state"
    storage_account_name = "sttfstateprepod"
    container_name       = "tfstate"
    key                  = "prepod.terraform.tfstate"
  }
}

provider "azurerm" {
  features {}
}
