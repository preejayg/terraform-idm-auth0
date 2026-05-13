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

variable "idm_org_name" {
  description = "Name of the organisation"
  type        = string
}

variable "idm_org_display_name" {
  description = "Name displayed on login screen"
  type        = string
  default     = ""
}

variable "idm_org_logo_url" {
  description = "URL of the company logo image"
  type        = string
}

variable "idm_org_primary_color" {
  description = "Primary color for branding the Organisation Login page"
  type        = string
}

variable "idm_org_page_background" {
  description = "Background color for the organisation login page"
  type        = string
}

variable "idm_org_connections" {
  description = "Set of Connection Ids which needs to be associated with the organisation"
  type        = list(string)
}

