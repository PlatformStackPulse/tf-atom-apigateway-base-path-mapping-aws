# -----------------------------------------------------------------------------
# Module-Specific Variables
#
# Note: Standard labeling variables (enabled, namespace, tenant, environment,
# stage, name, delimiter, attributes, tags, label_order, etc.) are provided
# by context.tf via the tf-label module.
# -----------------------------------------------------------------------------

variable "api_id" {
  description = "ID of the API Gateway REST API to connect."
  type        = string

  validation {
    condition     = length(var.api_id) > 0
    error_message = "api_id must be a non-empty string."
  }
}

variable "domain_name" {
  description = "Already-registered custom domain name to connect the API to."
  type        = string

  validation {
    condition     = length(var.domain_name) > 0
    error_message = "domain_name must be a non-empty string."
  }
}

variable "stage_name" {
  description = "Name of the API deployment stage to use. Null omits the stage association."
  type        = string
  default     = null
}

variable "base_path" {
  description = "Path segment that must be prepended to the path when accessing the API via this mapping. Null maps the root."
  type        = string
  default     = null
}
