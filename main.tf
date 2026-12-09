resource "azurerm_federated_identity_credential" "federated_identity_credentials" {
  for_each = var.federated_identity_credentials

  audience                  = each.value.audience
  issuer                    = each.value.issuer
  name                      = each.value.name
  subject                   = each.value.subject
  user_assigned_identity_id = each.value.user_assigned_identity_id

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
      update = timeouts.value.update
    }
  }
}

