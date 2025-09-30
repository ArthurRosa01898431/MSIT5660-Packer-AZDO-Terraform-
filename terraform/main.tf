terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~>3.0"
    }
  }

  backend "local" {}
}

provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "test" {
  name     = "packer-rg"
  location = "eastus"
}
resource "azurerm_shared_image_gallery" "test" {
  name                = "baseline_image_cg"
  resource_group_name = azurerm_resource_group.test.name
  location            = azurerm_resource_group.test.location
  description         = "Compute Gallery for baseline images"
}

resource "azurerm_shared_image" "arthur-windows-server-2022" {
  name                   = "arthur-windows-server-2022"
  gallery_name           = azurerm_shared_image_gallery.test.name
  resource_group_name    = azurerm_resource_group.test.name
  location               = azurerm_resource_group.test.location
  os_type                = "Windows"
  hyper_v_generation     = "V2"

  identifier {
    publisher = "MicrosoftWindowsServer"
    offer     = "WindowsServer"
    sku       = "2022-datacenter-azure-edition-smalldisk"
  }
}
