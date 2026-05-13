variable "env" {
  description = "Environment name (development, staging, production)"
  type        = string
}

# ========================================
# Tenant Configuration Variables
# ========================================
variable "tenant" {
  description = "Auth0 Tenant Configuration"
  type = object({
    tenant_id                  = string
    tenant_domain              = string
    custom_domain              = string
    terraform_client_id        = string
    terraform_client_secret    = string
    tenant_name                = string
    logo_url                   = string
    support_url                = string
    enable_mfa                 = bool
    customdb_idp_url           = optional(string, "")
    customdb_idp_client_id     = optional(string, "")
    customdb_idp_client_secret = optional(string, "")
  })
}

# ========================================
# Organisations Configuration Variables
# ========================================
variable "organisations" {
  description = "Map of organisations to create in Auth0"
  type = map(object({
    name            = string
    display_name    = string
    logo_url        = string
    primary_color   = string
    page_background = string
  }))
  default = {}
}

# ========================================
# Applications Configuration Variables
# ========================================
variable "web_applications" {
  description = "Map of web applications to create"
  type = map(object({
    name                         = string
    description                  = string
    org_usage                    = string # "none", "allow", "require"
    app_url                      = string
    initiate_login_uri           = optional(string, "")
    callbacks                    = list(string)
    allowed_origins              = list(string)
    allowed_logout_urls          = list(string)
    web_origins                  = list(string)
    oidc_backchannel_logout_urls = optional(list(string), [])
    enable_default_connection    = optional(bool, true)
  }))
  default = {}
}

variable "native_applications" {
  description = "Map of native/mobile applications to create"
  type = map(object({
    name                         = string
    description                  = string
    org_usage                    = string
    initiate_login_uri           = optional(string, "")
    callbacks                    = list(string)
    allowed_logout_urls          = list(string)
    oidc_backchannel_logout_urls = optional(list(string), [])
    enable_default_connection    = optional(bool, true)
  }))
  default = {}
}

variable "m2m_applications" {
  description = "Map of machine-to-machine applications to create"
  type = map(object({
    name        = string
    description = string
    scopes = optional(object({
      resource_server_identifier = string
      scopes                     = list(string)
    }), null)
  }))
  default = {}
}

# ========================================
# Resource Servers (APIs) Configuration
# ========================================
variable "resource_servers" {
  description = "Map of resource servers (APIs) to create"
  type = map(object({
    name       = string
    identifier = string
    scopes = list(object({
      name        = string
      description = string
    }))
  }))
  default = {}
}

# ========================================
# OIDC Connections Configuration
# ========================================
variable "oidc_connections" {
  description = "Map of OIDC connections for enterprise federation"
  type = map(object({
    name                   = string
    display_name           = string
    client_id              = string
    client_secret          = string
    domain_aliases         = optional(list(string), [])
    icon_url               = optional(string, "")
    tenant_domain          = string
    issuer                 = string
    jwks_uri               = string
    token_endpoint         = string
    userinfo_endpoint      = string
    authorization_endpoint = string
    discovery_url          = string
  }))
  default = {}
}
