variable "stream_analytics_stream_input_blobs" {
  description = <<EOT
Map of stream_analytics_stream_input_blobs, attributes below
Required:
    - date_format
    - name
    - path_pattern
    - resource_group_name
    - storage_account_key (or both of the two fields below)
    - storage_account_key_key_vault_id (with storage_account_key_key_vault_secret_name, reads storage_account_key from Key Vault instead)
    - storage_account_key_key_vault_secret_name (with storage_account_key_key_vault_id, reads storage_account_key from Key Vault instead)
    - storage_account_name
    - storage_container_name
    - stream_analytics_job_name
    - time_format
    - serialization (block):
        - encoding (optional)
        - field_delimiter (optional)
        - type (required)
Optional:
    - authentication_mode
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    date_format                               = string
    name                                      = string
    path_pattern                              = string
    resource_group_name                       = string
    storage_account_key                       = optional(string)
    storage_account_key_key_vault_id          = optional(string)
    storage_account_key_key_vault_secret_name = optional(string)
    storage_account_name                      = string
    storage_container_name                    = string
    stream_analytics_job_name                 = string
    time_format                               = string
    authentication_mode                       = optional(string)
    serialization = object({
      encoding        = optional(string)
      field_delimiter = optional(string)
      type            = string
    })
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_stream_input_blobs : (
        v.storage_account_key != null || (v.storage_account_key_key_vault_id != null && v.storage_account_key_key_vault_secret_name != null)
      )
    ])
    error_message = "must set storage_account_key, or both storage_account_key_key_vault_id and storage_account_key_key_vault_secret_name"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_stream_input_blobs : (
        (v.storage_account_key_key_vault_id == null) == (v.storage_account_key_key_vault_secret_name == null)
      )
    ])
    error_message = "must set both storage_account_key_key_vault_id and storage_account_key_key_vault_secret_name, or neither"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_stream_input_blobs : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_stream_input_blobs : (
        length(v.stream_analytics_job_name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_stream_input_blobs : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_stream_input_blobs : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_stream_input_blobs : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_stream_input_blobs : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_stream_input_blobs : (
        length(v.date_format) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_stream_input_blobs : (
        v.storage_account_key == null || (length(v.storage_account_key) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_stream_input_blobs : (
        length(v.storage_account_name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_stream_input_blobs : (
        length(v.storage_container_name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_stream_input_blobs : (
        length(v.time_format) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_stream_input_blobs : (
        contains(["Avro", "Csv", "Json"], v.serialization.type)
      )
    ])
    error_message = "must be one of: \"Avro\", \"Csv\", \"Json\""
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_stream_input_blobs : (
        v.serialization.field_delimiter == null || (contains([" ", ",", "\t", "|", ";"], v.serialization.field_delimiter))
      )
    ])
    error_message = "must be one of: \" \", \",\", \"\\t\", \"|\", \";\""
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_stream_input_blobs : (
        v.serialization.encoding == null || (contains(["UTF8"], v.serialization.encoding))
      )
    ])
    error_message = "must be one of: \"UTF8\""
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_stream_input_blobs : (
        v.authentication_mode == null || (contains(["ConnectionString", "Msi"], v.authentication_mode))
      )
    ])
    error_message = "must be one of: \"ConnectionString\", \"Msi\""
  }
}

