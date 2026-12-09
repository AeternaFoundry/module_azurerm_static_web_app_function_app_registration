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
  # Note: 4 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

