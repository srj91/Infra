# Infra/stacks/np/backend.tf
terraform {
  backend "azurerm" {
    resource_group_name  = "rg-tfstate"   # <-- your names
    storage_account_name = "strtfstatenp" # lowercase, <=24 chars
    container_name       = "tfstate"
    key                  = "terraform.tfstate"
    use_azuread_auth     = true # works with az login / OIDC
  }
}
