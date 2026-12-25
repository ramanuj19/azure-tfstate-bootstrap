variable "resource_group_name" {
  description = "Resource group name for remote state storage"
  type        = string
  default     = "rg-terraform-backend"
}

variable "location" {
  description = "Azure region for the state backend"
  type        = string
  default     = "Central India"
}

variable "storage_account_name" {
  description = "Globally unique storage account name (lowercase alphanumeric, 3-24 chars)"
  type        = string
}

variable "container_name" {
  description = "Blob container name storing Terraform state files"
  type        = string
  default     = "tfstate"
}

variable "enable_delete_lock" {
  description = "Attach a CanNotDelete management lock on the state resource group"
  type        = bool
  default     = true
}

variable "tags" {
  description = "Common tags applied to backend resources"
  type        = map(string)
  default = {
    managed_by = "terraform"
    purpose    = "tfstate-backend"
  }
}
