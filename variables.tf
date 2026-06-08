variable "name" {
  description = "Name of the Log Analytics workspace."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group in which the Log Analytics workspace will be created."
  type        = string
}

variable "location" {
  description = "Location of the resource group in which the Log Analytics workspace will be created, if not set it will be the same as the resource group."
  type        = string
  default     = ""
}

variable "sku" {
  description = "SKU of the Log Analytics workspace. Possible values are Free, PerNode, Premium, Standard, Standalone, Unlimited, CapacityReservation, PerGB2018 and LACluster."
  type        = string
  default     = "PerGB2018"

  validation {
    condition     = contains(["Free", "PerNode", "Premium", "Standard", "Standalone", "Unlimited", "CapacityReservation", "PerGB2018", "LACluster"], var.sku)
    error_message = "Invalid SKU. Allowed values: Free, PerNode, Premium, Standard, Standalone, Unlimited, CapacityReservation, PerGB2018, LACluster."
  }
}

variable "retention_in_days" {
  description = "The workspace data retention in days. Possible values are between 30 and 730."
  type        = number
  default     = 30

  validation {
    condition     = var.retention_in_days >= 30 && var.retention_in_days <= 730
    error_message = "retention_in_days must be between 30 and 730."
  }
}

variable "daily_quota_gb" {
  description = "The workspace daily quota for ingestion in GB. Defaults to -1 (unlimited)."
  type        = number
  default     = -1
}

variable "internet_ingestion_enabled" {
  description = "Whether internet ingestion is enabled for the workspace."
  type        = bool
  default     = true
}

variable "internet_query_enabled" {
  description = "Whether internet query is enabled for the workspace."
  type        = bool
  default     = true
}

variable "reservation_capacity_in_gb_per_day" {
  description = "The capacity reservation level in GB per day for the workspace. Only used when sku is CapacityReservation."
  type        = number
  default     = null
}

variable "local_authentication_enabled" {
  description = "Whether local authentication methods (in addition to Microsoft Entra) are allowed for the workspace. Replaces the deprecated local_authentication_disabled."
  type        = bool
  default     = true
}

variable "identity" {
  description = "Managed identity configuration for the Log Analytics workspace."
  type = object({
    type         = string
    identity_ids = optional(list(string))
  })
  default = null
}

variable "tags" {
  description = "A map of tags to assign to the Log Analytics workspace."
  type        = map(string)
  default     = {}
}
