variable "private_dns_resolver_virtual_network_links" {
  description = <<EOT
Map of private_dns_resolver_virtual_network_links, attributes below
Required:
    - dns_forwarding_ruleset_id
    - name
    - virtual_network_id
Optional:
    - metadata
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    dns_forwarding_ruleset_id = string
    name                      = string
    virtual_network_id        = string
    metadata                  = optional(map(string))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.private_dns_resolver_virtual_network_links : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  # Note: 4 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

