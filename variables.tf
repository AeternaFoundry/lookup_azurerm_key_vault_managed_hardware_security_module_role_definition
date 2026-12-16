variable "key_vault_managed_hardware_security_module_role_definition_lookup" {
  description = <<EOT
Map of key_vault_managed_hardware_security_module_role_definition_lookup, attributes below
Required:
    - managed_hsm_id
    - name
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    managed_hsm_id = string
    name           = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.key_vault_managed_hardware_security_module_role_definition_lookup : (
        can(regex("^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$", v.name))
      )
    ])
    error_message = "must be a valid UUID"
  }
  validation {
    condition = alltrue([
      for k, v in var.key_vault_managed_hardware_security_module_role_definition_lookup : (
        can(regex("^(/[^/]+/[^/]+)+$", v.managed_hsm_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
}

