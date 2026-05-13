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

variable "idm_app_name" {
  description = "Name of the application"
  type        = string
}

variable "idm_app_desc" {
  description = "Description of the application"
  type        = string
}

variable "idm_app_org_enabled" {
  description = "Whether app is enabled for organisation"
  type        = string
  validation {
    condition     = contains(["deny", "allow", "require"], var.idm_app_org_enabled)
    error_message = "Valid value is one of the following: deny, allow, require."
  }
}

variable "idm_app_initiate_login_uri" {
  description = "Login initiation URI"
  type        = string
  default     = ""
}

variable "idm_app_callbacks" {
  description = "List of Callback URLs for the app"
  type        = list(string)
}

variable "idm_app_allowed_logout_urls" {
  description = "List of allowed logout URLs ,"
  type        = list(string)
}

variable "idm_app_oidc_backchannel_logout_urls" {
  description = "Set of URLs that are valid to call back from Auth0 for OIDC backchannel logout. Currently only one URL is allowed."
  type        = list(string)
}

variable "idm_app_connections" {
  description = "Set of Connection Ids which needs to be associated with the web app"
  type        = list(string)
}

variable "idm_app_android_package_name" {
  description = "If native app is android, app package name"
  type        = string
  default     = null
}

variable "idm_app_android_cert_fingerprints" {
  description = "If native app is android, SHA256 finger prints"
  type        = list(string)
  default     = null
}

variable "idm_app_ios_bundle_identifier" {
  description = "If native app is IOS, app bundle identifier"
  type        = string
  default     = null
}

variable "idm_app_ios_team_id" {
  description = "If native app is IOS, app team id"
  type        = string
  default     = null
}
