variable "codeconnections_connections" {
  description = <<EOT
Map of codeconnections_connections, attributes below
Required:
    - name
Optional:
    - host_arn
    - provider_type
    - region
    - tags
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - update (optional)
EOT

  type = map(object({
    name          = string
    host_arn      = optional(string)
    provider_type = optional(string)
    region        = optional(string)
    tags          = optional(map(string))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      update = optional(string)
    }))
  }))
}

