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

variable "idm_resource_server_name" {
  description = "Name  of the Resource Server/API"
  type        = string
}

variable "idm_resource_server_identifier" {
  description = "Identifier  for the Resource Server/API typically API Host + Base path"
  type        = string
}

variable "idm_resource_server_scopes" {
  description = "List of scopes"
  type = list(object({
    name        = string
    description = string
  }))
}

