resource "azurerm_container_registry" "acr" {
  name                = var.acr_name
  location            = var.location
  resource_group_name = var.resource_group_name
  sku                 = var.sku
  admin_enabled       = var.admin_enabled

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

output "acr_id" {
  description = "The ID of the Azure Container Registry."
  value       = azurerm_container_registry.acr.id
}
