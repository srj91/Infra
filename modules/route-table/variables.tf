variable "rt_name" {
  description = "The name of the route table."
  type        = string
}

variable "rt_rg_name" {
  description = "Resource group name for the route table."
  type        = string
}

variable "rt_location" {
  description = "Azure region for the route table."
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

variable "subnet_id" {
  description = "The subnet ID to associate with this route table."
  type        = string
}

variable "next_hop_ip" {
  description = "IP address of the virtual appliance used as next hop."
  type        = string
  default     = "200.200.0.68"
}

variable "global_tags" {
  description = "Common tags applied to all resources."
  type        = map(string)
  default     = {}
}
