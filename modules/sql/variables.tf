variable "sql_server_name" { type = string }  # e.g., "sqlnxtrnp01" (global unique)
variable "sql_rg_name"     { type = string }
variable "sql_location"    { type = string }

variable "tenant"      { type = string }
variable "environment" { type = string }

# Admin creds (keep in tfvars or Key Vault, not in VCS)
variable "administrator_login"           { type = string }
variable "administrator_login_password"  { 
    type = string 
    sensitive = true 
}

# Networking / security
variable "public_network_access_enabled" { 
    type = bool  
    default = true 
}

variable "minimum_tls_version"           { 
    type = string
    default = "1.2" 
}

# Elastic pool sizing (vCore model)
variable "epool_name"    { type = string }                  # e.g., "ep-nxtr-np"
variable "epool_tier"    { 
    type = string 
    default = "GP" 
} 

# Optional: set directly to avoid mapping (e.g., "GP_Gen5")
variable "epool_sku_name" {
  type        = string
  default     = null
  description = "Elastic pool SKU name token: BasicPool|StandardPool|PremiumPool|GP_Gen4|GP_Gen5|GP_Fsv2|GP_DC|BC_Gen4|BC_Gen5|BC_DC|HS_Gen5|HS_PRMS"
}

# "GeneralPurpose"|"BusinessCritical"
variable "epool_family"  { 
    type = string 
    default = "Gen5" 
}

variable "epool_capacity"{ 
    type = number 
    default = 2 
}     
# vCores
variable "epool_max_size_gb" { 
    type = number 
    default = 32 
}

# Per-DB min/max vCores within the pool
variable "per_db_min_capacity" { 
    type = number 
    default = 0.25 
}

variable "per_db_max_capacity" { 
    type = number 
    default = 1 
}

# Databases to create in the pool (pass 5 names; has sensible defaults)
variable "database_names" {
  type    = list(string)
  default = []
}

# # Safety
# variable "prevent_destroy" {
#   type    = bool
#   default = true
# }

variable "global_tags" {
  type    = map(string)
  default = {}
}
