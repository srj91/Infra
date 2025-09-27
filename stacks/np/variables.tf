# Core
variable "subscription_id" { type = string }
variable "location" { type = string }    # e.g., "Central India"
variable "tenant" { type = string }      # e.g., "grgc"
variable "environment" { type = string } # e.g., "np"

# Addressing
variable "vnet_address_space" { type = list(string) }      # ["10.30.0.0/16"]
variable "subnet_address_prefixes" { type = list(string) } # ["10.30.1.0/24"]

# Optional explicit names (override auto-naming if set)
variable "rg_name" {
  type    = string
  default = null
}

variable "vnet_name" {
  type    = string
  default = null
}

variable "subnet_name" {
  type    = string
  default = null
}

variable "rt_name" {
  type    = string
  default = null
}

variable "strg_name" {
  # Storage account name: 3–24 chars, lowercase alphanumeric
  type    = string
  default = null
}

variable "acr_name" {
  # ACR name: lowercase, 5–50 chars
  type    = string
  default = null
}

# Route
variable "next_hop_ip" {
  type    = string
  default = "200.200.0.68"
}

# Hardened storage defaults
variable "container_access_type" {
  # Valid: "private", "blob", or "container"
  type    = string
  default = "container"
}

variable "allow_nested_items_to_be_public" {
  type    = bool
  default = true
}

variable "blob_versioning_enabled" {
  type    = bool
  default = true
}

variable "change_feed_enabled" {
  type    = bool
  default = true
}

variable "blob_delete_retention_days" {
  type    = number
  default = 7
}

variable "container_delete_retention_days" {
  type    = number
  default = 7
}
# Common tags (you asked for owner: DevOps)
variable "common_tags" {
  type    = map(string)
  default = { owner = "DevOps" }
}

# --- SQL
variable "sql_server_name" {
  type    = string
  default = null
}

# defaulted below
variable "epool_name" {
  type    = string
  default = null
}

variable "administrator_login" { type = string }
variable "administrator_login_password" {
  type      = string
  sensitive = true
}

variable "epool_tier" {
  type    = string
  default = "GeneralPurpose"
}

variable "epool_family" {
  type    = string
  default = "Gen5"
}

variable "epool_capacity" {
  type    = number
  default = 2
}

variable "epool_max_size_gb" {
  type    = number
  default = 32
}

variable "per_db_min_capacity" {
  type    = number
  default = 0.25
}

variable "per_db_max_capacity" {
  type    = number
  default = 1
}

variable "database_names" {
  type    = list(string)
  default = []
}

variable "public_network_access_enabled" {
  type    = bool
  default = true
}

variable "minimum_tls_version" {
  type    = string
  default = "1.2"
}
