variable "static_web_app_function_app_registrations" {
  description = <<EOT
Map of static_web_app_function_app_registrations, attributes below
Required:
    - function_app_id
    - static_web_app_id
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    function_app_id   = string
    static_web_app_id = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.static_web_app_function_app_registrations : (
        can(regex("^(/[^/]+/[^/]+)+$", v.static_web_app_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

