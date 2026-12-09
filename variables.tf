variable "federated_identity_credentials" {
  description = <<EOT
Map of federated_identity_credentials, attributes below
Required:
    - audience
    - issuer
    - name
    - subject
    - user_assigned_identity_id
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    audience                  = list(string)
    issuer                    = string
    name                      = string
    subject                   = string
    user_assigned_identity_id = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

