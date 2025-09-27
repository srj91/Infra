subscription_id = "6fbe8828-b06b-42cc-bfb0-4fec18ad8728"
location        = "Central India"

tenant      = "srjc"
environment = "np"

# Addressing
vnet_address_space      = ["10.60.0.0/16"]
subnet_address_prefixes = ["10.60.1.0/24"]

# Optional: override auto-names (usually leave commented)
# rg_name   = "rg-grgc-np"
# vnet_name = "vnet-grgc-np"
# subnet_name = "snet-grgc-np"
# rt_name     = "rt-grgc-np"
# strg_name   = "strgrgcnpcore01"
# acr_name    = "acgrgcnp"

# Tags (owner already defaults to DevOps, add more if needed)
common_tags = {
  owner      = "DevOps"
  created_by = "terraform"
}

# Admin creds (example only—store sensibly)
administrator_login          = "sqladmin"
administrator_login_password = "P@ssw0rd" # <- use a safe secret in real life

# # Optional: custom DB names (5)
# database_names = [
#   "nxtrnp-app",
#   "nxtrnp-auth",
#   "nxtrnp-order",
#   "nxtrnp-integration",
#   "nxtrnp-logging",
# ]
