variable "resource_lookup" {
  description = <<EOT
Map of resource_lookup, attributes below
Required:
    - type
Optional:
    - headers
    - ignore_not_found
    - name
    - parent_id
    - query_parameters
    - resource_id
    - response_export_values
    - retry
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    type                   = string
    headers                = optional(map(string))
    ignore_not_found       = optional(bool)
    name                   = optional(string)
    parent_id              = optional(string)
    query_parameters       = optional(map(any))
    resource_id            = optional(string)
    response_export_values = optional(any)
    retry = optional(object({
      error_message_regex  = list(string)
      interval_seconds     = optional(number)
      max_interval_seconds = optional(number)
      multiplier           = optional(number)
      randomization_factor = optional(number)
    }))
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.resource_lookup : (
        v.retry == null || (length(distinct(v.retry.error_message_regex)) == length(v.retry.error_message_regex))
      )
    ])
    error_message = "must not contain duplicate values"
  }
  validation {
    condition = alltrue([
      for k, v in var.resource_lookup : (
        v.retry == null || (length(v.retry.error_message_regex) >= 1)
      )
    ])
    error_message = "must have at least 1 elements"
  }
  validation {
    condition = alltrue([
      for k, v in var.resource_lookup : (
        v.retry == null || (v.retry.interval_seconds == null || (v.retry.interval_seconds >= 1))
      )
    ])
    error_message = "must be at least 1"
  }
  validation {
    condition = alltrue([
      for k, v in var.resource_lookup : (
        v.retry == null || (v.retry.interval_seconds == null || (v.retry.interval_seconds <= 120))
      )
    ])
    error_message = "must be at most 120"
  }
  validation {
    condition = alltrue([
      for k, v in var.resource_lookup : (
        v.retry == null || (v.retry.max_interval_seconds == null || (v.retry.max_interval_seconds >= 1))
      )
    ])
    error_message = "must be at least 1"
  }
  validation {
    condition = alltrue([
      for k, v in var.resource_lookup : (
        v.retry == null || (v.retry.max_interval_seconds == null || (v.retry.max_interval_seconds <= 300))
      )
    ])
    error_message = "must be at most 300"
  }
  # Note: 5 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

