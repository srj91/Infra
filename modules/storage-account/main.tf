locals {
  container_names = [
    "str${lower(var.tenant)}${lower(var.environment)}",
    "${lower(var.tenant)}${lower(var.environment)}-db",
    "znode10",
    "z10-container",
    "z10-payment",
    "z10-plugin",
    "z10-data",
    "z10-resources"
  ]

  file_share_names = [
    "z10-mongofileshare",
    "z10-elasticfileshare"
  ]
}

resource "azurerm_storage_account" "strg"  {
  name                      = var.strg_name
  resource_group_name       = var.strg_rg_name
  location                  = var.strg_location
  account_tier              = "Standard"
  account_replication_type  = "LRS"
  account_kind              = "StorageV2"
  min_tls_version           = "TLS1_2"
  https_traffic_only_enabled = true
  

  # v3 rename: allow_blob_public_access -> allow_nested_items_to_be_public
  allow_nested_items_to_be_public = var.allow_nested_items_to_be_public

  blob_properties {
    versioning_enabled  = var.blob_versioning_enabled
    change_feed_enabled = var.change_feed_enabled

    delete_retention_policy {
      days = var.blob_delete_retention_days
    }

    container_delete_retention_policy {
      days = var.container_delete_retention_days
    }
  }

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

# Use storage_account_name (widely compatible)
resource "azurerm_storage_container" "strg_containers" {
  for_each               = toset(local.container_names)
  name                   = each.value
  storage_account_name   = azurerm_storage_account.strg.name
  container_access_type  = var.container_access_type
}

resource "azurerm_storage_share" "strg_shares" {
  for_each              = toset(local.file_share_names)
  name                  = each.value
  storage_account_name  = azurerm_storage_account.strg.name
  quota                 = 15
}

output "storage_account_id" {
  description = "The ID of the storage account."
  value       = azurerm_storage_account.strg.id
}
