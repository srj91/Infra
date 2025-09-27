variable "strg_name"        { type = string }
variable "strg_rg_name"     { type = string }
variable "strg_location"    { type = string }

variable "tenant"           { type = string }
variable "environment"      { type = string }

variable "container_access_type" {
  description = "private | blob | container"
  type        = string
  default     = "private"
}

# v3 rename of account-level public toggle
variable "allow_nested_items_to_be_public" {
  description = "If false, containers/blobs cannot be made public."
  type        = bool
  default     = false
}

variable "blob_versioning_enabled"         { 
  type = bool   
  default = true 
}
variable "change_feed_enabled"             { 
  type = bool   
  default = true 
}
variable "blob_delete_retention_days"      { 
  type = number 
  default = 7    
}
variable "container_delete_retention_days" { 
  type = number 
  default = 7    
}

variable "global_tags" {
  type    = map(string)
  default = {}
}
