variable "bot_channel_slacks" {
  description = <<EOT
Map of bot_channel_slacks, attributes below
Required:
    - bot_name
    - client_id
    - client_secret (or both of the two fields below)
    - client_secret_key_vault_id (with client_secret_key_vault_secret_name, reads client_secret from Key Vault instead)
    - client_secret_key_vault_secret_name (with client_secret_key_vault_id, reads client_secret from Key Vault instead)
    - location
    - resource_group_name
    - verification_token (or both of the two fields below)
    - verification_token_key_vault_id (with verification_token_key_vault_secret_name, reads verification_token from Key Vault instead)
    - verification_token_key_vault_secret_name (with verification_token_key_vault_id, reads verification_token from Key Vault instead)
Optional:
    - landing_page_url
    - signing_secret
    - signing_secret_key_vault_id (with signing_secret_key_vault_secret_name, reads signing_secret from Key Vault instead)
    - signing_secret_key_vault_secret_name (with signing_secret_key_vault_id, reads signing_secret from Key Vault instead)
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    bot_name                                 = string
    client_id                                = string
    client_secret                            = optional(string)
    client_secret_key_vault_id               = optional(string)
    client_secret_key_vault_secret_name      = optional(string)
    location                                 = string
    resource_group_name                      = string
    verification_token                       = optional(string)
    verification_token_key_vault_id          = optional(string)
    verification_token_key_vault_secret_name = optional(string)
    landing_page_url                         = optional(string)
    signing_secret                           = optional(string)
    signing_secret_key_vault_id              = optional(string)
    signing_secret_key_vault_secret_name     = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.bot_channel_slacks : (
        v.client_secret != null || (v.client_secret_key_vault_id != null && v.client_secret_key_vault_secret_name != null)
      )
    ])
    error_message = "must set client_secret, or both client_secret_key_vault_id and client_secret_key_vault_secret_name"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_channel_slacks : (
        v.verification_token != null || (v.verification_token_key_vault_id != null && v.verification_token_key_vault_secret_name != null)
      )
    ])
    error_message = "must set verification_token, or both verification_token_key_vault_id and verification_token_key_vault_secret_name"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_channel_slacks : (
        (v.client_secret_key_vault_id == null) == (v.client_secret_key_vault_secret_name == null)
      )
    ])
    error_message = "must set both client_secret_key_vault_id and client_secret_key_vault_secret_name, or neither"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_channel_slacks : (
        (v.verification_token_key_vault_id == null) == (v.verification_token_key_vault_secret_name == null)
      )
    ])
    error_message = "must set both verification_token_key_vault_id and verification_token_key_vault_secret_name, or neither"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_channel_slacks : (
        (v.signing_secret_key_vault_id == null) == (v.signing_secret_key_vault_secret_name == null)
      )
    ])
    error_message = "must set both signing_secret_key_vault_id and signing_secret_key_vault_secret_name, or neither"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_channel_slacks : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_channel_slacks : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_channel_slacks : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_channel_slacks : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_channel_slacks : (
        length(trimspace(v.location)) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_channel_slacks : (
        length(v.bot_name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_channel_slacks : (
        length(v.client_id) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_channel_slacks : (
        v.client_secret == null || (length(v.client_secret) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_channel_slacks : (
        v.verification_token == null || (length(v.verification_token) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_channel_slacks : (
        v.landing_page_url == null || (length(v.landing_page_url) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_channel_slacks : (
        v.signing_secret == null || (length(v.signing_secret) > 0)
      )
    ])
    error_message = "must not be empty"
  }
}

