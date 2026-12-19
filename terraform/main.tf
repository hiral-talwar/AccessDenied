terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
}

provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "lab" {
  name     = "rg-accessdenied-lab"
  location = "indiasouthcentral"
}

resource "azurerm_storage_account" "lab" {
  name                            = "acdenied234567"
  resource_group_name             = azurerm_resource_group.lab.name
  location                        = azurerm_resource_group.lab.location
  account_tier                    = "Standard"
  account_replication_type        = "LRS"
  allow_nested_items_to_be_public = false
}

resource "azurerm_storage_container" "docs" {
  name                  = "docs"
  storage_account_id    = azurerm_storage_account.lab.id
  container_access_type = "private"
}

resource "azurerm_storage_blob" "report" {
  name                 = "report.txt"
  storage_container_id = azurerm_storage_container.docs.id
  type                 = "Block"
  content_type         = "text/plain"
  source_content       = "This is fake lab data."
}

output "file_link" {
  value = azurerm_storage_blob.report.url
}