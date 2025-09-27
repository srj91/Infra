resource "azurerm_route_table" "rt" {
  name                = var.rt_name
  resource_group_name = var.rt_rg_name
  location            = var.rt_location

  tags = merge(
    var.global_tags,
    {
      environment = var.environment
      tenant      = var.tenant
    }
  )

  route {
    name                   = var.rt_name
    address_prefix         = "0.0.0.0/0"
    next_hop_type          = "VirtualAppliance"
    next_hop_in_ip_address = var.next_hop_ip
  }

  lifecycle {
    prevent_destroy = true
  }
}

resource "azurerm_subnet_route_table_association" "snet_rt_assoc" {
  subnet_id      = var.subnet_id
  route_table_id = azurerm_route_table.rt.id
}

# Outputs
output "route_table_id" {
  value = azurerm_route_table.rt.id
}
