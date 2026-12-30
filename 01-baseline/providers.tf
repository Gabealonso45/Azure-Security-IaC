terraform {
  required_version = ">= 1.6"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
   backend "azurerm" {
    resource_group_name  = "rg-hlg-tfstate"
    storage_account_name = "sthlgtfstatega01"
    container_name       = "tfstate"
    key                  = "01-baseline.tfstate"
    use_azuread_auth     = true
  }
}

provider "azurerm" {
  features {}
}