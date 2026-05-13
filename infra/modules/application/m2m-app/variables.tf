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

variable "idm_app_scopes" {
  description = "Scopes which are granted for m2m application"
  type = object({
    resource_server_identifier = string
    scopes                     = list(string)
  })
}

