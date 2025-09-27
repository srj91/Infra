resource "azurerm_resource_group" "rg" {
  name     = var.rg_name
  location = var.rg_location

  tags = merge(
    var.global_tags,
    {
      environment = var.environment
      tenant      = var.tenant
    }
  )

  lifecycle {
    prevent_destroy = true
  }
}

# Outputs
output "id" {
  value = azurerm_resource_group.rg.id
}

output "name" {
  value = azurerm_resource_group.rg.name
}
