locals {
  # --- Default 5 DBs (based on your pattern)
  default_db_names = [
    "hgfr_${var.tenant}_${var.environment}",
    "wbst_${var.tenant}_${var.environment}",
    "rceg_${var.tenant}_${var.environment}",
    "paymg_${var.tenant}_${var.environment}"
  ]
  db_names = length(var.database_names) > 0 ? var.database_names : local.default_db_names

  # --- Map tier+family to required sku.name tokens
  # vCore model:
  sku_name_map = {
    "GeneralPurpose:Gen4" = "GP_Gen4"
    "GeneralPurpose:Gen5" = "GP_Gen5"
    "GeneralPurpose:Fsv2" = "GP_Fsv2"
    "GeneralPurpose:DC"   = "GP_DC"

    "BusinessCritical:Gen4" = "BC_Gen4"
    "BusinessCritical:Gen5" = "BC_Gen5"
    "BusinessCritical:DC"   = "BC_DC"

    # Hyperscale
    "Hyperscale:Gen5" = "HS_Gen5"
    "Hyperscale:PRMS" = "HS_PRMS"
  }

  sku_key          = "${var.epool_tier}:${var.epool_family}"
  computed_sku_name = lookup(local.sku_name_map, local.sku_key, null)
}

resource "azurerm_mssql_server" "sql" {
  name                          = var.sql_server_name
  resource_group_name           = var.sql_rg_name
  location                      = var.sql_location
  version                       = "12.0"
  administrator_login           = var.administrator_login
  administrator_login_password  = var.administrator_login_password
  minimum_tls_version           = var.minimum_tls_version
  public_network_access_enabled = var.public_network_access_enabled

  tags = merge(var.global_tags, {
    environment = var.environment
    tenant      = var.tenant
  })

  lifecycle { prevent_destroy = true }
}

resource "azurerm_mssql_elasticpool" "pool" {
  name                = var.epool_name
  resource_group_name = var.sql_rg_name
  location            = var.sql_location
  #server_id           = azurerm_mssql_server.sql.id
  server_name = azurerm_mssql_server.sql.name
  max_size_gb         = var.epool_max_size_gb

  sku {
    # Must be one of: BasicPool, StandardPool, PremiumPool, GP_Gen4, GP_Gen5, GP_Fsv2, GP_DC, BC_Gen4, BC_Gen5, BC_DC, HS_Gen5, HS_PRMS
    name     = local.computed_sku_name
    tier     = var.epool_tier
    family   = var.epool_family
    capacity = var.epool_capacity
  }

  per_database_settings {
    min_capacity = var.per_db_min_capacity
    max_capacity = var.per_db_max_capacity
  }

  tags = merge(var.global_tags, {
    environment = var.environment
    tenant      = var.tenant
  })

  lifecycle {
    prevent_destroy = true
    precondition {
      condition     = local.computed_sku_name != null
      error_message = "Invalid Elastic Pool SKU. Choose a valid combination (e.g., GeneralPurpose + Gen5 → GP_Gen5)."
    }
  }
}


resource "azurerm_mssql_database" "db" {
  for_each        = toset(local.db_names)
  name            = each.value
  server_id       = azurerm_mssql_server.sql.id
  elastic_pool_id = azurerm_mssql_elasticpool.pool.id
  collation       = "SQL_Latin1_General_CP1_CI_AS"

  tags = merge(var.global_tags, {
    environment = var.environment
    tenant      = var.tenant
  })

  lifecycle { prevent_destroy = true }
}

output "sql_server_id"   { value = azurerm_mssql_server.sql.id }
output "sql_server_name" { value = azurerm_mssql_server.sql.name }
output "elastic_pool_id" { value = azurerm_mssql_elasticpool.pool.id }
output "database_names"  { value = keys(azurerm_mssql_database.db) }
