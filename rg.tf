resource "azurerm_resource_group" "rg" {
  name     = var.rg_name
  location = var.location
}

resource "azurerm_resource_group" "rg1" {
  name     = var.name
  location = var.loc
}