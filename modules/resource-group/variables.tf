variable "rg_name" {
  description = "The name of the resource group."
  type        = string
}

variable "rg_location" {
  description = "The Azure location where the resource group will be created."
  type        = string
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
