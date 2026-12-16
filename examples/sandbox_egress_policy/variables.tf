variable "subscription_id" {
  description = "Azure subscription used by the example."
  type        = string

  validation {
    condition     = can(regex("^[0-9a-fA-F-]{36}$", var.subscription_id))
    error_message = "subscription_id must be an Azure subscription GUID."
  }
}

variable "resource_group_name" {
  description = "Resource group created by the example."
  type        = string
  default     = "tf-aca-22"
}

variable "location" {
  description = "Azure region supporting ACA Sandboxes."
  type        = string
  default     = "swedencentral"
}

variable "sandbox_group_name" {
  description = "Sandbox Group resource name."
  type        = string
  default     = "aca-sbox-egress-policy"
}

variable "sandbox_name" {
  description = "Logical Terraform name for the data-plane Sandbox."
  type        = string
  default     = "egress-ubuntu"
}

variable "egress_default_action" {
  description = "Action for outbound requests that match no host rule."
  type        = string
  default     = "Deny"

  validation {
    condition     = contains(["Allow", "Deny"], var.egress_default_action)
    error_message = "egress_default_action must be Allow or Deny."
  }
}

variable "allowed_domains" {
  description = "Domains the Sandbox may reach. Each domain also allows its subdomains."
  type        = list(string)
  default     = ["bing.com", "google.com"]
}

variable "blocked_domains" {
  description = "Domains the Sandbox may never reach. Each domain also blocks its subdomains."
  type        = list(string)
  default     = ["yahoo.com", "aol.com"]
}

variable "tags" {
  description = "Tags applied to ARM resources."
  type        = map(string)
  default = {
    environment = "dev"
    managed_by  = "terraform"
    pattern     = "sandbox-egress-policy"
  }
}
