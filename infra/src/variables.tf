# These declarations are what the ENBUILD console builds its "New deployment" form from: the
# description is the field's help text, a default pre-fills it, and a validation is shown next to
# the field. Keep them accurate; there is no separate form definition to maintain.

variable "stack_name" {
  description = "The name of the stack. Lowercase letters, digits and dashes."
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9]([-a-z0-9]{1,38}[a-z0-9])$", var.stack_name))
    error_message = "stack_name must be 3 to 40 characters of lowercase letters, digits and dashes."
  }
}

variable "environment" {
  description = "Environment this stack belongs to."
  type        = string
  default     = "dev"

  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "environment must be dev, staging or prod."
  }
}

variable "owner" {
  description = "Owner tag: the team or person accountable for this stack."
  type        = string
}

variable "project" {
  description = "Project tag."
  type        = string
  default     = "enbuild"
}
