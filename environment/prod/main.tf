resource "azurerm_resource_group" "rg" {
    for_each = var.rgs
  name     = var.resource_group_name
  location = var.location
  
}