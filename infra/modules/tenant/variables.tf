variable "idm_domain" {
  description = "The b2b tenant Auth0 domain name"
  type        = string
}

variable "idm_m2m_client_id" {
  description = "B2b machine client ID"
  type        = string
}

variable "idm_m2m_client_secret" {
  description = "B2b machine client secret"
  type        = string
}

variable "idm_tenant_name" {
  description = "Friendly name for the tenant"
  type        = string
}

variable "idm_tenant_id" {
  description = "The tenant ID of a B2B IDP"
  type        = string
}

variable "idm_tenant_custom_domain" {
  description = "The custom domain to be used with tenant "
  type        = string
}

variable "idm_tenant_logo_url" {
  description = "The URL for the logo for branding "
  type        = string
}

variable "idm_tenant_support_url" {
  description = "Link to support page"
  type        = string
}

variable "idm_tenant_enable_MFA" {
  description = "Indicate whether to enable MFA for tenant"
  type        = bool
  default     = false
}

variable "idm_tenant_customdb_idp_url" {
  description = "URL for IDP used by custom DB (if applicable)"
  type        = string
  default     = ""
}

variable "idm_tenant_customdb_idp_clientid" {
  description = "clientid for IDP used by custom DB (if applicable)"
  type        = string
  default     = ""
}

variable "idm_tenant_customdb_idp_clientsecret" {
  description = "clientid for IDP used by custom DB (if applicable)"
  type        = string
  default     = ""
}
