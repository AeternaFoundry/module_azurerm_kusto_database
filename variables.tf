variable "kusto_databases" {
  description = <<EOT
Map of kusto_databases, attributes below
Required:
    - cluster_name
    - location
    - name
    - resource_group_name
Optional:
    - hot_cache_period
    - soft_delete_period
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    cluster_name        = string
    location            = string
    name                = string
    resource_group_name = string
    hot_cache_period    = optional(string)
    soft_delete_period  = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.kusto_databases : (
        (!can(regex("^[\\s]+$", v.name))) && (can(regex("^[a-zA-Z0-9\\s._-]+$", v.name))) && (length(v.name) >= 0 && length(v.name) <= 260)
      )
    ])
    error_message = "all of: must not consist of whitespaces only; may only contain alphanumeric characters, whitespaces, dashes, underscores and dots; must be between 0 and 260 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.kusto_databases : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.kusto_databases : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.kusto_databases : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.kusto_databases : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.kusto_databases : (
        (can(regex("^[a-z][a-z0-9\\-]+$", v.cluster_name))) && (length(v.cluster_name) >= 4 && length(v.cluster_name) <= 22)
      )
    ])
    error_message = "all of: must begin with a letter and may only contain alphanumeric characters; must be between 4 and 22 characters"
  }
  # Note: 5 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

