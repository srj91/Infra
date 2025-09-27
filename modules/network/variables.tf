variable "vnet_name" {
  description = "The name of the virtual network."
  type        = string
}

variable "vnet_address_space" {
  description = "The address space for the virtual network."
  type        = list(string)
}

variable "rg_name" {
  description = "Resource group name."
  type        = string
}

variable "rg_location" {
  description = "Resource group location."
  type        = string
}

variable "subnet_name" {
  description = "The name of the subnet."
  type        = string
}

variable "subnet_address_prefixes" {
  description = "The address prefixes for the subnet."
  type        = list(string)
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
