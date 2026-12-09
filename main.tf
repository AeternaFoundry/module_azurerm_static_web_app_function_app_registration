resource "azurerm_static_web_app_function_app_registration" "static_web_app_function_app_registrations" {
  for_each = var.static_web_app_function_app_registrations

  function_app_id   = each.value.function_app_id
  static_web_app_id = each.value.static_web_app_id

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
    }
  }
}

