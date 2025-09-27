locals {
  # Auto-names based on tenant & environment
  names = {
    rg     = "rg-${var.tenant}-${var.environment}"
    vnet   = "vnet-${var.tenant}-${var.environment}"
    subnet = "snet-${var.tenant}-${var.environment}"
    rt     = "rt-${var.tenant}-${var.environment}"

    # SA/ACR: lowercase, no hyphens; SA <= 24 chars
    strg = lower(substr(replace("str${var.tenant}${var.environment}", "-", ""), 0, 24))
    acr  = lower(replace("acr${var.tenant}${var.environment}", "-", ""))

    # SQL: safe default (letters/numbers/hyphen; keep short)
    sql_server = "sql-${var.tenant}-${var.environment}-ep"
    epool      = "ep-${var.tenant}-${var.environment}"
  }
}

# Resource Group
module "rg" {
  source      = "../../modules/resource-group"
  rg_name     = coalesce(var.rg_name, local.names.rg)
  rg_location = var.location
  environment = var.environment
  tenant      = var.tenant
  global_tags = var.common_tags
}

# Network (VNet + Subnet)
module "network" {
  source                  = "../../modules/network"
  depends_on              = [module.rg]
  vnet_name               = coalesce(var.vnet_name, local.names.vnet)
  vnet_address_space      = var.vnet_address_space
  rg_name                 = module.rg.name
  rg_location             = var.location
  subnet_name             = coalesce(var.subnet_name, local.names.subnet)
  subnet_address_prefixes = var.subnet_address_prefixes
  environment             = var.environment
  tenant                  = var.tenant
  global_tags             = var.common_tags
}

# Route Table + association
module "route_table" {
  source      = "../../modules/route-table"
  depends_on  = [module.rg, module.network] # needs both RG and subnet
  rt_name     = coalesce(var.rt_name, local.names.rt)
  rt_rg_name  = module.rg.name
  rt_location = var.location
  environment = var.environment
  tenant      = var.tenant
  subnet_id   = module.network.subnet_id
  next_hop_ip = var.next_hop_ip
  global_tags = var.common_tags
}

# Storage Account (+ containers & shares)
module "storage" {
  source                          = "../../modules/storage-account"
  depends_on                      = [module.rg]
  strg_name                       = coalesce(var.strg_name, local.names.strg)
  strg_rg_name                    = module.rg.name
  strg_location                   = var.location
  tenant                          = var.tenant
  environment                     = var.environment
  container_access_type           = var.container_access_type
  allow_nested_items_to_be_public = var.allow_nested_items_to_be_public
  blob_versioning_enabled         = var.blob_versioning_enabled
  change_feed_enabled             = var.change_feed_enabled
  blob_delete_retention_days      = var.blob_delete_retention_days
  container_delete_retention_days = var.container_delete_retention_days
  global_tags                     = var.common_tags
}

# Container Registry
module "acr" {
  source              = "../../modules/container-registry"
  depends_on          = [module.rg]
  acr_name            = coalesce(var.acr_name, local.names.acr)
  location            = var.location
  resource_group_name = module.rg.name
  sku                 = "Basic"
  admin_enabled       = true
  environment         = var.environment
  tenant              = var.tenant
  global_tags         = var.common_tags
}

# SQL Server + Elastic Pool + Databases
module "sql" {
  source          = "../../modules/sql"
  depends_on      = [module.rg] # add module.network here if you later add private endpoints
  sql_server_name = coalesce(var.sql_server_name, local.names.sql_server)
  sql_rg_name     = module.rg.name
  sql_location    = var.location

  tenant      = var.tenant
  environment = var.environment

  administrator_login          = var.administrator_login
  administrator_login_password = var.administrator_login_password

  epool_name        = coalesce(var.epool_name, local.names.epool)
  epool_tier        = var.epool_tier
  epool_family      = var.epool_family
  epool_capacity    = var.epool_capacity
  epool_max_size_gb = var.epool_max_size_gb

  per_db_min_capacity = var.per_db_min_capacity
  per_db_max_capacity = var.per_db_max_capacity
  database_names      = var.database_names

  public_network_access_enabled = var.public_network_access_enabled
  minimum_tls_version           = var.minimum_tls_version

  global_tags = var.common_tags
}

# Handy outputs
output "rg_name" { value = module.rg.name }
output "vnet_name" { value = coalesce(var.vnet_name, local.names.vnet) }
output "subnet_name" { value = coalesce(var.subnet_name, local.names.subnet) }
output "route_table_id" { value = module.route_table.route_table_id }
output "storage_id" { value = module.storage.storage_account_id }
output "acr_id" { value = module.acr.acr_id }
output "sql_server_name" { value = module.sql.sql_server_name }
output "elastic_pool_id" { value = module.sql.elastic_pool_id }
output "sql_databases" { value = module.sql.database_names }
