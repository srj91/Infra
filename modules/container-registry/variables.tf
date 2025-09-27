variable "acr_name" {
  description = "The name of the Azure Container Registry."
  type        = string
}

variable "location" {
  description = "The Azure region where the Container Registry will be created."
  type        = string
}

variable "resource_group_name" {
  description = "The name of the resource group in which the Container Registry will be created."
  type        = string
}

variable "sku" {
  description = "The SKU of the Azure Container Registry (e.g., Basic, Standard, Premium)."
  type        = string
  default     = "Basic"
}

variable "admin_enabled" {
  description = "Enable/disable admin user on ACR."
  type        = bool
  default     = true
}

variable "environment" {
  description = "Environment tag value."
  type        = string
}

variable "tenant" {
  description = "Tenant tag value."
  type        = string
}

variable "global_tags" {
  description = "Common tags applied to all resources."
  type        = map(string)
  default     = {}
}
