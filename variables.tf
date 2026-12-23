variable "la_type" {
  description = "This will decide whether it's going to be a consumption or standard LA if we ever need one."
  type        = string

  validation {
    condition     = contains(["standard", "consumption"], var.la_type)
    error_message = "FATAL: la type can be only standard or consumption, please specify one of the two."
  }
}

variable "tags_list" {
  description = "list of tags we are go glue to each la, may be expanded with merge if ever need to so those are not all"
  type        = map(string)
  default = {
    "Owner"       = "Mikalay"
    "Environment" = "dev"
    "Provisioned" = "Terraform"
    "Priority"    = "C"
  }
}

variable "basename" {
  description = "base name to make into the proper naming convention later"
  type        = string # no default for this one
}

variable "rg_name" {
  description = "name of the resurce group to put stuff into"
  type        = string # and for this one
}

variable "la_service_plan" {
  description = "service plan id we need in order to create standard la"
  type        = string
  default     = "unset"
}

variable "la_storage_account_name" {
  description = "storage account name we need in order to create standard la"
  type        = string
  default     = "unset"
}

variable "la_storage_account_key" {
  description = "storage account key we need in order to create standard la"
  type        = string
  default     = "unset"
}