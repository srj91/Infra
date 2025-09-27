variable "tenant"{
    description = "The name of the AKS cluster."
    type        = string
}

variable "environment" {
    description = "The environment for the AKS cluster."
    type        = string
}

variable "location" {
    description = "The Azure region where the AKS cluster will be deployed."
    type        = string
}

variable "global_tags" {
    description = "Common tags applied to all resources."
    type        = map(string)
    default     = {}
}

variable "system_node_size" {
    description = "The size of the system node pool VMs."
    type        = string
    default     = "Standard_D8as_v5"
}

# (add your variable declarations here)

variable "auto_scaling_enabled" {
  description = "Enable or disable auto scaling for the default node pool"
  type        = bool
  default     = false
}

variable "user_node_size" {
    description = "The size of the user node pool VMs."
    type        = string
    default     = "Standard_E4as_v6"
}