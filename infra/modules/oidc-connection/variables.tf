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

variable "idm_oidc_conn_name" {
  description = "Name of the OIDC Connection"
  type        = string
}

variable "idm_oidc_conn_display_name" {
  description = "Name displayed on login screen"
  type        = string
  default     = ""
}

variable "idm_oidc_conn_client_id" {
  description = "Client Id for connecting to IDP"
  type        = string
}

variable "idm_oidc_conn_client_secret" {
  description = "Client Secret for connecting to IDP"
  type        = string
}

variable "idm_oidc_conn_domain_alias" {
  description = "List of domain aliases to IDP"
  type        = list(string)
}

variable "idm_oidc_conn_tenant_domain" {
  description = "List of domain aliases to IDP"
  type        = string
  default     = ""
}

variable "idm_oidc_conn_icon_url" {
  description = "URL of the icon to be displayed"
  type        = string
  default     = ""
}

variable "idm_oidc_issuer" {
  description = "Issuer URL"
  type        = string
}

variable "idm_oidc_conn_discovery_url" {
  description = "OpenID discovery URL"
  type        = string
}

variable "idm_oidc_jwks_uri" {
  description = "JWKS End point"
  type        = string
}

variable "idm_oidc_token_endpoint" {
  description = "token End point"
  type        = string
}

variable "idm_oidc_userinfo_endpoint" {
  description = "UserInfo End point"
  type        = string
}

variable "idm_oidc_authorization_endpoint" {
  description = "UserInfo End point"
  type        = string
}
